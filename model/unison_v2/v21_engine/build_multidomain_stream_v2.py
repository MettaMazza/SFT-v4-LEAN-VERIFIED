#!/usr/bin/env python3
"""
Clean-Room V=2,729 Large-Scale Multi-Domain Prose + Human Q&A Stream Builder (v2 — Zero Oversampling).

Builds `unison_v2/runs/public_20261220/phase4_stream_multidomain_v2/` strictly under the locked
clean-room `public_20261220/data/mdl.json` (`V=2,729`, SHA `ead36d22...`) tokenizer with:
  - ZERO GPT-4 / OpenAI synthetic data (`TinyStories`, `alpaca`, `openhermes` strictly excluded)
  - ZERO `:8084` dialogue oversampling (all `[WHY]` thinking+response SFT reserved cleanly for Stage 4B)
  - ZERO eval/dev/withheld leakage (`guard.py` + exact 48-char shingles & titles from CLEAN_VAL, FOUND_VAL, CONV_VAL)
  - 1,536 interleaved `[512 dir | 128 sel]` windows = 402.65M dir + 100.66M sel = 503.32M total tokens (~2.01 GB)
  - 94.53% single-pass fresh human prose (EnWiki 1..5 + SimpleWiki + C4 shards 0..1 + locked Constitution)
  -  5.47% clean human Q&A & multi-turn dialogue (OASST1 non-synthetic + Dolly-15k; 50% natural / 50% framed)
  - Memory-safe 16-bucket streaming design (< 1.5 GB peak RAM, 4 CPU workers, zero GPU impact).
"""
from __future__ import annotations

import array
import functools
import gzip
import hashlib
import json
import multiprocessing as mp
import random
import re
import shutil
import struct
import sys
import time
from pathlib import Path

ROOT = Path(".")
U2 = ROOT / "unison_v2"
RUN = U2 / "runs/public_20261220"
RAW_DIR = ROOT / "unison_v1/data/raw"
CONST_PATH = ROOT / "unison_v1/constitution/UNISON_CONSTITUTION.txt"
TOK_PATH = RUN / "data/mdl.json"
OUT_DIR = RUN / "phase4_stream_multidomain_v2"
GUARD_DIR = U2 / "runs/fresh_20261216/expansion/eval_exclusions"

CLEAN_VAL = RUN / "course_v4/materialized/b6d7c9025c0fe491f908209d6828b6943f662294f9aa0313120de5be7f075566/validation.u32"
FOUND_VAL = RUN / "phase2_ablations/found_v3_val_v2729.u32"
CONV_VAL = RUN / "phase2_ablations/conv_val_v2729.u32"

LOCKED_TOK_SHA = "ead36d22fc4d296d97474b622f960e81104bf5159dffbf14861e1b21266f8f6c"
LOCKED_CONST_SHA = "f4433fef983d2c014c31fec59b59daf3622b1bcb1cdaac2d3a05df1798261298"

sys.path.insert(0, str(U2 / "data"))
from build_mdl_tokenizer import FRAME_EOS, UnisonMDLTokenizer, split_lossless_chunks
from prepare_phase4_corpora import iter_wiki_bz2

sys.path.insert(0, str(GUARD_DIR))
import guard

T = 512
DIR_PROSE_PER_WIN = 484
DIR_QA_PER_WIN = 28
SEL_PROSE_PER_WIN = 121
SEL_QA_PER_WIN = 7
DIR_SEQS_PER_WIN = DIR_PROSE_PER_WIN + DIR_QA_PER_WIN  # 512
SEL_SEQS_PER_WIN = SEL_PROSE_PER_WIN + SEL_QA_PER_WIN  # 128

N_BUCKETS = 16
WINS_PER_BUCKET = 96
N_WINDOWS = N_BUCKETS * WINS_PER_BUCKET  # 1,536 windows = 402.65M dir + 100.66M sel = 503.32M total tok
WORKERS = 4
FLUSH_DOCS = 2048

SPEAKER_NAMES = [
    "Alex", "Sam", "Maya", "Chris", "Jordan", "Elena", "Noah", "Priya",
    "Devon", "Hannah", "Liam", "Tessa", "Omar", "Clara", "Ben", "Nadia",
    "Owen", "Zara", "Leo", "Grace", "Mateo", "Ruby", "Kieran", "Sora",
]

