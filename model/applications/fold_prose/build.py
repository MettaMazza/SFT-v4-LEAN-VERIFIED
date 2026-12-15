#!/usr/bin/env python3
"""
Isolated Lean 4.35.0 builder, full-environment zero-axiom auditor, and native
ARM64 executable builder for SFT/Applications/FoldProse.

Hard guarantees:
- Reuses precompiled SFT .oleans read-only via LEAN_PATH; NEVER writes to .lake/,
  COVERAGE.json, SFT.lean, Audit.lean, or ZENODO_PAPER_DRAFT.txt.
- Checks macOS memory_pressure -Q >= 25% free before invoking lean (-j1 -M32768).
- Audits EVERY constant owned by each FoldProse module via Lean's `collectAxioms`
  (matching release-validation/2781/NormalCheckBatch.lean — zero hidden auxiliary
  axiom dependencies allowed).
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

APP_ROOT = Path(__file__).resolve().parent
WORKSPACE = APP_ROOT if (APP_ROOT / "SFT").is_dir() else APP_ROOT.parents[1]
BUILD_ROOT = APP_ROOT / ".build"
BUILD_LIB = BUILD_ROOT / "lib"
BUILD_NATIVE = BUILD_ROOT / "native"
RECEIPTS_DIR = BUILD_ROOT / "receipts"

TOOLCHAIN_BIN = Path.home() / ".elan/toolchains/leanprover--lean4---v4.35.0/bin"
LEAN_BIN = TOOLCHAIN_BIN / "lean" if (TOOLCHAIN_BIN / "lean").exists() else Path(shutil.which("lean") or "lean")
LEANC_BIN = TOOLCHAIN_BIN / "leanc" if (TOOLCHAIN_BIN / "leanc").exists() else Path(shutil.which("leanc") or "leanc")

READONLY_OLEAN_DIRS = [] if WORKSPACE == APP_ROOT else [
    d for d in [
        WORKSPACE / ".lake" / "build" / "lib" / "lean",
        Path.home() / "Library" / "Caches" / "sft-final-validation-2781" / "lib",
    ] if d.is_dir()
]

IMPORT_RE = re.compile(r"^\s*import\s+([A-Za-z0-9_.]+)", re.M)
FOLDPROSE_PREFIX = "SFT.Applications.FoldProse"


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def check_memory_floor(min_free_pct: int = 25) -> int:
    if shutil.which("memory_pressure") is None:
        return 100
    res = subprocess.run(["memory_pressure", "-Q"], capture_output=True, text=True)
    m = re.search(r"free percentage:\s*(\d+)%", res.stdout)
    if not m:
        return 100
    pct = int(m.group(1))
    if pct < min_free_pct:
        raise RuntimeError(f"System free memory {pct}% < {min_free_pct}% floor; aborting Lean launch.")
    return pct


def module_to_relpath(mod: str) -> Path:
    return Path(*mod.split("."))


def resolve_source(mod: str) -> Path | None:
    if mod.startswith("SFT"):
        p = WORKSPACE / module_to_relpath(mod).with_suffix(".lean")
        return p if p.exists() else None
    return None


def find_readonly_olean(mod: str) -> Path | None:
    if mod.startswith(FOLDPROSE_PREFIX):
        return None
    rel = module_to_relpath(mod).with_suffix(".olean")
    for d in READONLY_OLEAN_DIRS:
        p = d / rel
        if p.exists():
            return p
    return None


def lean_env() -> dict[str, str]:
    env = dict(os.environ)
    env["LEAN_PATH"] = str(BUILD_LIB)
    return env


def parse_imports(src: Path) -> list[str]:
    text = src.read_text(encoding="utf-8")
    return [m.group(1) for m in IMPORT_RE.finditer(text) if m.group(1).startswith("SFT.")]


def collect_deps(root_mods: list[str], require_all_local: bool = False) -> list[str]:
    visited: set[str] = set()
    order: list[str] = []

    def dfs(mod: str) -> None:
        if mod in visited:
            return
        visited.add(mod)
        src = resolve_source(mod)
        if src is None:
            raise FileNotFoundError(f"Cannot resolve Lean source for module {mod}")
        for imp in parse_imports(src):
            dfs(imp)
        order.append(mod)

    for m in root_mods:
        dfs(m)
    return order


def ensure_local_olean(mod: str, force: bool = False) -> dict:
    """Link precompiled SFT .olean into BUILD_LIB when available, else compile locally."""
    olean = BUILD_LIB / module_to_relpath(mod).with_suffix(".olean")
    olean.parent.mkdir(parents=True, exist_ok=True)
    if not mod.startswith(FOLDPROSE_PREFIX):
        ro = find_readonly_olean(mod)
        if ro is not None:
            if olean.is_symlink() and os.readlink(olean) == str(ro):
                return {"module": mod, "status": "linked", "olean": str(olean)}
            if olean.exists() or olean.is_symlink():
                olean.unlink()
            olean.symlink_to(ro)
            return {"module": mod, "status": "linked", "olean": str(olean)}
    return compile_module(mod, force=force)


def needs_rebuild(src: Path, olean: Path, deps: list[str]) -> bool:
    if not olean.exists():
        return True
    omtime = olean.stat().st_mtime
    if src.stat().st_mtime > omtime:
        return True
    for d in deps:
        ro = find_readonly_olean(d)
        dp = ro if ro is not None else (BUILD_LIB / module_to_relpath(d).with_suffix(".olean"))
        if dp.exists() and dp.stat().st_mtime > omtime:
            return True
    return False


def compile_module(mod: str, force: bool = False) -> dict:
    src = resolve_source(mod)
    assert src is not None
    olean = BUILD_LIB / module_to_relpath(mod).with_suffix(".olean")
    olean.parent.mkdir(parents=True, exist_ok=True)
    deps = parse_imports(src)
    if not force and not needs_rebuild(src, olean, deps):
        return {"module": mod, "status": "cached", "olean": str(olean)}

    check_memory_floor(25)
    t0 = time.time()
    cmd = [
        str(LEAN_BIN),
        "-R", str(WORKSPACE),
        "-j1",
        "-M32768",
        "-o", str(olean),
        str(src),
    ]
    res = subprocess.run(cmd, env=lean_env(), capture_output=True, text=True)
    dt = time.time() - t0
    if res.returncode != 0:
        print(f"[FAIL] {mod} ({dt:.2f}s)\nSTDOUT:\n{res.stdout}\nSTDERR:\n{res.stderr}", file=sys.stderr)
        raise RuntimeError(f"Lean compilation failed for {mod}")
    if res.stdout.strip() or res.stderr.strip():
        print(f"[INFO] {mod}:\n{res.stdout}{res.stderr}".strip())
    print(f"[OK] compiled {mod} ({dt:.2f}s)", flush=True)
    return {
        "module": mod,
        "status": "compiled",
        "seconds": round(dt, 3),
        "source_sha256": sha256_file(src),
        "olean": str(olean),
    }


def audit_zero_axioms_full_env(mods: list[str]) -> dict:
    """Audit EVERY constant owned by each module using Lean's collectAxioms (NormalCheckBatch style)."""
    RECEIPTS_DIR.mkdir(parents=True, exist_ok=True)
    out_dir = RECEIPTS_DIR / "env_audit"
    out_dir.mkdir(parents=True, exist_ok=True)
    audit_file = RECEIPTS_DIR / "RunFullEnvAudit.lean"

    imports = "\n".join(f"import {m}" for m in mods)
    mod_array = ", ".join(f"`{m}" for m in mods)
    audit_src = f"""import Lean
{imports}

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env := (← getEnv).setExporting false
  let modules : Array Name := #[{mod_array}]
  let dir : System.FilePath := "{out_dir}"
  let mut owned : Std.HashMap Nat (Array Name) := {{}}
  for modName in modules do
    let some index := env.header.moduleNames.idxOf? modName | throwError "missing import {{modName}}"
    owned := owned.insert index #[]
  for (name, _) in env.constants.toList do
    if let some index := env.getModuleIdxFor? name then
      owned := owned.modify index.toNat (·.push name)
  let mut failed := #[]
  let mut totalDecls := 0
  for modName in modules do
    let index := env.header.moduleNames.idxOf modName
    let some names := owned.get? index | throwError "missing module index for {{modName}}"
    totalDecls := totalDecls + names.size
    let mut violations := #[]
    for name in names do
      let ax ← collectAxioms name
      unless ax.isEmpty do
        violations := violations.push (Json.mkObj [("name", toJson name.toString),
          ("axioms", toJson (ax.map Name.toString))])
    let result := Json.mkObj [("module", toJson modName.toString),
      ("declarations", toJson names.size), ("violations", Json.arr violations)]
    IO.FS.writeFile (dir / (modName.toString ++ ".json")) result.compress
    IO.println s!"[AUDIT] {{modName}}: {{names.size}} decls, {{violations.size}} violations"
    unless violations.isEmpty do failed := failed.push modName
  IO.println s!"[AUDIT TOTAL] {{modules.size}} modules, {{totalDecls}} declarations, {{failed.size}} failed modules"
  unless failed.isEmpty do throwError "declarations with axiom dependencies in {{failed}}"
"""
    audit_file.write_text(audit_src, encoding="utf-8")
    check_memory_floor(25)
    t0 = time.time()
    cmd = [str(LEAN_BIN), "-j1", "-M32768", str(audit_file)]
    res = subprocess.run(cmd, env=lean_env(), capture_output=True, text=True)
    dt = time.time() - t0
    print(res.stdout, end="")
    if res.returncode != 0:
        print(f"[AXIOM AUDIT FAIL] ({dt:.2f}s)\nSTDERR:\n{res.stderr}", file=sys.stderr)
        # Print details of violations
        for m in mods:
            jp = out_dir / f"{m}.json"
            if jp.exists():
                data = json.loads(jp.read_text(encoding="utf-8"))
                if data["violations"]:
                    print(f"  VIOLATIONS in {m}:", json.dumps(data["violations"][:10], indent=2), file=sys.stderr)
        raise RuntimeError("Full-environment zero-axiom audit failed!")
    summary = {"modules": [], "total_declarations": 0, "total_violations": 0, "seconds": round(dt, 3)}
    for m in mods:
        data = json.loads((out_dir / f"{m}.json").read_text(encoding="utf-8"))
        summary["modules"].append(data)
        summary["total_declarations"] += data["declarations"]
        summary["total_violations"] += len(data["violations"])
    (RECEIPTS_DIR / "audit_summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    print(
        f"[AXIOM AUDIT PASS] {len(mods)} modules, {summary['total_declarations']} declarations, "
        f"0 axiom violations ({dt:.2f}s)",
        flush=True,
    )
    return summary


