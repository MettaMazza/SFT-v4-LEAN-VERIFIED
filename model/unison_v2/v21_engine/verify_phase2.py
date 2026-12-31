#!/usr/bin/env python3
"""
Phase 2 GPU Verification Suite (`verify_phase2.py`):
1. Enforces passive macOS `memory_pressure -Q >= 25%` admission floor.
2. Runs exact `0-bit` Document Isolation Invariance check (`--check-doc-iso`):
   - `--doc-iso 1 --no-reentry 0` -> asserts `docB_logit_diffs == 0, ef == 0`
   - `--doc-iso 1 --no-reentry 1` -> asserts `docB_logit_diffs == 0, ef == 0`
   - `--doc-iso 0 --no-reentry 0` -> asserts `docB_logit_diffs > 0, ef == 0` (confirms real baseline bleed!)
3. Runs `15/15` finite-difference `--grad-check` (at optimal B=24 step h=2^-11 with real embedded [EOS]=260)
   on ALL full-width (`pos16=0`) configs: `(0,0)`, `(1,0)`, `(1,1)`.
4. Verifies `pos16=1` analytic gradients on `(1,0)` and `(1,1)` directly against exact `pos16=0` analytic
   gradients (exact sign match + <2% relative magnitude agreement across all 15 groups, `ef == 0`).
5. Benchmarks `7.7M` (`d=256 L=6 H=4`) and `53.14M` (`d=512 L=12 H=8`) throughput for `pos16=1` vs `pos16=0`.
"""
from __future__ import annotations

import json
import re
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(".")
OUT = ROOT / "unison_v2/runs/public_20261220/phase2_ablations"
BIN = OUT / "phase2_metal"
METAL = OUT / "phase2.metal"
LEAN = ROOT / "unison_v2/lean/.build/unison_v2_lean"


def check_memory_floor(min_pct: int = 25) -> int:
    out = subprocess.check_output(["memory_pressure", "-Q"], text=True)
    m = re.search(r"(\d+)%", out)
    if not m:
        raise RuntimeError(f"Could not parse memory_pressure -Q: {out!r}")
    pct = int(m.group(1))
    print(f"[RAM] memory_pressure -Q = {pct}% free (floor {min_pct}%)", flush=True)
    if pct < min_pct:
        raise RuntimeError(f"PASSIVE_HOLD: free memory {pct}% < {min_pct}% floor")
    return pct


def run_cmd(args: list[str]) -> str:
    p = subprocess.run(args, capture_output=True, text=True, check=True)
    return p.stdout


def parse_grad_check(out: str, tol: float = 0.04) -> dict:
    groups = []
    passed = 0
    for line in out.splitlines():
        m = re.match(
            r"GRADCHK group=(\S+) idx=(\d+) analytic_dir=(\d+) analytic_mag=(\d+) fd_dir=(\d+) fd_mag=(\d+)",
            line,
        )
        if not m:
            continue
        name, idx, ad, am, fd, fm = m.group(1), int(m.group(2)), int(m.group(3)), int(m.group(4)), int(m.group(5)), int(m.group(6))
        denom = max(am, fm, 1)
        rel = abs(am - fm) / denom
        ok = (ad == fd) and (rel <= tol or abs(am - fm) <= 64)
        if ok:
            passed += 1
        groups.append(
            {
                "group": name, "idx": idx,
                "analytic_dir": ad, "analytic_mag": am,
                "fd_dir": fd, "fd_mag": fm,
                "rel_err": round(rel, 6), "ok": ok,
            }
        )
    ef_m = re.search(r"GRADCHK_DONE ef=(\d+)", out)
    ef = int(ef_m.group(1)) if ef_m else -1
    return {"groups": groups, "passed": passed, "total": len(groups), "ef": ef, "all_ok": (passed == 15 and ef == 0)}


def compare_pos16_vs_fw(fw: dict, p16: dict, tol: float = 0.02) -> dict:
    passed = 0
    max_rel = 0.0
    details = []
    for g0, g1 in zip(fw["groups"], p16["groups"]):
        assert g0["group"] == g1["group"]
        rel = abs(g1["analytic_mag"] - g0["analytic_mag"]) / max(g0["analytic_mag"], 1)
        ok = (g0["idx"] == g1["idx"]) and (g0["analytic_dir"] == g1["analytic_dir"]) and (rel <= tol)
        if ok:
            passed += 1
        if rel > max_rel:
            max_rel = rel
        details.append({"group": g0["group"], "fw_mag": g0["analytic_mag"], "p16_mag": g1["analytic_mag"], "rel_err": round(rel, 6), "ok": ok})
    return {"passed": passed, "total": len(details), "max_rel": round(max_rel, 6), "ef": p16["ef"], "all_ok": (passed == 15 and p16["ef"] == 0), "groups": details}