C4_JUNK = (
    "cookie", "privacy policy", "terms of service", "all rights reserved",
    "subscribe", "newsletter", "sign up", "click here", "javascript",
    "copyright ©", "http://", "https://", "www.", "comment below",
    "buy now", "add to cart", "free shipping", "promo code", "disclaimer:",
    "powered by wordpress", "follow us on", "share this article",
)

WIKI_EXCLUDE = (
    "is a commune", "was a commune", "is a municipality", "is a village in",
    "is a small town in", "is a census-designated place", "is an unincorporated community",
    "pay-per-view", "wrestlemania", "discography", "billboard hot",
)

_WS_RE = re.compile(r"\s+")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for ch in iter(lambda: f.read(1 << 20), b""):
            h.update(ch)
    return h.hexdigest()


def norm_text(s: str) -> str:
    return _WS_RE.sub(" ", s.lower()).strip()


def build_val_shingles(tok: UnisonMDLTokenizer) -> tuple[set[str], set[str]]:
    shingles: set[str] = set()
    titles: set[str] = set()
    for p in (CLEAN_VAL, FOUND_VAL, CONV_VAL):
        raw = p.read_bytes()
        ids = list(struct.unpack(f"<{len(raw) // 4}I", raw))
        syms = tok.decode_to_symbols(ids)
        buf = bytearray()
        docs: list[str] = []
        for s in syms:
            if s < 256:
                buf.append(s)
            elif s == FRAME_EOS and buf:
                docs.append(buf.decode("utf-8", "replace"))
                buf.clear()
        if buf:
            docs.append(buf.decode("utf-8", "replace"))
        for doc in docs:
            for ln in doc.splitlines():
                nl = norm_text(ln)
                if 8 <= len(nl) <= 80:
                    titles.add(nl)
            nd = norm_text(doc)
            for i in range(0, max(0, len(nd) - 48) + 1, 24):
                shingles.add(nd[i : i + 48])
    return shingles, titles


def overlaps_val(txt: str, val_shingles: set[str], val_titles: set[str], g_spans, g_whole) -> bool:
    if guard.overlap(txt, g_spans):
        return True
    first_ln = norm_text(txt.splitlines()[0]) if txt.splitlines() else ""
    if first_ln and first_ln in val_titles:
        return True
    nd = norm_text(txt)
    if nd in g_whole:
        return True
    n = len(nd)
    for i in range(0, max(0, n - 48) + 1, 24):
        if nd[i : i + 48] in val_shingles:
            return True
    return False


def split_and_bucket(key: str) -> tuple[bool, int]:
    d = hashlib.sha256(key.encode("utf-8")).digest()
    return ((d[0] % 5) == 0, d[1] % N_BUCKETS)


def is_clean_wiki(txt: str) -> bool:
    t = txt.strip()
    if not (500 <= len(t) <= 9500):
        return False
    low = t[:700].lower()
    if any(m in low for m in WIKI_EXCLUDE):
        return False
    sample = t[:500]
    ok = sum(1 for c in sample if c.isascii() and (c.isalpha() or c.isspace() or c in ".,?!'\"-:;()0123456789"))
    if ok < 0.94 * len(sample):
        return False
    return t.count(".") >= 4


def is_clean_c4(txt: str) -> bool:
    t = txt.strip()
    if not (450 <= len(t) <= 5500):
        return False
    low = t.lower()
    if any(m in low for m in C4_JUNK):
        return False
    if "@" in t or "{" in t or "}" in t or "```" in t or "|" in t:
        return False
    head = t[:600]
    alpha = sum(1 for c in head if c.isalpha() or c.isspace())
    if alpha < 0.84 * len(head):
        return False
    lines = [ln.strip() for ln in t.splitlines() if ln.strip()]
    if not lines or len(lines) > 25:
        return False
    if sum(len(ln) for ln in lines) / len(lines) < 70:
        return False
    return t.count(".") >= 3


