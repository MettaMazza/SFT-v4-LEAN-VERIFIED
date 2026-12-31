#!/usr/bin/env python3
"""
Isolated Lean 4.35.0 build, zero-axiom declaration auditor, and native ARM64
executable builder for Unison v2.

Hard isolation guarantees:
- NEVER writes into SFT/, .lake/, COVERAGE.json, or any directory outside unison_v2/.
- Reuses precompiled SFT .oleans read-only via LEAN_PATH; compiles any missing
  transitive SFT dependency purely into unison_v2/lean/.build/lib/.
- Runs `lean -j1 -M32768` per AGENTS.md resource limits.
- Audits EVERY non-private declaration in every UnisonV2 module via `#print axioms`
  requiring strictly `'...' does not depend on any axioms` (0 exceptions).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import subprocess
import sys
import time
from collections import Counter
from pathlib import Path

WORKSPACE = Path(".")
UNISON_LEAN_ROOT = WORKSPACE / "unison_v2" / "lean"
BUILD_ROOT = UNISON_LEAN_ROOT / ".build"
BUILD_LIB = BUILD_ROOT / "lib"
BUILD_NATIVE = BUILD_ROOT / "native"
RECEIPTS_DIR = BUILD_ROOT / "receipts"

TOOLCHAIN_BIN = Path.home() / ".elan/toolchains/leanprover--lean4---v4.35.0/bin"
LEAN_BIN = TOOLCHAIN_BIN / "lean"
LEANC_BIN = TOOLCHAIN_BIN / "leanc"

READONLY_OLEAN_DIRS = [
    WORKSPACE / ".lake" / "build" / "lib" / "lean",
    Path.home() / "Library" / "Caches" / "sft-final-validation-2781" / "lib",
]

IMPORT_RE = re.compile(r"^\s*import\s+([A-Za-z0-9_.]+)", re.M)
NS_RE = re.compile(r"^\s*namespace\s+([A-Za-z0-9_.]+)")
END_NS_RE = re.compile(r"^\s*end\s+([A-Za-z0-9_.]+)")
DECL_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:noncomputable\s+|partial\s+|unsafe\s+|protected\s+)?"
    r"(def|theorem|lemma|structure|inductive|abbrev|opaque)\s+([A-Za-z_][A-Za-z0-9_.']*)"
)


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def module_to_relpath(mod: str) -> Path:
    return Path(*mod.split("."))


def resolve_source(mod: str) -> Path | None:
    rel = module_to_relpath(mod).with_suffix(".lean")
    if mod.startswith("UnisonV2"):
        p = UNISON_LEAN_ROOT / rel
        return p if p.exists() else None
    if mod.startswith("SFT"):
        p = WORKSPACE / rel
        return p if p.exists() else None
    return None


def find_readonly_olean(mod: str) -> Path | None:
    if mod.startswith("UnisonV2"):
        return None
    rel = module_to_relpath(mod).with_suffix(".olean")
    for d in READONLY_OLEAN_DIRS:
        p = d / rel
        if p.exists():
            return p
    return None


def lean_env() -> dict[str, str]:
    paths = [str(BUILD_LIB)] + [str(d) for d in READONLY_OLEAN_DIRS if d.exists()]
    env = dict(os.environ)
    env["LEAN_PATH"] = os.pathsep.join(paths)
    return env


def parse_imports(src: Path) -> list[str]:
    text = src.read_text(encoding="utf-8")
    out = []
    for m in IMPORT_RE.finditer(text):
        mod = m.group(1)
        if mod.startswith(("SFT.", "UnisonV2.")) or mod in ("SFT", "UnisonV2"):
            out.append(mod)
    return out


def collect_deps(root_mods: list[str], require_all_local: bool = False) -> list[str]:
    """Topological order of modules that must be compiled into BUILD_LIB."""
    visited: set[str] = set()
    order: list[str] = []

    def dfs(mod: str) -> None:
        if mod in visited:
            return
        visited.add(mod)
        if not require_all_local and find_readonly_olean(mod) is not None:
            return
        src = resolve_source(mod)
        if src is None:
            raise FileNotFoundError(f"Cannot resolve Lean source for module {mod}")
        for imp in parse_imports(src):
            dfs(imp)
        order.append(mod)

    for m in root_mods:
        dfs(m)
    return order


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

    root_dir = UNISON_LEAN_ROOT if mod.startswith("UnisonV2") else WORKSPACE
    t0 = time.time()
    cmd = [
        str(LEAN_BIN),
        "-R", str(root_dir),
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
        print(f"[WARN/INFO] {mod}:\n{res.stdout}{res.stderr}".strip())
    print(f"[OK] compiled {mod} ({dt:.2f}s)", flush=True)
    return {
        "module": mod,
        "status": "compiled",
        "seconds": round(dt, 3),
        "source_sha256": sha256_file(src),
        "olean": str(olean),
    }


def extract_public_declarations(src: Path) -> list[str]:
    """Extract fully-qualified non-private declaration names from a Lean file."""
    ns_stack: list[str] = []
    decls: list[str] = []
    in_block_comment = False

    for raw in src.read_text(encoding="utf-8").splitlines():
        line = raw
        if in_block_comment:
            if "-/" in line:
                in_block_comment = False
            continue
        stripped = line.strip()
        if stripped.startswith("/-"):
            if "-/" not in stripped[2:]:
                in_block_comment = True
            continue
        if stripped.startswith("--") or not stripped:
            continue

        m_ns = NS_RE.match(line)
        if m_ns:
            ns_stack.append(m_ns.group(1))
            continue
        m_end = END_NS_RE.match(line)
        if m_end:
            target = m_end.group(1)
            if ns_stack and ns_stack[-1] == target:
                ns_stack.pop()
            continue

        if stripped.startswith("private "):
            continue

        m_decl = DECL_RE.match(stripped)
        if m_decl:
            name = m_decl.group(2)
            if name.startswith("_root_."):
                fq = name[len("_root_."):]
            elif ns_stack:
                fq = ".".join(ns_stack + [name])
            else:
                fq = name
            decls.append(fq)
    return list(dict.fromkeys(decls))


def audit_zero_axioms(mod: str) -> dict:
    src = resolve_source(mod)
    assert src is not None
    decls = extract_public_declarations(src)
    if not decls:
        raise RuntimeError(f"No public declarations found to audit in {mod}")

    RECEIPTS_DIR.mkdir(parents=True, exist_ok=True)
    audit_src = RECEIPTS_DIR / f"audit_{mod.replace('.', '_')}.lean"
    lines = [f"import {mod}"] + [f"#print axioms {d}" for d in decls]
    audit_src.write_text("\n".join(lines) + "\n", encoding="utf-8")

    t0 = time.time()
    cmd = [str(LEAN_BIN), "-j1", "-M32768", str(audit_src)]
    res = subprocess.run(cmd, env=lean_env(), capture_output=True, text=True)
    dt = time.time() - t0

    wanted = Counter(decls)
    found = Counter(re.findall(r"^'(.+)' does not depend on any axioms$", res.stdout, re.M))
    matched = (res.returncode == 0) and (found == wanted)

    receipt = {
        "module": mod,
        "source_sha256": sha256_file(src),
        "declarations_audited": len(decls),
        "zero_axiom_confirmed": sum(found.values()),
        "matched": matched,
        "missing": dict(wanted - found),
        "unexpected": dict(found - wanted),
        "seconds": round(dt, 3),
    }
    receipt_path = RECEIPTS_DIR / f"audit_{mod.replace('.', '_')}.json"
    receipt_path.write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8")

    if not matched:
        print(f"[AXIOM AUDIT FAIL] {mod} ({dt:.2f}s)", file=sys.stderr)
        print("MISSING / TAINTED:", receipt["missing"], file=sys.stderr)
        print("STDOUT:\n" + res.stdout, file=sys.stderr)
        print("STDERR:\n" + res.stderr, file=sys.stderr)
        raise RuntimeError(f"Zero-axiom audit failed for {mod}")

    print(f"[AXIOM AUDIT PASS] {mod}: {len(decls)}/{len(decls)} declarations strictly 0 axioms ({dt:.2f}s)", flush=True)
    return receipt


def build_native_binary(main_mod: str, out_bin: Path) -> None:
    """Compile main_mod and ALL its transitive SFT/UnisonV2 imports to native ARM64."""
    BUILD_NATIVE.mkdir(parents=True, exist_ok=True)
    native_lib = BUILD_NATIVE / "lib"
    native_lib.mkdir(parents=True, exist_ok=True)
    order = collect_deps([main_mod], require_all_local=True)
    print(f"[NATIVE] compiling {len(order)} transitive modules for {main_mod}...", flush=True)

    env = dict(os.environ)
    env["LEAN_PATH"] = str(native_lib)
    objects: list[str] = []

    for mod in order:
        src = resolve_source(mod)
        assert src is not None
        root_dir = UNISON_LEAN_ROOT if mod.startswith("UnisonV2") else WORKSPACE
        olean = native_lib / module_to_relpath(mod).with_suffix(".olean")
        olean.parent.mkdir(parents=True, exist_ok=True)
        flat = mod.replace(".", "_")
        c_path = BUILD_NATIVE / f"{flat}.c"
        o_path = BUILD_NATIVE / f"{flat}.o"

        rebuild = (not o_path.exists()) or (not olean.exists()) or (src.stat().st_mtime > o_path.stat().st_mtime)
        if rebuild:
            t0 = time.time()
            r1 = subprocess.run(
                [str(LEAN_BIN), "-R", str(root_dir), "-j1", "-M32768", "-c", str(c_path), "-o", str(olean), str(src)],
                env=env,
                capture_output=True,
                text=True,
            )
            if r1.returncode != 0:
                print(r1.stdout, r1.stderr, file=sys.stderr)
                raise RuntimeError(f"lean -c failed for {mod}")
            r2 = subprocess.run(
                [str(LEANC_BIN), "-O3", "-c", str(c_path), "-o", str(o_path)],
                capture_output=True,
                text=True,
            )
            if r2.returncode != 0:
                print(r2.stdout, r2.stderr, file=sys.stderr)
                raise RuntimeError(f"leanc -c failed for {mod}")
            print(f"  [NATIVE OK] {mod} ({time.time() - t0:.2f}s)", flush=True)
        objects.append(str(o_path))

    t0 = time.time()
    r3 = subprocess.run([str(LEANC_BIN), "-O3", "-o", str(out_bin)] + objects, capture_output=True, text=True)
    if r3.returncode != 0:
        print(r3.stdout, r3.stderr, file=sys.stderr)
        raise RuntimeError(f"leanc link failed for {out_bin}")
    print(f"[NATIVE BUILT] {out_bin} ({time.time() - t0:.2f}s, {len(objects)} objects)", flush=True)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("modules", nargs="*", help="UnisonV2 modules to compile & audit")
    ap.add_argument("--force", action="store_true")
    ap.add_argument("--no-audit", action="store_true")
    ap.add_argument("--native", metavar="MAIN_MOD", help="Build native ARM64 binary from MAIN_MOD")
    ap.add_argument("--out", default=str(BUILD_ROOT / "unison_v2_lean"))
    args = ap.parse_args()

    BUILD_LIB.mkdir(parents=True, exist_ok=True)
    RECEIPTS_DIR.mkdir(parents=True, exist_ok=True)

    if args.modules:
        order = collect_deps(args.modules, require_all_local=False)
        print(f"Compiling {len(order)} module(s) in dependency order...", flush=True)
        for mod in order:
            compile_module(mod, force=(args.force and mod.startswith("UnisonV2")))
        if not args.no_audit:
            for mod in args.modules:
                if mod.startswith("UnisonV2"):
                    audit_zero_axioms(mod)

    if args.native:
        build_native_binary(args.native, Path(args.out))


if __name__ == "__main__":
    main()
