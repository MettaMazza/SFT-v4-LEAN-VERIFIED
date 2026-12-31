#!/usr/bin/env python3
"""
Permanent Resumable Phase 4 53.14M Stage 4A Clean-Room Training & Full-Suite Eval Runner.

Reads `unison_v2/runs/public_20261220/phase4_train/phase4_config.json`, runs clean 32-window
(~28-30 min) segments sequentially with zero GPU idle gaps, evaluates every segment on all
5 clean-room metrics (`eval_suite.py`: clean_val + exact matched-byte GPT-2 conv/prose BPB +
balanced 80-q fact-swap + 24-turn dev conversations + 12-pair noun swap + 5 fixed probes),
auto-stops on any `ef != 0` or 2-segment `clean_val` regression, and resumes seamlessly from
the latest completed segment if interrupted or paused.
"""
from __future__ import annotations

import hashlib
import json
import re
import subprocess
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(".")
U2 = ROOT / "unison_v2"
RUN = U2 / "runs/public_20261220"
P2 = RUN / "phase2_ablations"
P4 = RUN / "phase4_train"
CFG_PATH = P4 / "phase4_config.json"

BIN = P2 / "phase2_metal"
METAL = P2 / "phase2.metal"
LEAN = U2 / "lean/.build/unison_v2_lean"

sys.path.insert(0, str(P2))
from eval_suite import evaluate_checkpoint


def mem_free_pct() -> int:
    try:
        out = subprocess.check_output(["memory_pressure", "-Q"], text=True, timeout=10)
        m = re.search(r"System-wide memory free percentage:\s*(\d+)%", out)
        return int(m.group(1)) if m else 100
    except Exception:
        return 100


def wait_for_memory(floor_pct: int) -> int:
    pct = mem_free_pct()
    while pct < floor_pct:
        print(f"[MEM_WAIT] free={pct}% < floor={floor_pct}%; waiting 60s passively...", flush=True)
        time.sleep(60)
        pct = mem_free_pct()
    return pct


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for ch in iter(lambda: f.read(1 << 20), b""):
            h.update(ch)
    return h.hexdigest()


def parse_train_log(log_text: str) -> dict:
    m = re.search(
        r"TRAIN_DONE final_step=(\d+) k\*=(\d+) accepts=(\d+) holds=(\d+) restarts=(\d+) best_val_hi=(\S+) ef=(\d+)",
        log_text,
    )
    if not m:
        raise RuntimeError("Missing TRAIN_DONE in train log")
    tps_matches = re.findall(r"tok/s=(\d+)", log_text)
    tok_per_s = int(tps_matches[-1]) if tps_matches else 0
    k_used = [int(x) for x in re.findall(r"k_used=(\d+)", log_text)]
    return {
        "final_step": int(m.group(1)),
        "k_end": int(m.group(2)),
        "accepts": int(m.group(3)),
        "holds": int(m.group(4)),
        "restarts": int(m.group(5)),
        "best_val_hi": m.group(6),
        "ef": int(m.group(7)),
        "tok_per_s": tok_per_s,
        "k_min_seen": min(k_used) if k_used else int(m.group(2)),
        "k_max_seen": max(k_used) if k_used else int(m.group(2)),
    }


def step_policy_for_seg(cfg: dict, seg_idx: int, switched_to_pol9: bool) -> int:
    by_seg = cfg.get("step_policy_by_segment", {})
    if str(seg_idx) in by_seg:
        return int(by_seg[str(seg_idx)])
    if switched_to_pol9:
        return 9
    return int(cfg["default_step_policy"])