def collect_oasst1(val_shingles, val_titles, g_spans, g_whole):
    convos: list[tuple[str, list[tuple[str, str]]]] = []
    blocked = 0
    path = RAW_DIR / "oasst1.trees.jsonl.gz"

    def walk(node: dict, hist: list[tuple[str, str]], tid: str):
        nonlocal blocked
        if node.get("deleted") or node.get("synthetic") or node.get("lang") != "en":
            return
        if node.get("review_result") is False:
            return
        txt = (node.get("text") or "").strip()
        if not (10 <= len(txt) <= 2200):
            return
        role = node.get("role")
        if role not in ("prompter", "assistant"):
            return
        new_hist = hist + [(role, txt)]
        replies = node.get("replies") or []
        valid_children = [
            c for c in replies
            if not c.get("deleted") and not c.get("synthetic") and c.get("lang") == "en" and c.get("review_result") is not False
        ]
        if valid_children and len(new_hist) < 6:
            valid_children.sort(key=lambda c: (c.get("rank") if c.get("rank") is not None else 99))
            for ch in valid_children[:1]:
                walk(ch, new_hist, tid)
        elif role == "assistant" and len(new_hist) >= 2:
            full = "\n".join(x for _, x in new_hist)
            low = full.lower()
            if "as an ai" in low or "openai" in low or "chatgpt" in low or "language model" in low:
                return
            if overlaps_val(full, val_shingles, val_titles, g_spans, g_whole):
                blocked += 1
                return
            convos.append((f"oasst1:{tid}:{len(convos)}", new_hist))

    with gzip.open(path, "rt", encoding="utf-8", errors="ignore") as f:
        for ln in f:
            try:
                obj = json.loads(ln)
            except Exception:
                continue
            pr = obj.get("prompt")
            if pr:
                walk(pr, [], str(obj.get("message_tree_id", "")))
    return convos, blocked


def collect_dolly(val_shingles, val_titles, g_spans, g_whole):
    convos: list[tuple[str, list[tuple[str, str]]]] = []
    blocked = 0
    path = RAW_DIR / "databricks-dolly-15k.jsonl"
    with path.open("r", encoding="utf-8", errors="ignore") as f:
        for i, ln in enumerate(f):
            try:
                obj = json.loads(ln)
            except Exception:
                continue
            inst = (obj.get("instruction") or "").strip()
            ctx = (obj.get("context") or "").strip()
            resp = (obj.get("response") or "").strip()
            if not (10 <= len(inst) <= 1000 and 5 <= len(resp) <= 2000):
                continue
            if len(ctx) > 1600:
                continue
            user_msg = f"{ctx}\n\n{inst}" if ctx else inst
            full = user_msg + "\n" + resp
            if overlaps_val(full, val_shingles, val_titles, g_spans, g_whole):
                blocked += 1
                continue
            convos.append((f"dolly:{i}", [("prompter", user_msg), ("assistant", resp)]))
    return convos, blocked


_W_TOK: UnisonMDLTokenizer | None = None


def _init_worker(tok_path: str) -> None:
    global _W_TOK
    _W_TOK = UnisonMDLTokenizer.load(Path(tok_path))


@functools.lru_cache(maxsize=200000)
def _enc_chunk(chunk: bytes) -> tuple[int, ...]:
    assert _W_TOK is not None
    return tuple(_W_TOK.encode_symbols(list(chunk)))


def _encode_batch(items: list[tuple[bool, int, str]]) -> list[tuple[bool, int, bytes]]:
    out: list[tuple[bool, int, bytes]] = []
    for is_sel, bkt, txt in items:
        arr = array.array("I")
        raw = txt.encode("utf-8")
        for ch in split_lossless_chunks(raw):
            arr.extend(_enc_chunk(ch))
        arr.append(FRAME_EOS)
        out.append((is_sel, bkt, arr.tobytes()))
    return out