def build_native_binary(main_mod: str, out_bin: Path, jobs: int = 8) -> None:
    BUILD_NATIVE.mkdir(parents=True, exist_ok=True)
    native_lib = BUILD_NATIVE / "lib"
    native_lib.mkdir(parents=True, exist_ok=True)
    order = collect_deps([main_mod], require_all_local=True)
    deps_map: dict[str, set[str]] = {}
    for mod in order:
        src = resolve_source(mod)
        assert src is not None
        deps_map[mod] = set(parse_imports(src)) & set(order)

    env = dict(os.environ)
    env["LEAN_PATH"] = str(native_lib)

    def needs_rebuild(mod: str) -> bool:
        src = resolve_source(mod)
        assert src is not None
        olean = native_lib / module_to_relpath(mod).with_suffix(".olean")
        o_path = BUILD_NATIVE / f"{mod.replace('.', '_')}.o"
        if (not o_path.exists()) or (not olean.exists()):
            return True
        if src.stat().st_mtime > o_path.stat().st_mtime:
            return True
        for dep in deps_map[mod]:
            dep_olean = native_lib / module_to_relpath(dep).with_suffix(".olean")
            if dep_olean.exists() and dep_olean.stat().st_mtime > o_path.stat().st_mtime:
                return True
        return False

    def compile_one(mod: str) -> tuple[str, float]:
        src = resolve_source(mod)
        assert src is not None
        olean = native_lib / module_to_relpath(mod).with_suffix(".olean")
        olean.parent.mkdir(parents=True, exist_ok=True)
        flat = mod.replace(".", "_")
        c_path = BUILD_NATIVE / f"{flat}.c"
        o_path = BUILD_NATIVE / f"{flat}.o"
        t0 = time.time()
        r1 = subprocess.run(
            [str(LEAN_BIN), "-R", str(WORKSPACE), "-j1", "-M32768", "-c", str(c_path), "-o", str(olean), str(src)],
            env=env,
            capture_output=True,
            text=True,
        )
        if r1.returncode != 0:
            raise RuntimeError(f"lean -c failed for {mod}:\n{r1.stdout}\n{r1.stderr}")
        r2 = subprocess.run(
            [str(LEANC_BIN), "-O3", "-c", str(c_path), "-o", str(o_path)],
            capture_output=True,
            text=True,
        )
        if r2.returncode != 0:
            raise RuntimeError(f"leanc -c failed for {mod}:\n{r2.stdout}\n{r2.stderr}")
        return mod, time.time() - t0

    remaining = set(order)
    done: set[str] = set()
    t_start = time.time()
    built_count = 0
    print(f"[NATIVE] building {len(order)} modules in topological waves (workers={jobs})...", flush=True)
    while remaining:
        wave = [m for m in order if m in remaining and deps_map[m].issubset(done)]
        assert wave, f"Dependency cycle in {remaining}"
        to_run = [m for m in wave if needs_rebuild(m)]
        if to_run:
            check_memory_floor(25)
            with ThreadPoolExecutor(max_workers=jobs) as pool:
                futs = [pool.submit(compile_one, m) for m in to_run]
                for fut in as_completed(futs):
                    mod, dt = fut.result()
                    built_count += 1
                    if mod.startswith(FOLDPROSE_PREFIX):
                        print(f"  [NATIVE OK] {mod} ({dt:.2f}s)", flush=True)
        done.update(wave)
        remaining.difference_update(wave)
    print(f"[NATIVE] compiled {built_count}/{len(order)} modules in {time.time() - t_start:.2f}s", flush=True)

    objects = [str(BUILD_NATIVE / f"{m.replace('.', '_')}.o") for m in order]
    t0 = time.time()
    out_bin.parent.mkdir(parents=True, exist_ok=True)
    r3 = subprocess.run([str(LEANC_BIN), "-O3", "-o", str(out_bin)] + objects, capture_output=True, text=True)
    if r3.returncode != 0:
        print(r3.stdout, r3.stderr, file=sys.stderr)
        raise RuntimeError(f"leanc link failed for {out_bin}")
    print(f"[NATIVE BUILT] {out_bin} ({time.time() - t0:.2f}s, {len(objects)} objects)", flush=True)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("modules", nargs="*", help="FoldProse Lean modules to compile & audit")
    ap.add_argument("--force", action="store_true")
    ap.add_argument("--no-audit", action="store_true")
    ap.add_argument("--native", metavar="MAIN_MOD", help="Build native ARM64 binary from MAIN_MOD")
    ap.add_argument("--out", default=str(BUILD_ROOT / "fold_prose_lean"))
    args = ap.parse_args()

    BUILD_LIB.mkdir(parents=True, exist_ok=True)
    RECEIPTS_DIR.mkdir(parents=True, exist_ok=True)

    if args.modules:
        order = collect_deps(args.modules, require_all_local=False)
        print(f"Preparing {len(order)} module(s) in dependency order...", flush=True)
        for mod in order:
            ensure_local_olean(mod, force=(args.force and mod.startswith(FOLDPROSE_PREFIX)))
        if not args.no_audit:
            audit_mods = [m for m in args.modules if m.startswith(FOLDPROSE_PREFIX)]
            if audit_mods:
                audit_zero_axioms_full_env(audit_mods)

    if args.native:
        build_native_binary(args.native, Path(args.out))


if __name__ == "__main__":
    main()