def summarize_eval(seg_idx: int, pol: int, train_stats: dict, ev: dict, wall_s: float, dir_tokens_cum: int) -> dict:
    bpb = ev["bpb"]
    fs = ev["fact_swap"]
    gen = ev["generation"]
    dev = gen["dev_conversations"]
    sw = gen["noun_swap_probe"]
    probes = {p["name"]: p["response"] for p in gen["fixed_probes"]}
    return {
        "utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "seg": seg_idx,
        "step_policy": pol,
        "final_step": train_stats["final_step"],
        "dir_tokens_cum": dir_tokens_cum,
        "accepts": train_stats["accepts"],
        "holds": train_stats["holds"],
        "k_end": train_stats["k_end"],
        "k_range": [train_stats["k_min_seen"], train_stats["k_max_seen"]],
        "tok_per_s": train_stats["tok_per_s"],
        "wall_s": round(wall_s, 1),
        "ef": train_stats["ef"],
        "clean_val_bpb": bpb["clean_val"]["bpb"][1],
        "conv_val_bpb": bpb["conv_val"]["bpb"][1],
        "conv_gap_gpt2": bpb["conv_val"]["gap_vs_gpt2_bpb"],
        "found_v3_val_bpb": bpb["found_v3_val"]["bpb"][1],
        "prose_gap_gpt2": bpb["found_v3_val"]["gap_vs_gpt2_bpb"],
        "fact_swap": f"{fs['individual_correct']}/{fs['individual_total']}",
        "fact_swap_all4": f"{fs['all_four_correct']}/{fs['scenarios_total']}",
        "fact_swap_swapped_pairs": fs["complete_swapped_pairs"],
        "dev_eos": f"{dev['eos_stops']}/{dev['turns_total']}",
        "rep4": dev["mean_fourgram_rep"],
        "prompt_overlap": dev["mean_prompt_word_overlap"],
        "swap_echo_hits": f"{sw['noun_echo_hits']}/{2 * sw['pairs_total']}",
        "swap_identical": f"{sw['identical_pair_count']}/{sw['pairs_total']}",
        "zephyria_probe": probes.get("zephyria_recall", "")[:120],
        "checkpoint": ev["checkpoint"],
        "checkpoint_sha256": ev["checkpoint_sha256"],
    }