def pack_bucket_prose(u32_path: Path, target_seqs: int, rng: random.Random) -> tuple[list[array.array], int]:
    """Load EOS-delimited docs from a single bucket file, shuffle docs, and pack into T=512 sequences."""
    raw = u32_path.read_bytes()
    arr = array.array("I")
    arr.frombytes(raw)
    total_tok = len(arr)
    docs: list[array.array] = []
    start = 0
    for i, v in enumerate(arr):
        if v == FRAME_EOS:
            docs.append(arr[start : i + 1])
            start = i + 1
    if start < len(arr):
        d = arr[start:]
        d.append(FRAME_EOS)
        docs.append(d)
    del arr, raw
    rng.shuffle(docs)
    buf = array.array("I")
    seqs: list[array.array] = []
    cursor = 0
    while len(seqs) < target_seqs:
        if cursor >= len(docs):
            rng.shuffle(docs)
            cursor = 0
        buf.extend(docs[cursor])
        cursor += 1
        while len(buf) >= T and len(seqs) < target_seqs:
            seqs.append(buf[:T])
            buf = buf[T:]
    return seqs, total_tok


def pack_dialogue_seqs(dlg_arrays: list[array.array], target_seqs: int, rng: random.Random) -> list[array.array]:
    eligible = [a for a in dlg_arrays if 16 <= len(a) <= T]
    assert eligible, "No eligible dialogues <= T=512"
    idx = list(range(len(eligible)))
    rng.shuffle(idx)
    seqs: list[array.array] = []
    cur = array.array("I")
    pos = 0
    while len(seqs) < target_seqs:
        if pos >= len(idx):
            rng.shuffle(idx)
            pos = 0
        d = eligible[idx[pos]]
        pos += 1
        if len(cur) + len(d) > T:
            if len(cur) < T:
                cur.extend([FRAME_EOS] * (T - len(cur)))
            seqs.append(cur)
            cur = array.array("I", d)
        else:
            cur.extend(d)
    return seqs


