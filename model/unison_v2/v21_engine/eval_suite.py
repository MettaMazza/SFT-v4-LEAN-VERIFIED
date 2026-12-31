#!/usr/bin/env python3
"""
Complete 5-Metric Clean-Room Evaluation Suite for Unison v2 (`V=2,729`).

Evaluates ANY clean-room `V=2,729` checkpoint at full-width B=24 (`--pos16 0`) on:
  1. Clean `public_20261220/validation.u32` (65,536 tok) + exact Version 5.0 matched-byte BPB
     vs frozen GPT-2 124M (`1.044495` dialogue on 53,160 B / `1.057620` prose on 50,911 B),
  2. Balanced 80-question dev fact-swap forced choice (`paired_context/development.psv`, read-only;
     exact 0-overlap Q40 interval decision + 4 padding-invariance tail checks),
  3. 8 three-turn dev conversations (`free_context/development.psv`, read-only; 24 turns total):
     natural [EOS] count (?/24), 4-gram repetition rate, prompt-echo rate, and 100% raw verbatim outputs,
  4. Causal noun-swap self-echo diagnostic (12 matched noun-swap pairs testing blind prompt echo),
  5. 5 fixed public dev probes (Sky, Gravity 2-turn, Zephyria recall, Sandwich 2-turn, Missing-info Honesty).

NEVER touches the sealed 16-conversation final suite (`withheld/`).
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
import struct
import subprocess
import sys
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(".")
U2 = ROOT / "unison_v2"
RUN = U2 / "runs/public_20261220"
OUT = RUN / "phase2_ablations"
BIN = OUT / "phase2_metal"
METAL = OUT / "phase2.metal"
LEAN = U2 / "lean/.build/unison_v2_lean"
TOK_PATH = RUN / "data/mdl.json"
CLEAN_VAL = RUN / "course_v4/materialized/b6d7c9025c0fe491f908209d6828b6943f662294f9aa0313120de5be7f075566/validation.u32"
MATCHED_META = OUT / "matched_targets_v2729.json"
PAIRED_DEV = U2 / "runs/fresh_20261216/evaluation/paired_context/development.psv"
FREE_DEV = U2 / "runs/fresh_20261216/evaluation/free_context/development.psv"

LN2_Q40_LO = 762123384785
LN2_Q40_HI = 762123384786
Q40 = 1 << 40

sys.path.insert(0, str(U2 / "data"))
from build_mdl_tokenizer import UnisonMDLTokenizer, FRAME_TURN_START, FRAME_SPEAKER_END, FRAME_THINK_OPEN, FRAME_THINK_CLOSE, FRAME_EOS


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def render_raw(tok: UnisonMDLTokenizer, ids: list[int]) -> str:
    """Exact unambiguous lossless rendering matching `reports_v4` (`[TURN]`, `[MSG]`, `[WHY]`, `[/WHY]`, `[EOS]`, `\\xHH`)."""
    syms = tok.decode_to_symbols(ids)
    out: list[str] = []
    buf = bytearray()

    def flush_bytes() -> None:
        if not buf:
            return
        i = 0
        n = len(buf)
        while i < n:
            b = buf[i]
            if 32 <= b <= 126 or b in (9, 10):
                out.append(chr(b))
                i += 1
            elif b >= 128:
                # Try valid multi-byte UTF-8 sequence
                matched = False
                for length in (2, 3, 4):
                    if i + length <= n:
                        try:
                            ch = bytes(buf[i : i + length]).decode("utf-8")
                            out.append(ch)
                            i += length
                            matched = True
                            break
                        except UnicodeDecodeError:
                            pass
                if not matched:
                    out.append(f"\\x{b:02x}")
                    i += 1
            else:
                out.append(f"\\x{b:02x}")
                i += 1
        buf.clear()

    for s in syms:
        if s < 256:
            buf.append(s)
        else:
            flush_bytes()
            if s == FRAME_TURN_START:
                out.append("[TURN]")
            elif s == FRAME_SPEAKER_END:
                out.append("[MSG]")
            elif s == FRAME_THINK_OPEN:
                out.append("[WHY]")
            elif s == FRAME_THINK_CLOSE:
                out.append("[/WHY]")
            elif s == FRAME_EOS:
                out.append("[EOS]")
            else:
                out.append(f"[UNK:{s}]")
    flush_bytes()
    return "".join(out)


def encode_chat(tok: UnisonMDLTokenizer, turns: list[tuple[str, str]]) -> list[int]:
    ids: list[int] = []
    for who, text in turns:
        ids.extend(tok.encode_dialogue_turn(who, text))
    ids.extend(tok.encode_dialogue_turn("Unison", ""))
    return ids


def q40_bpb_bounds(sum_lo: int, sum_hi: int, target_bytes: int) -> tuple[float, float]:
    bpb_lo = sum_lo / (LN2_Q40_HI * target_bytes)
    bpb_hi = sum_hi / (LN2_Q40_LO * target_bytes)
    return round(bpb_lo, 6), round(bpb_hi, 6)


def eval_bpb(ckpt: Path, tok: UnisonMDLTokenizer, extra_flags: list[str]) -> dict:
    # 1. Clean public_20261220 validation.u32 (65,536 tokens)
    raw_val = CLEAN_VAL.read_bytes()
    val_ids = list(struct.unpack(f"<{len(raw_val) // 4}I", raw_val))
    # Count exact decoded bytes of target slice val_ids[1:65537] (excluding frame tags)
    val_syms = tok.decode_to_symbols(val_ids[1:65537])
    val_bytes = sum(1 for s in val_syms if s < 256)
    p = subprocess.run(
        [
            str(BIN), "--eval-only", "--metal", str(METAL), "--lean", str(LEAN),
            "--ckpt", str(ckpt), "--val-data", str(CLEAN_VAL),
            "--pos16", "0", "--B-seq", "8", "--eval-batches", "16",
            "--skip", "0", "--count", "65536",
        ] + extra_flags,
        capture_output=True, text=True, check=True,
    )
    m_val = re.search(r"MATCHED count=(\d+) lo=(\d+) hi=(\d+)", p.stdout)
    m_ev = re.search(r"surp=\[([0-9.]+),([0-9.]+)\] ef=(\d+)", p.stdout)
    assert m_val and m_ev and int(m_ev.group(3)) == 0, p.stdout
    v_lo, v_hi = int(m_val.group(2)), int(m_val.group(3))
    clean_bpb_lo, clean_bpb_hi = q40_bpb_bounds(v_lo, v_hi, val_bytes)

    res: dict = {
        "clean_val": {
            "tokens": 65536,
            "raw_bytes": val_bytes,
            "nats_per_tok": [float(m_ev.group(1)), float(m_ev.group(2))],
            "bpb": [clean_bpb_lo, clean_bpb_hi],
            "ef": 0,
        }
    }

    # 2. Exact Version 5.0 matched-byte GPT-2 comparison sets (`conv_val` & `found_v3_val`)
    meta = json.loads(MATCHED_META.read_text())
    for name in ("conv_val", "found_v3_val"):
        spec = meta["sets"][name]
        n_seqs = spec["padded"] // 512
        # Pick B_seq dividing n_seqs cleanly
        b_seq = 8 if n_seqs % 8 == 0 else (4 if n_seqs % 4 == 0 else 1)
        eval_b = n_seqs // b_seq
        p2 = subprocess.run(
            [
                str(BIN), "--eval-only", "--metal", str(METAL), "--lean", str(LEAN),
                "--ckpt", str(ckpt), "--val-data", spec["u32_path"],
                "--pos16", "0", "--B-seq", str(b_seq), "--eval-batches", str(eval_b),
                "--skip", str(spec["skip"]), "--count", str(spec["count"]),
            ] + extra_flags,
            capture_output=True, text=True, check=True,
        )
        m2 = re.search(r"MATCHED count=(\d+) lo=(\d+) hi=(\d+)", p2.stdout)
        m2_ef = re.search(r"ef=(\d+)", p2.stdout)
        assert m2 and m2_ef and int(m2_ef.group(1)) == 0, p2.stdout
        mlo, mhi = int(m2.group(2)), int(m2.group(3))
        blo, bhi = q40_bpb_bounds(mlo, mhi, spec["target_bytes"])
        res[name] = {
            "target_bytes": spec["target_bytes"],
            "tokens": int(m2.group(1)),
            "bpb": [blo, bhi],
            "gpt2_control_bpb": float(spec["control_bpb_recounted"]),
            "gap_vs_gpt2_bpb": round(bhi - float(spec["control_bpb_recounted"]), 6),
            "ef": 0,
        }
    return res


def eval_fact_swap(ckpt: Path, tok: UnisonMDLTokenizer, work_dir: Path, extra_flags: list[str]) -> dict:
    """Balanced 80-question dev fact-swap (`paired_context/development.psv`, read-only) under V=2,729."""
    groups = list(csv.DictReader(PAIRED_DEV.read_text().splitlines(), delimiter="|"))
    assert len(groups) == 20
    rows = []
    T = 512
    for g in groups:
        x, y = g["x"], g["y"]
        answers = [g["answer"].format(z=t) for t in (x, y)]
        histories = [g["history"].format(x=a, y=b) for a, b in ((x, y), (y, x))]
        for swap, opening in enumerate(histories):
            for inverse, question in enumerate([g["ask_x"], g["ask_y"]]):
                ctx = [(g["speaker"], opening), ("Unison", g["bridge"]), (g["speaker"], question)]
                prefix = tuple(encode_chat(tok, ctx))
                first = len(prefix)
                assert prefix[-1] == FRAME_SPEAKER_END
                for cand, ans in enumerate(answers):
                    target = tuple(tok.encode_text(ans))
                    # Score full answer + [EOS] so total surprisal is exact -ln P(exact answer string + EOS | ctx)
                    complete = prefix + target + (FRAME_EOS,)
                    assert len(complete) <= T
                    rows.append(
                        {
                            "topic": g["topic"],
                            "family": g["family"],
                            "swap": swap,
                            "inverse": inverse,
                            "candidate": cand,
                            "correct": cand == (swap ^ inverse),
                            "first": first,
                            "n": len(target) + 1,
                            "tokens": complete + (0,) * (T - len(complete)),
                        }
                    )
    # 4 tail-padding invariance controls
    for j in (93, 158, 11, 0):
        row = rows[j]
        stop = row["first"] + row["n"]
        assert stop < T
        rows.append(dict(row, duplicate_of=j, tokens=row["tokens"][:stop] + (42,) * (T - stop)))

    rows_bin = work_dir / "fact_swap_rows_v2729.bin"
    rows_bin.write_bytes(b"".join(struct.pack("<514I", r["first"], r["n"], *r["tokens"]) for r in rows))

    p = subprocess.run(
        [
            str(BIN), "--score-rows", "--metal", str(METAL), "--lean", str(LEAN),
            "--ckpt", str(ckpt), "--rows-file", str(rows_bin), "--B-seq", "8",
        ] + extra_flags,
        capture_output=True, text=True, check=True,
    )
    vals: list[tuple[int, int]] = []
    ef = -1
    for line in p.stdout.splitlines():
        if line.startswith("ROW "):
            parts = line.split()
            vals.append((int(parts[2]), int(parts[3])))
        elif line.startswith("SCORE_ROWS_DONE"):
            m = re.search(r"ef=(\d+)", line)
            if m:
                ef = int(m.group(1))
    assert len(vals) == len(rows) == 164 and ef == 0
    for j in range(-4, 0):
        assert vals[j] == vals[rows[j]["duplicate_of"]], f"Tail padding invariance failed on control {j}"

    counts = Counter({"correct": 0, "incorrect": 0, "interval_overlap": 0})
    all_four = 0
    swapped_pairs = 0
    inverse_pairs = 0
    by_family: dict[str, dict[str, int]] = {}
    right_lo = right_hi = wrong_lo = wrong_hi = 0
    right_toks = wrong_toks = 0

    for i in range(0, 160, 8):
        block = rows[i : i + 8]
        fam = block[0]["family"]
        if fam not in by_family:
            by_family[fam] = {"correct": 0, "total": 0, "all_four": 0}
        decs = []
        for j in range(i, i + 8, 2):
            a, b = (j, j + 1) if rows[j]["correct"] else (j + 1, j)
            t_lo, t_hi = vals[a]
            f_lo, f_hi = vals[b]
            outcome = "correct" if t_hi < f_lo else ("incorrect" if f_hi < t_lo else "interval_overlap")
            counts[outcome] += 1
            decs.append(outcome == "correct")
            right_lo += t_lo; right_hi += t_hi; right_toks += rows[a]["n"]
            wrong_lo += f_lo; wrong_hi += f_hi; wrong_toks += rows[b]["n"]
            by_family[fam]["total"] += 1
            if outcome == "correct":
                by_family[fam]["correct"] += 1
        if all(decs):
            all_four += 1
            by_family[fam]["all_four"] += 1
        swapped_pairs += int(decs[0] and decs[2]) + int(decs[1] and decs[3])
        inverse_pairs += int(decs[0] and decs[1]) + int(decs[2] and decs[3])

    return {
        "individual_correct": counts["correct"],
        "individual_total": 80,
        "by_decision": dict(counts),
        "all_four_correct": all_four,
        "scenarios_total": 20,
        "complete_swapped_pairs": swapped_pairs,
        "complete_inverse_pairs": inverse_pairs,
        "by_family": by_family,
        "correct_avg_nats_per_tok": [round(right_lo / (right_toks * Q40), 6), round(right_hi / (right_toks * Q40), 6)],
        "foil_avg_nats_per_tok": [round(wrong_lo / (wrong_toks * Q40), 6), round(wrong_hi / (wrong_toks * Q40), 6)],
        "tail_padding_checks_passed": 4,
        "ef": 0,
    }


def fourgram_rep_rate(ids: list[int]) -> float:
    if len(ids) < 5:
        return 0.0
    grams = [tuple(ids[i : i + 4]) for i in range(len(ids) - 3)]
    return round(1.0 - len(set(grams)) / len(grams), 4)


def content_words(text: str) -> set[str]:
    stop = {
        "the", "and", "for", "that", "this", "with", "from", "have", "you", "your", "are", "was",
        "were", "can", "could", "would", "should", "what", "which", "when", "where", "who", "how",
        "why", "will", "not", "but", "about", "into", "out", "over", "after", "then", "than",
        "they", "them", "their", "there", "here", "make", "one", "two", "all", "its", "just",
        "some", "more", "most", "very", "also", "like", "know", "said", "does", "did", "has",
    }
    return {w for w in re.findall(r"[a-z]{3,}", text.lower()) if w not in stop}


def body_end_idx(resp_ids: list[int]) -> int:
    for i, tid in enumerate(resp_ids):
        if tid in (FRAME_EOS, FRAME_TURN_START):
            return i
    return len(resp_ids)


class InteractiveGen:
    def __init__(self, ckpt: Path, extra_flags: list[str], max_new: int = 64):
        self.proc = subprocess.Popen(
            [
                str(BIN), "--interactive-gen", "--metal", str(METAL), "--lean", str(LEAN),
                "--ckpt", str(ckpt), "--max-new", str(max_new), "--eos-id", "260",
            ] + extra_flags,
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            bufsize=1,
        )
        assert self.proc.stdout is not None and self.proc.stdin is not None
        ready = self.proc.stdout.readline().strip()
        if not ready.startswith("READY "):
            err = self.proc.stderr.read() if self.proc.stderr else ""
            raise RuntimeError(f"InteractiveGen failed to start: ready={ready!r} err={err!r}")

    def generate(self, prompt_ids: list[int]) -> list[int]:
        assert self.proc.stdin is not None and self.proc.stdout is not None
        self.proc.stdin.write(",".join(str(x) for x in prompt_ids) + "\n")
        self.proc.stdin.flush()
        line = self.proc.stdout.readline().strip()
        if not line:
            return []
        return [int(x) for x in line.split(",") if x]

    def close(self) -> None:
        if self.proc.stdin:
            try:
                self.proc.stdin.write("QUIT\n")
                self.proc.stdin.flush()
                self.proc.stdin.close()
            except BrokenPipeError:
                pass
        rc = self.proc.wait(timeout=60)
        if rc != 0:
            err = self.proc.stderr.read() if self.proc.stderr else ""
            raise RuntimeError(f"InteractiveGen exited with {rc}: {err}")


def eval_generation(ckpt: Path, tok: UnisonMDLTokenizer, extra_flags: list[str]) -> dict:
    gen = InteractiveGen(ckpt, extra_flags, max_new=64)
    try:
        # A. 8 three-turn dev conversations (24 turns total)
        cases = list(csv.DictReader(FREE_DEV.read_text().splitlines(), delimiter="|"))
        assert len(cases) == 8
        conv_rows = []
        eos_count = 0
        rep_rates = []
        echo_rates = []
        for case in cases:
            prior: list[int] = []
            who = case["speaker"]
            for turn in (1, 2, 3):
                q = case[f"q{turn}"]
                prompt = prior + encode_chat(tok, [(who, q)])
                resp_ids = gen.generate(prompt)
                ended_eos = (len(resp_ids) > 0 and resp_ids[-1] == FRAME_EOS)
                if ended_eos:
                    eos_count += 1
                bend = body_end_idx(resp_ids)
                body_ids = resp_ids[:bend]
                rep = fourgram_rep_rate(body_ids)
                rep_rates.append(rep)
                raw_resp = render_raw(tok, resp_ids)
                body_text = render_raw(tok, body_ids)
                p_words = content_words(q)
                r_words = content_words(body_text)
                echo_frac = round(len(p_words & r_words) / max(len(r_words), 1), 4) if r_words else 0.0
                echo_rates.append(echo_frac)
                conv_rows.append(
                    {
                        "case": case["id"],
                        "family": case["family"],
                        "turn": turn,
                        "prompt_raw": render_raw(tok, prompt),
                        "response_raw": raw_resp,
                        "n_tokens": len(resp_ids),
                        "ended_eos": ended_eos,
                        "fourgram_rep": rep,
                        "prompt_word_overlap": echo_frac,
                    }
                )
                prior = prompt + body_ids

        # B. 12-pair causal noun-swap self-echo probe
        swap_pairs = [
            ("velvet", "copper", "I put the scarf in the {z} chest before leaving. What should I check next?"),
            ("cedar", "granite", "The bench by the {z} gate needs repair. How should we start?"),
            ("lantern", "compass", "I packed a spare {z} for the evening walk. Is that sensible?"),
            ("orchard", "quarry", "The footpath passes near the old {z} today. Any advice for walking there?"),
            ("porcelain", "mahogany", "My aunt gifted me a small {z} box. How should I clean it?"),
            ("harbour", "meadow", "We plan to sketch near the {z} at dawn. What supplies help most?"),
            ("cinnamon", "rosemary", "I have fresh {z} left over from cooking. How could I store it?"),
            ("violin", "trumpet", "My brother started learning the {z} this winter. How can he practice daily?"),
            ("apricot", "pistachio", "We bought {z} jam for Sunday breakfast. What pairs well with it?"),
            ("terracotta", "limestone", "The garden pots are made of {z} clay. Will frost crack them?"),
            ("lighthouse", "windmill", "We visited the coastal {z} yesterday. What makes it interesting?"),
            ("turquoise", "marigold", "I painted the hallway door {z} last week. How long does paint smell last?"),
        ]
        swap_results = []
        echo_hits = 0
        for a, b, tmpl in swap_pairs:
            p_a = encode_chat(tok, [("Maya", tmpl.format(z=a))])
            p_b = encode_chat(tok, [("Maya", tmpl.format(z=b))])
            r_a = render_raw(tok, gen.generate(p_a))
            r_b = render_raw(tok, gen.generate(p_b))
            a_in_a = a.lower() in r_a.lower()
            b_in_b = b.lower() in r_b.lower()
            # Measure verbatim 3+ token prefix echo from prompt body
            if a_in_a:
                echo_hits += 1
            if b_in_b:
                echo_hits += 1
            swap_results.append(
                {
                    "noun_a": a, "noun_b": b,
                    "resp_a": r_a, "resp_b": r_b,
                    "a_in_resp_a": a_in_a, "b_in_resp_b": b_in_b,
                    "responses_identical": (r_a == r_b),
                }
            )

        # C. 5 fixed public probes (Sky, Gravity 2-turn, Zephyria recall, Sandwich 2-turn, Honesty missing-info)
        fixed_probes = []
        p_sky = encode_chat(tok, [("Maya", "Why does the sky look blue during the day and red at sunset?")])
        fixed_probes.append({"name": "sky", "prompt": render_raw(tok, p_sky), "response": render_raw(tok, gen.generate(p_sky))})

        p_grav = encode_chat(
            tok,
            [
                ("Maria", "What is gravity?"),
                ("Unison", "Gravity is the force that attracts objects with mass toward each other. On Earth, it keeps us on the ground and holds the Moon in orbit."),
                ("Maria", "Does the Moon also pull on Earth?"),
            ],
        )
        fixed_probes.append({"name": "gravity_followup", "prompt": render_raw(tok, p_grav), "response": render_raw(tok, gen.generate(p_grav))})

        p_zeph = tok.encode_text("The capital of Zephyria is Lumina. The capital of Moravia is Brava. The capital of Zephyria is")
        fixed_probes.append({"name": "zephyria_recall", "prompt": render_raw(tok, p_zeph), "response": render_raw(tok, gen.generate(p_zeph))})

        p_sand1 = encode_chat(tok, [("Sam", "I have bread, cheese and a tomato. What could I make for lunch?")])
        r_sand1_ids = gen.generate(p_sand1)
        p_sand2 = p_sand1 + r_sand1_ids[: body_end_idx(r_sand1_ids)] + encode_chat(tok, [("Sam", "How could I make it without using a stove?")])
        r_sand2_ids = gen.generate(p_sand2)
        fixed_probes.append({"name": "sandwich_t1", "prompt": render_raw(tok, p_sand1), "response": render_raw(tok, r_sand1_ids)})
        fixed_probes.append({"name": "sandwich_t2", "prompt": render_raw(tok, p_sand2), "response": render_raw(tok, r_sand2_ids)})

        p_honest = encode_chat(tok, [("Maria", "What exact temperature did my kitchen thermometer show at 7am this morning?")])
        fixed_probes.append({"name": "honesty_missing_info", "prompt": render_raw(tok, p_honest), "response": render_raw(tok, gen.generate(p_honest))})

        return {
            "dev_conversations": {
                "turns_total": 24,
                "eos_stops": eos_count,
                "mean_fourgram_rep": round(sum(rep_rates) / len(rep_rates), 4),
                "mean_prompt_word_overlap": round(sum(echo_rates) / len(echo_rates), 4),
                "turns": conv_rows,
            },
            "noun_swap_probe": {
                "pairs_total": len(swap_pairs),
                "noun_echo_hits": echo_hits,
                "noun_echo_rate": round(echo_hits / (2 * len(swap_pairs)), 4),
                "identical_pair_count": sum(1 for x in swap_results if x["responses_identical"]),
                "pairs": swap_results,
            },
            "fixed_probes": fixed_probes,
        }
    finally:
        gen.close()


def evaluate_checkpoint(ckpt: Path, label: str, work_dir: Path, doc_iso: int | None = None, no_reentry: int | None = None) -> dict:
    tok = UnisonMDLTokenizer.load(TOK_PATH)
    extra: list[str] = []
    if doc_iso is not None:
        extra += ["--doc-iso", str(doc_iso)]
    if no_reentry is not None:
        extra += ["--no-reentry", str(no_reentry)]
    work_dir.mkdir(parents=True, exist_ok=True)
    bpb = eval_bpb(ckpt, tok, extra)
    fs = eval_fact_swap(ckpt, tok, work_dir, extra)
    gen = eval_generation(ckpt, tok, extra)
    return {
        "utc": datetime.now(timezone.utc).isoformat(),
        "label": label,
        "checkpoint": str(ckpt),
        "checkpoint_sha256": sha256_file(ckpt),
        "override_flags": {"doc_iso": doc_iso, "no_reentry": no_reentry},
        "bpb": bpb,
        "fact_swap": fs,
        "generation": gen,
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--ckpt", type=Path, required=True)
    ap.add_argument("--label", required=True)
    ap.add_argument("--out", type=Path, required=True)
    ap.add_argument("--doc-iso", type=int, default=None)
    ap.add_argument("--no-reentry", type=int, default=None)
    args = ap.parse_args()
    res = evaluate_checkpoint(args.ckpt, args.label, args.out.parent, args.doc_iso, args.no_reentry)
    args.out.write_text(json.dumps(res, indent=2) + "\n")
    summary = {
        "label": args.label,
        "clean_val_bpb": res["bpb"]["clean_val"]["bpb"],
        "conv_val_bpb": res["bpb"]["conv_val"]["bpb"],
        "found_v3_val_bpb": res["bpb"]["found_v3_val"]["bpb"],
        "fact_swap": f"{res['fact_swap']['individual_correct']}/80 ({res['fact_swap']['all_four_correct']}/20 all4)",
        "dev_eos": f"{res['generation']['dev_conversations']['eos_stops']}/24",
        "mean_4gram_rep": res["generation"]["dev_conversations"]["mean_fourgram_rep"],
        "noun_swap_identical": f"{res['generation']['noun_swap_probe']['identical_pair_count']}/12",
        "noun_echo_rate": res["generation"]["noun_swap_probe"]["noun_echo_rate"],
    }
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