def main() -> None:
    cfg = json.loads(CFG_PATH.read_text(encoding="utf-8"))
    run_name = cfg["run_name"]
    out_dir = P4 / run_name
    out_dir.mkdir(parents=True, exist_ok=True)
    stream_dir = Path(cfg["stream_dir"])
    train_u32 = stream_dir / "train.u32"
    val_u32 = stream_dir / "validation.u32"
    assert train_u32.exists() and val_u32.exists(), f"Missing stream files in {stream_dir}"

    total_segs = int(cfg["total_segments"])
    wins_per_seg = int(cfg["wins_per_seg"])
    win_steps = int(cfg["window_steps"])
    steps_per_seg = wins_per_seg * win_steps
    seq_per_win = int(cfg["seq_per_win"])
    mem_floor = int(cfg.get("mem_free_floor_pct", 15))
    start_seg = int(cfg.get("start_segment", 1))
    end_seg = int(cfg.get("end_segment", total_segs))

    progress_path = out_dir / "progress.json"
    progress: list[dict] = json.loads(progress_path.read_text()) if progress_path.exists() else []
    done_segs = {int(r["seg"]): r for r in progress}

    toks_per_step = int(cfg["B_seq"]) * int(cfg["dir_accum"]) * int(cfg["T"])
    print(
        f"[PHASE4] Starting/resuming {run_name}: segs {start_seg}..{end_seg} "
        f"({wins_per_seg} wins = {steps_per_seg} steps = {steps_per_seg * toks_per_step:,} dir tok/seg)",
        flush=True,
    )

    consec_regress = 0
    prev_clean_bpb: float | None = None
    switched_to_pol9 = False
    pol9_k_trigger = int(cfg.get("auto_switch_pol9_on_k_ge", 4))
    pol9_holds_trigger = int(cfg.get("auto_switch_pol9_on_holds_ge", 6))
    prev_k_end: int | None = None
    prev_pol: int | None = None
    for s in sorted(done_segs):
        r = done_segs[s]
        prev_clean_bpb = float(r["clean_val_bpb"])
        prev_k_end = int(r["k_end"])
        prev_pol = int(r["step_policy"])
        if prev_pol == 9 or (prev_k_end >= pol9_k_trigger) or (int(r["holds"]) >= pol9_holds_trigger):
            switched_to_pol9 = True

    for seg_idx in range(start_seg, end_seg + 1):
        seg_dir = out_dir / f"seg_{seg_idx:02d}"
        seg_dir.mkdir(parents=True, exist_ok=True)
        ckpt_out = seg_dir / f"seg_{seg_idx:02d}.u2ckpt"
        eval_json = seg_dir / f"eval_seg_{seg_idx:02d}.json"
        tlog = seg_dir / f"train_seg_{seg_idx:02d}.log"

        if seg_idx in done_segs and ckpt_out.exists() and eval_json.exists():
            r = done_segs[seg_idx]
            print(
                f"[SKIP] seg_{seg_idx:02d} already complete: clean={r['clean_val_bpb']:.4f} "
                f"prose={r['found_v3_val_bpb']:.4f} fs={r['fact_swap']}",
                flush=True,
            )
            prev_clean_bpb = float(r["clean_val_bpb"])
            prev_k_end = int(r["k_end"])
            prev_pol = int(r["step_policy"])
            if prev_pol == 9 or (prev_k_end >= pol9_k_trigger) or (int(r["holds"]) >= pol9_holds_trigger):
                switched_to_pol9 = True
            continue

        free_pct = wait_for_memory(mem_floor)
        pol = step_policy_for_seg(cfg, seg_idx, switched_to_pol9)
        seq_offset = int(cfg.get("base_seq_offset", 0)) + (seg_idx - 1) * wins_per_seg * seq_per_win

        t0 = time.time()
        if not (ckpt_out.exists() and tlog.exists() and "TRAIN_DONE" in tlog.read_text()):
            cmd = [
                str(BIN), "--train",
                "--metal", str(METAL), "--lean", str(LEAN),
                "--train-data", str(train_u32), "--val-data", str(val_u32),
                "--ckpt-out", str(ckpt_out),
                "--k1", str(cfg["k1"]), "--k2", str(cfg["k2"]), "--wd-off", str(cfg["wd_off"]),
                "--k-min", str(cfg["k_min"]), "--k-widen-streak", str(cfg["k_widen_streak"]),
                "--B-seq", str(cfg["B_seq"]), "--dir-accum", str(cfg["dir_accum"]), "--sel-accum", str(cfg["sel_accum"]),
                "--disjoint-sel", "1", "--sel-pos16", str(cfg["sel_pos16"]),
                "--window-steps", str(win_steps),
                "--steps", str(steps_per_seg),
                "--eval-every", "999999", "--eval-batches", str(cfg["eval_batches"]),
                "--save-every", str(steps_per_seg),
                "--seq-offset", str(seq_offset),
                "--doc-iso", str(cfg["doc_iso"]), "--no-reentry", str(cfg["no_reentry"]),
                "--step-policy", str(pol), "--opt-mode", str(cfg["opt_mode"]), "--pos16", str(cfg["pos16"]),
            ]
            if seg_idx == 1 and not cfg.get("init_from_ckpt"):
                cmd += [
                    "--d", str(cfg["d"]), "--L", str(cfg["L"]), "--H", str(cfg["H"]),
                    "--d-ffn", str(cfg["d_ffn"]), "--T", str(cfg["T"]), "--V", str(cfg["V"]),
                    "--arch-v2", str(cfg["arch_mode"]), "--ffn-acts", str(cfg["ffn_acts"]),
                    "--zero-init-proj", str(cfg["zero_init_proj"]),
                    "--k-init", str(cfg["k_init"]),
                ]
            elif seg_idx == 1 and cfg.get("init_from_ckpt"):
                cmd += ["--init-from", str(cfg["init_from_ckpt"]), "--k-init", str(cfg["k_init"])]
            else:
                prev_ckpt = out_dir / f"seg_{seg_idx - 1:02d}" / f"seg_{seg_idx - 1:02d}.u2ckpt"
                assert prev_ckpt.exists(), f"Missing previous checkpoint {prev_ckpt}"
                cmd += ["--resume", str(prev_ckpt)]
                k_override = cfg.get("k_start_by_segment", {}).get(str(seg_idx))
                if k_override is not None:
                    cmd += ["--k-start", str(k_override)]
                elif prev_pol == 8 and pol == 9 and prev_k_end is not None:
                    k_new = max(2, prev_k_end - 2)
                    print(
                        f"[POL_TRANSITION] Switching pol=8 -> pol=9 (mupReadoutStepShift) at seg_{seg_idx:02d} "
                        f"(prev k*={prev_k_end} -> k_start={k_new})",
                        flush=True,
                    )
                    cmd += ["--k-start", str(k_new)]

            print(
                f"[SEG {seg_idx:02d}/{end_seg:02d}] Launching pol={pol} seq_offset={seq_offset} "
                f"free_mem={free_pct}% ...",
                flush=True,
            )
            with tlog.open("w", encoding="utf-8") as lf:
                subprocess.run(cmd, stdout=lf, stderr=subprocess.STDOUT, text=True, check=True)

            # Remove redundant .best copy once final segment ckpt is verified to keep disk usage clean
            best_copy = Path(str(ckpt_out) + ".best")
            if ckpt_out.exists() and best_copy.exists():
                best_copy.unlink()

        train_stats = parse_train_log(tlog.read_text())
        if train_stats["ef"] != 0:
            raise RuntimeError(f"AUTO-STOP: seg_{seg_idx:02d} exited with ef={train_stats['ef']} != 0")

        print(
            f"[SEG {seg_idx:02d}] Train done: step={train_stats['final_step']} acc={train_stats['accepts']}/{wins_per_seg} "
            f"k*={train_stats['k_end']} tok/s={train_stats['tok_per_s']} ef=0. Running 5-metric eval_suite...",
            flush=True,
        )
        ev = evaluate_checkpoint(ckpt_out, f"{run_name}_seg{seg_idx:02d}", seg_dir)
        ev["train_stats"] = train_stats
        ev["step_policy"] = pol
        ev["seq_offset"] = seq_offset
        eval_json.write_text(json.dumps(ev, indent=2) + "\n")

        wall_s = time.time() - t0
        prev_cum = int(done_segs[seg_idx - 1]["dir_tokens_cum"]) if (seg_idx - 1) in done_segs else (seg_idx - 1) * steps_per_seg * toks_per_step
        row = summarize_eval(seg_idx, pol, train_stats, ev, wall_s, prev_cum + steps_per_seg * toks_per_step)
        done_segs[seg_idx] = row
        progress = [done_segs[k] for k in sorted(done_segs)]
        progress_path.write_text(json.dumps(progress, indent=2) + "\n")

        print(
            f"SEG_DONE seg={seg_idx:02d} step={row['final_step']} tok={row['dir_tokens_cum']:,} "
            f"pol={pol} acc={row['accepts']}/{wins_per_seg} k*={row['k_end']} tps={row['tok_per_s']} "
            f"clean={row['clean_val_bpb']:.4f} conv={row['conv_val_bpb']:.4f} prose={row['found_v3_val_bpb']:.4f} "
            f"fs={row['fact_swap']} eos={row['dev_eos']} rep4={row['rep4']:.3f} swap_echo={row['swap_echo_hits']} "
            f"wall={row['wall_s']}s",
            flush=True,
        )

        # Optional disk-safe checkpoint pruning (always keep seg_01, latest 2 segs, and every keep_every-th milestone)
        keep_every = int(cfg.get("keep_ckpt_every_n", 0))
        if keep_every > 0:
            old_idx = seg_idx - 2
            if old_idx > 1 and (old_idx % keep_every) != 0:
                old_ckpt = out_dir / f"seg_{old_idx:02d}" / f"seg_{old_idx:02d}.u2ckpt"
                if old_ckpt.exists():
                    old_ckpt.unlink()
                    print(f"[PRUNE] Removed intermediate checkpoint {old_ckpt.name} (preserving eval/log + milestones)", flush=True)

        # Auto-stop guard: 2 consecutive segments where clean_val_bpb worsens by > 0.002
        cur_clean = float(row["clean_val_bpb"])
        if prev_clean_bpb is not None and cur_clean > prev_clean_bpb + 0.002:
            consec_regress += 1
            print(
                f"[WARN] clean_val_bpb regressed {prev_clean_bpb:.4f} -> {cur_clean:.4f} (streak={consec_regress})",
                flush=True,
            )
            if consec_regress >= 2:
                print("[AUTO_STOP] 2 consecutive clean_val_bpb regressions; pausing cleanly for audit.", flush=True)
                sys.exit(2)
        else:
            consec_regress = 0
        prev_clean_bpb = cur_clean
        prev_k_end = int(row["k_end"])
        prev_pol = pol
        if pol == 9 or prev_k_end >= pol9_k_trigger or int(row["holds"]) >= pol9_holds_trigger:
            switched_to_pol9 = True

    print(f"=== PHASE4 {run_name} ALL {end_seg - start_seg + 1} SEGMENTS COMPLETE ===", flush=True)


if __name__ == "__main__":
    main()