def main() -> None:
    t0 = time.time()
    assert sha256_file(TOK_PATH) == LOCKED_TOK_SHA, "Tokenizer SHA mismatch!"
    assert sha256_file(CONST_PATH) == LOCKED_CONST_SHA, "Constitution SHA mismatch!"
    tok = UnisonMDLTokenizer.load(TOK_PATH)
    assert tok.vocab_size == 2729 and FRAME_EOS == 260

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    tmp_dir = OUT_DIR / "_tmp_buckets"
    if tmp_dir.exists():
        shutil.rmtree(tmp_dir)
    tmp_dir.mkdir(parents=True, exist_ok=True)

    print("[1/5] Loading guard + exact validation shingles (CLEAN_VAL, FOUND_VAL, CONV_VAL)...", flush=True)
    g_spans = guard.keys()
    g_whole = guard.whole_turn_keys()
    val_shingles, val_titles = build_val_shingles(tok)
    print(f"  val_shingles={len(val_shingles):,} val_titles={len(val_titles):,} [{time.time()-t0:.1f}s]", flush=True)

    # 2. Collect clean human OASST1 + Dolly-15k (NO :8084 in Stage 4A pretraining!)
    print("[2/5] Collecting clean human OASST1 + Dolly-15k Q&A (zero :8084 oversampling)...", flush=True)
    oasst, blk_o = collect_oasst1(val_shingles, val_titles, g_spans, g_whole)
    dolly, blk_d = collect_dolly(val_shingles, val_titles, g_spans, g_whole)
    dir_qa_arrays: list[array.array] = []
    sel_qa_arrays: list[array.array] = []
    for idx_c, (ckey, turns) in enumerate(oasst + dolly):
        name = SPEAKER_NAMES[idx_c % len(SPEAKER_NAMES)]
        if idx_c % 2 == 0:
            lines = [f"{name if role == 'prompter' else 'Unison'}: {txt}" for role, txt in turns]
            ids = tok.encode_text("\n".join(lines)) + [FRAME_EOS]
        else:
            ids = []
            for role, txt in turns:
                ids.extend(tok.encode_dialogue_turn(name if role == "prompter" else "Unison", txt, thinking=None, add_eos=False))
            ids.append(FRAME_EOS)
        if len(ids) <= T:
            a = array.array("I", ids)
            is_sel, _ = split_and_bucket(ckey)
            if is_sel:
                sel_qa_arrays.append(a)
            else:
                dir_qa_arrays.append(a)
    print(
        f"  OASST1={len(oasst):,} (blk={blk_o}) Dolly={len(dolly):,} (blk={blk_d}) -> "
        f"qa_dir={len(dir_qa_arrays):,} qa_sel={len(sel_qa_arrays):,} [{time.time()-t0:.1f}s]",
        flush=True,
    )

    # 3. Stream-encode massive fresh human prose into 16 hash buckets (< 1.5 GB peak RAM, 4 workers)
    print(f"[3/5] Streaming & encoding ~1.55 GB fresh human prose into {N_BUCKETS} buckets on {WORKERS} workers...", flush=True)
    dir_fhs = [(tmp_dir / f"dir_{b:02d}.u32").open("wb", buffering=1 << 18) for b in range(N_BUCKETS)]
    sel_fhs = [(tmp_dir / f"sel_{b:02d}.u32").open("wb", buffering=1 << 18) for b in range(N_BUCKETS)]
    counts = {"sw_dir": 0, "sw_sel": 0, "ew_dir": 0, "ew_sel": 0, "c4_dir": 0, "c4_sel": 0, "blocked_prose": 0}
    tot_tok = {"dir": 0, "sel": 0}
    pending: list[tuple[bool, int, str]] = []

    ctx = mp.get_context("spawn")
    with ctx.Pool(WORKERS, initializer=_init_worker, initargs=(str(TOK_PATH),)) as pool:
        def flush_pending():
            nonlocal pending
            if not pending:
                return
            sub_batches = [pending[i : i + 256] for i in range(0, len(pending), 256)]
            for res in pool.imap(_encode_batch, sub_batches):
                for is_sel, bkt, raw_b in res:
                    n_t = len(raw_b) // 4
                    if is_sel:
                        sel_fhs[bkt].write(raw_b)
                        tot_tok["sel"] += n_t
                    else:
                        dir_fhs[bkt].write(raw_b)
                        tot_tok["dir"] += n_t
            pending = []

        # Locked verbatim Constitution lightly in bucket 0 of both splits
        const_text = CONST_PATH.read_text(encoding="utf-8").strip()
        for b in range(N_BUCKETS):
            pending.append((False, b, const_text))
            pending.append((True, b, const_text))
        flush_pending()

        # SimpleWiki (~150 MB clean raw)
        sw_bytes = 0
        for key, txt in iter_wiki_bz2(RAW_DIR / "simplewiki-latest-pages-articles.xml.bz2", 900_000_000):
            if not is_clean_wiki(txt):
                continue
            if overlaps_val(txt, val_shingles, val_titles, g_spans, g_whole):
                counts["blocked_prose"] += 1
                continue
            is_sel, bkt = split_and_bucket(f"sw:{key}")
            pending.append((is_sel, bkt, txt))
            counts["sw_sel" if is_sel else "sw_dir"] += 1
            sw_bytes += len(txt.encode("utf-8"))
            if len(pending) >= FLUSH_DOCS:
                flush_pending()
            if sw_bytes >= 150_000_000:
                break
        flush_pending()
        print(
            f"  SimpleWiki done: dir={counts['sw_dir']:,} sel={counts['sw_sel']:,} ({sw_bytes/1e6:.1f} MB) "
            f"cum_tok=({tot_tok['dir']/1e6:.1f}M/{tot_tok['sel']/1e6:.1f}M) [{time.time()-t0:.1f}s]",
            flush=True,
        )

        # EnWiki multistreams 1..5 (~185 MB clean raw each -> ~925 MB total)
        ms_files = [
            "enwiki-latest-pages-articles-multistream1.xml-p1p41242.bz2",
            "enwiki-latest-pages-articles-multistream2.xml-p141243p151573.bz2",
            "enwiki-latest-pages-articles-multistream3.xml-p151574p311329.bz2",
            "enwiki-latest-pages-articles-multistream4.xml-p311330p558391.bz2",
            "enwiki-latest-pages-articles-multistream5.xml-p558392p958045.bz2",
        ]
        # Match actual filenames dynamically so typos never break
        actual_ms = sorted(
            p.name for p in RAW_DIR.glob("enwiki-latest-pages-articles-multistream*.bz2")
            if not p.name.startswith("._")
        )
        ew_bytes = 0
        for ms in actual_ms:
            ms_got = 0
            for key, txt in iter_wiki_bz2(RAW_DIR / ms, 1_400_000_000):
                if not is_clean_wiki(txt):
                    continue
                if overlaps_val(txt, val_shingles, val_titles, g_spans, g_whole):
                    counts["blocked_prose"] += 1
                    continue
                is_sel, bkt = split_and_bucket(f"ew:{ms[:32]}:{key}")
                pending.append((is_sel, bkt, txt))
                counts["ew_sel" if is_sel else "ew_dir"] += 1
                n_b = len(txt.encode("utf-8"))
                ms_got += n_b
                ew_bytes += n_b
                if len(pending) >= FLUSH_DOCS:
                    flush_pending()
                if ms_got >= 185_000_000:
                    break
            flush_pending()
            print(
                f"  EnWiki {ms[:42]} done: +{ms_got/1e6:.1f} MB (tot={ew_bytes/1e6:.1f} MB) "
                f"cum_tok=({tot_tok['dir']/1e6:.1f}M/{tot_tok['sel']/1e6:.1f}M) [{time.time()-t0:.1f}s]",
                flush=True,
            )

        # C4 clean web prose (~270 MB clean raw per shard -> ~540 MB total)
        c4_bytes = 0
        for tag, fname in [("s0", "c4-train.00000-of-01024.json.gz"), ("s1", "c4-train.00001-of-01024.json.gz")]:
            got_s = 0
            with gzip.open(RAW_DIR / fname, "rt", encoding="utf-8", errors="ignore") as f:
                for i, ln in enumerate(f):
                    try:
                        obj = json.loads(ln)
                    except Exception:
                        continue
                    txt = (obj.get("text") or "").strip()
                    if not is_clean_c4(txt):
                        continue
                    if overlaps_val(txt, val_shingles, val_titles, g_spans, g_whole):
                        counts["blocked_prose"] += 1
                        continue
                    txt = re.sub(r"\n{3,}", "\n\n", txt)
                    is_sel, bkt = split_and_bucket(f"c4:{tag}:{i}")
                    pending.append((is_sel, bkt, txt))
                    counts["c4_sel" if is_sel else "c4_dir"] += 1
                    n_b = len(txt.encode("utf-8"))
                    got_s += n_b
                    c4_bytes += n_b
                    if len(pending) >= FLUSH_DOCS:
                        flush_pending()
                    if got_s >= 270_000_000:
                        break
            flush_pending()
            print(
                f"  C4 {tag} done: +{got_s/1e6:.1f} MB (tot={c4_bytes/1e6:.1f} MB) "
                f"cum_tok=({tot_tok['dir']/1e6:.1f}M/{tot_tok['sel']/1e6:.1f}M) [{time.time()-t0:.1f}s]",
                flush=True,
            )

    for fh in dir_fhs + sel_fhs:
        fh.close()

    print(
        f"[4/5] Packing {N_WINDOWS} interleaved windows ({N_BUCKETS} buckets x {WINS_PER_BUCKET} wins; "
        f"unique prose dir={tot_tok['dir']:,} sel={tot_tok['sel']:,})...",
        flush=True,
    )
    rng = random.Random(2026122802)
    train_u32 = OUT_DIR / "train.u32"
    val_u32 = OUT_DIR / "validation.u32"
    h = hashlib.sha256()

    with train_u32.open("wb", buffering=1 << 22) as fout:
        for b in range(N_BUCKETS):
            d_p_seqs, _ = pack_bucket_prose(tmp_dir / f"dir_{b:02d}.u32", WINS_PER_BUCKET * DIR_PROSE_PER_WIN, rng)
            s_p_seqs, _ = pack_bucket_prose(tmp_dir / f"sel_{b:02d}.u32", WINS_PER_BUCKET * SEL_PROSE_PER_WIN, rng)
            d_q_seqs = pack_dialogue_seqs(dir_qa_arrays, WINS_PER_BUCKET * DIR_QA_PER_WIN, rng)
            s_q_seqs = pack_dialogue_seqs(sel_qa_arrays, WINS_PER_BUCKET * SEL_QA_PER_WIN, rng)
            for w in range(WINS_PER_BUCKET):
                win_dir = (
                    d_p_seqs[w * DIR_PROSE_PER_WIN : (w + 1) * DIR_PROSE_PER_WIN]
                    + d_q_seqs[w * DIR_QA_PER_WIN : (w + 1) * DIR_QA_PER_WIN]
                )
                rng.shuffle(win_dir)
                for seq in win_dir:
                    rb = seq.tobytes()
                    fout.write(rb)
                    h.update(rb)
                win_sel = (
                    s_p_seqs[w * SEL_PROSE_PER_WIN : (w + 1) * SEL_PROSE_PER_WIN]
                    + s_q_seqs[w * SEL_QA_PER_WIN : (w + 1) * SEL_QA_PER_WIN]
                )
                rng.shuffle(win_sel)
                for seq in win_sel:
                    rb = seq.tobytes()
                    fout.write(rb)
                    h.update(rb)
            del d_p_seqs, s_p_seqs, d_q_seqs, s_q_seqs
            print(f"  Packed bucket {b + 1:02d}/{N_BUCKETS} ({(b + 1) * WINS_PER_BUCKET}/{N_WINDOWS} wins) [{time.time()-t0:.1f}s]", flush=True)
        tail = struct.pack("<I", FRAME_EOS)
        fout.write(tail)
        h.update(tail)

    shutil.rmtree(tmp_dir)

    val_bytes = CLEAN_VAL.read_bytes()[: 65537 * 4]
    val_u32.write_bytes(val_bytes)
    val_sha = sha256_file(val_u32)

    dir_prose_needed = N_WINDOWS * DIR_PROSE_PER_WIN * T
    sel_prose_needed = N_WINDOWS * SEL_PROSE_PER_WIN * T
    manifest = {
        "utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "version": "v2_large_zero_oversampling",
        "tokenizer": str(TOK_PATH),
        "tokenizer_sha256": LOCKED_TOK_SHA,
        "constitution_sha256": LOCKED_CONST_SHA,
        "vocab_size": 2729,
        "zero_gpt4_synthetic": True,
        "zero_eval_and_withheld_overlap": True,
        "zero_thk8084_pretrain_oversampling": True,
        "windows": N_WINDOWS,
        "seq_per_win": DIR_SEQS_PER_WIN + SEL_SEQS_PER_WIN,
        "dir_tokens": N_WINDOWS * DIR_SEQS_PER_WIN * T,
        "sel_tokens": N_WINDOWS * SEL_SEQS_PER_WIN * T,
        "total_train_tokens": N_WINDOWS * (DIR_SEQS_PER_WIN + SEL_SEQS_PER_WIN) * T,
        "unique_prose_tokens": {"dir": tot_tok["dir"], "sel": tot_tok["sel"]},
        "prose_repeat_ratio": {
            "dir": round(dir_prose_needed / max(1, tot_tok["dir"]), 3),
            "sel": round(sel_prose_needed / max(1, tot_tok["sel"]), 3),
        },
        "source_doc_counts": counts,
        "dialogue_counts": {
            "oasst1_total": len(oasst),
            "dolly_total": len(dolly),
            "qa_dir_le_512": len(dir_qa_arrays),
            "qa_sel_le_512": len(sel_qa_arrays),
            "blocked_oasst1": blk_o,
            "blocked_dolly": blk_d,
        },
        "mix_per_window": {
            "prose_pct": round(100.0 * DIR_PROSE_PER_WIN / DIR_SEQS_PER_WIN, 3),
            "human_qa_dialogue_pct": round(100.0 * DIR_QA_PER_WIN / DIR_SEQS_PER_WIN, 3),
            "thk8084_dialogue_pct": 0.0,
        },
        "train_u32_bytes": train_u32.stat().st_size,
        "train_u32_sha256": h.hexdigest(),
        "val_u32_bytes": val_u32.stat().st_size,
        "val_u32_sha256": val_sha,
        "elapsed_s": round(time.time() - t0, 1),
    }
    (OUT_DIR / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(f"[5/5] DONE in {time.time()-t0:.1f}s! train.u32={train_u32.stat().st_size/1e6:.1f} MB sha={h.hexdigest()[:12]}", flush=True)


if __name__ == "__main__":
    main()