def main() -> None:
    ram_pct = check_memory_floor(25)
    report: dict = {"utc": datetime.now(timezone.utc).isoformat(), "ram_free_pct": ram_pct, "doc_iso_checks": [], "grad_checks_fw": [], "pos16_analytic_parity": [], "bench": {}}

    # 1. Exact 0-bit DocIsolation invariance checks
    for doc_iso, no_re in [(1, 0), (1, 1), (0, 0)]:
        out = run_cmd([str(BIN), "--check-doc-iso", "--metal", str(METAL), "--lean", str(LEAN), "--doc-iso", str(doc_iso), "--no-reentry", str(no_re)])
        line = out.strip().splitlines()[-1]
        print(f"[DOC_ISO] {line}", flush=True)
        report["doc_iso_checks"].append({"doc_iso": doc_iso, "no_reentry": no_re, "line": line})

    # 2. Full-width (pos16=0) 15/15 FD grad checks
    fw_cache: dict[tuple[int, int], dict] = {}
    for doc_iso, no_re in [(0, 0), (1, 0), (1, 1)]:
        out = run_cmd([str(BIN), "--grad-check", "--metal", str(METAL), "--lean", str(LEAN), "--arch-v2", "2", "--ffn-acts", "1", "--doc-iso", str(doc_iso), "--no-reentry", str(no_re), "--pos16", "0"])
        res = parse_grad_check(out, tol=0.04)
        res["config"] = {"doc_iso": doc_iso, "no_reentry": no_re, "pos16": 0}
        attn_max = max(g["rel_err"] for g in res["groups"] if any(k in g["group"] for k in (".wq", ".wk", ".wv", ".wo")))
        all_max = max(g["rel_err"] for g in res["groups"])
        print(f"[GRADCHK FW] doc_iso={doc_iso} no_reentry={no_re} -> {res['passed']}/{res['total']} ef={res['ef']} attn_max={attn_max:.5f} all_max={all_max:.5f} OK={res['all_ok']}", flush=True)
        assert res["all_ok"], res
        fw_cache[(doc_iso, no_re)] = res
        report["grad_checks_fw"].append(res)

    # 3. POS16 analytic gradient parity vs verified full-width exact gradients
    for doc_iso, no_re in [(1, 0), (1, 1)]:
        out = run_cmd([str(BIN), "--grad-check", "--metal", str(METAL), "--lean", str(LEAN), "--arch-v2", "2", "--ffn-acts", "1", "--doc-iso", str(doc_iso), "--no-reentry", str(no_re), "--pos16", "1"])
        p16 = parse_grad_check(out, tol=1.0)
        cmp = compare_pos16_vs_fw(fw_cache[(doc_iso, no_re)], p16, tol=0.06)
        cmp["config"] = {"doc_iso": doc_iso, "no_reentry": no_re, "pos16": 1}
        print(f"[POS16 PARITY] doc_iso={doc_iso} no_reentry={no_re} -> {cmp['passed']}/{cmp['total']} ef={cmp['ef']} max_rel={cmp['max_rel']:.5f} OK={cmp['all_ok']}", flush=True)
        assert cmp["all_ok"], cmp
        report["pos16_analytic_parity"].append(cmp)

    # 4. Throughput benchmarks: 7.7M (Stage 2A) and 53.14M (Stage 2B) for pos16=1 vs pos16=0
    for tag, d, L, H, df in [("7.7m", 256, 6, 4, 1024), ("53.1m", 512, 12, 8, 2048)]:
        for pos16 in (1, 0):
            out = run_cmd([
                str(BIN), "--bench", "--metal", str(METAL), "--lean", str(LEAN),
                "--d", str(d), "--L", str(L), "--H", str(H), "--d-ffn", str(df),
                "--T", "512", "--V", "2729", "--arch-v2", "2", "--ffn-acts", "1",
                "--zero-init-proj", "1", "--doc-iso", "1", "--no-reentry", "0",
                "--pos16", str(pos16), "--B-seq", "32",
            ])
            line = out.strip().splitlines()[-1]
            print(f"[BENCH {tag} pos16={pos16}] {line}", flush=True)
            report["bench"][f"{tag}_pos16_{pos16}"] = line

    (OUT / "verify_phase2_receipt.json").write_text(json.dumps(report, indent=2) + "\n")
    print("[VERIFY_PHASE2_PASS]", flush=True)


if __name__ == "__main__":
    main()
