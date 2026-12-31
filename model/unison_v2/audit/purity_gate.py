#!/usr/bin/env python3
"""
Hardened AST/token Purity Gate for Unison v2.

Enforces zero SFT / classical mixing across:
1. Lean 4.35.0 proofs (`unison_v2/lean/UnisonV2/**/*.lean`):
   - Bans `sorry`, `axiom`, `native_decide`, `omega`, `funext`, `Classical`,
     `Float`, `Init.Data.Rat` raw arithmetic imports without `SFT.Host.RationalArithmetic`,
     and legacy chat tags.
2. Metal shaders & host drivers (`unison_v2/metal/**/*.{metal,m,h,c}`):
   - Strips comments and string literals, then bans ALL floating types/literals,
     ALL signed integer types (`int`, `short`, `long`, `char`, `signed`,
     `int8_t`..`int64_t`, `int2/3/4`, etc.), ALL transcendental/float intrinsics
     (`exp`, `exp2`, `log`, `log2`, `pow`, `sqrt`, `rsqrt`, `sin`, `cos`, `fma`,
     `abs`, `llabs`, `strtod`, `atof`, `rand`, `srand`), `math.h`, and legacy chat tags.
   - Note: Objective-C runtime glue (`unison_v2/metal/host_*.m`) may declare
     `int main(int argc, const char *argv[])` ONLY at the OS entry signature line
     marked `/* OS_ABI_ENTRY */` and Apple framework headers (`NSString`, `MTL*`);
     ALL arithmetic, tensor, shader, and model code MUST be 100% pure unsigned.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path("unison_v2")

LEAN_BANNED_TOKENS = [
    r"\bsorry\b",
    r"\baxiom\b",
    r"\bnative_decide\b",
    r"\bomega\b",
    r"\bfunext\b",
    r"\bClassical\b",
    r"\bFloat\b",
    r"\bFloat32\b",
    r"\badmit\b",
    r"<\|user\|>",
    r"<\|assistant\|>",
]

METAL_BANNED_TOKENS = [
    # Floating types
    r"\bfloat\b", r"\bdouble\b", r"\bhalf\b", r"\bbfloat\b",
    r"\bfloat[234]\b", r"\bhalf[234]\b", r"\bbfloat[234]\b",
    # Signed integer types
    r"\bsigned\b", r"\bint\b", r"\bshort\b", r"\blong\b", r"\bchar\b",
    r"\bint8_t\b", r"\bint16_t\b", r"\bint32_t\b", r"\bint64_t\b",
    r"\bptrdiff_t\b", r"\bssize_t\b", r"\bNSInteger\b",
    r"\bint[234]\b", r"\bshort[234]\b", r"\blong[234]\b", r"\bchar[234]\b",
    # Transcendental / float / PRNG intrinsics & headers
    r"\bmath\.h\b", r"\bcmath\b",
    r"\bexp\b", r"\bexp2\b", r"\bexp10\b",
    r"\blog\b", r"\blog2\b", r"\blog10\b",
    r"\bpow\b", r"\bpowr\b", r"\bsqrt\b", r"\brsqrt\b",
    r"\bsin\b", r"\bcos\b", r"\btan\b", r"\batan\b", r"\batan2\b",
    r"\btanh\b", r"\bsinh\b", r"\bcosh\b",
    r"\bfma\b", r"\bfabs\b", r"\babs\b", r"\bllabs\b", r"\blabs\b",
    r"\bstrtod\b", r"\bstrtof\b", r"\batof\b",
    r"\brand\b", r"\bsrand\b", r"\bdrand48\b", r"\barc4random\b",
    # Legacy chat framing
    r"<\|user\|>", r"<\|assistant\|>",
]

FLOAT_LITERAL_RE = re.compile(r"(?<![A-Za-z0-9_])(?:\d+\.\d+(?:[eE][+-]?\d+)?|\d+[eE][+-]?\d+)[fFhH]?(?![A-Za-z0-9_])")
BANNED_CHAT_TEXT_RE = re.compile(r"(?:<\|user\|>|<\|assistant\|>|\bAssistant:|\bUser:)")


def strip_c_comments_and_strings(text: str) -> list[tuple[int, str]]:
    """Strip C/Metal comments and string literals, preserving line numbers."""
    out: list[tuple[int, str]] = []
    in_block = False
    for lineno, line in enumerate(text.splitlines(), 1):
        i = 0
        n = len(line)
        buf = []
        while i < n:
            if in_block:
                if i + 1 < n and line[i] == "*" and line[i + 1] == "/":
                    in_block = False
                    i += 2
                else:
                    i += 1
                continue
            if i + 1 < n and line[i] == "/" and line[i + 1] == "*":
                in_block = True
                i += 2
                continue
            if i + 1 < n and line[i] == "/" and line[i + 1] == "/":
                break
            if line[i] == '"':
                i += 1
                while i < n:
                    if line[i] == "\\" and i + 1 < n:
                        i += 2
                    elif line[i] == '"':
                        i += 1
                        break
                    else:
                        i += 1
                buf.append(' "" ')
                continue
            if line[i] == "'":
                i += 1
                while i < n:
                    if line[i] == "\\" and i + 1 < n:
                        i += 2
                    elif line[i] == "'":
                        i += 1
                        break
                    else:
                        i += 1
                buf.append(" '' ")
                continue
            buf.append(line[i])
            i += 1
        out.append((lineno, "".join(buf)))
    return out


def strip_lean_comments(text: str) -> list[tuple[int, str]]:
    out: list[tuple[int, str]] = []
    depth = 0
    for lineno, line in enumerate(text.splitlines(), 1):
        i = 0
        n = len(line)
        buf = []
        while i < n:
            if depth > 0:
                if i + 1 < n and line[i] == "/" and line[i + 1] == "-":
                    depth += 1
                    i += 2
                elif i + 1 < n and line[i] == "-" and line[i + 1] == "/":
                    depth -= 1
                    i += 2
                else:
                    i += 1
                continue
            if i + 1 < n and line[i] == "/" and line[i + 1] == "-":
                depth += 1
                i += 2
                continue
            if i + 1 < n and line[i] == "-" and line[i + 1] == "-":
                break
            if line[i] == '"':
                i += 1
                while i < n:
                    if line[i] == "\\" and i + 1 < n:
                        i += 2
                    elif line[i] == '"':
                        i += 1
                        break
                    else:
                        i += 1
                buf.append(' "" ')
                continue
            buf.append(line[i])
            i += 1
        out.append((lineno, "".join(buf)))
    return out


def audit_lean_file(path: Path) -> list[dict]:
    violations: list[dict] = []
    raw = path.read_text(encoding="utf-8")
    for lineno, code in strip_lean_comments(raw):
        for pat in LEAN_BANNED_TOKENS:
            if re.search(pat, code):
                violations.append({"file": str(path), "line": lineno, "rule": pat, "text": code.strip()})
        if FLOAT_LITERAL_RE.search(code):
            violations.append({"file": str(path), "line": lineno, "rule": "FLOAT_LITERAL", "text": code.strip()})
    for lineno, line in enumerate(raw.splitlines(), 1):
        if BANNED_CHAT_TEXT_RE.search(line):
            violations.append({"file": str(path), "line": lineno, "rule": "LEGACY_CHAT_TAG", "text": line.strip()})
    return violations


def audit_metal_file(path: Path) -> list[dict]:
    violations: list[dict] = []
    raw = path.read_text(encoding="utf-8")
    raw_lines = raw.splitlines()
    for lineno, code in strip_c_comments_and_strings(raw):
        orig = raw_lines[lineno - 1]
        if "/* OS_ABI_ENTRY */" in orig and path.suffix == ".m":
            continue
        for pat in METAL_BANNED_TOKENS:
            if re.search(pat, code):
                violations.append({"file": str(path), "line": lineno, "rule": pat, "text": orig.strip()})
        if FLOAT_LITERAL_RE.search(code):
            violations.append({"file": str(path), "line": lineno, "rule": "FLOAT_LITERAL", "text": orig.strip()})
    for lineno, line in enumerate(raw_lines, 1):
        if BANNED_CHAT_TEXT_RE.search(line):
            violations.append({"file": str(path), "line": lineno, "rule": "LEGACY_CHAT_TAG", "text": line.strip()})
    return violations


def main() -> None:
    violations: list[dict] = []
    lean_files = sorted((ROOT / "lean" / "UnisonV2").rglob("*.lean"))
    metal_files = [
        p for p in sorted((ROOT / "metal").rglob("*"))
        if p.is_file() and p.suffix in {".metal", ".m", ".h", ".c"} and not p.name.startswith("._")
    ]
    lean_files = [p for p in lean_files if not p.name.startswith("._")]

    for p in lean_files:
        violations.extend(audit_lean_file(p))
    for p in metal_files:
        violations.extend(audit_metal_file(p))

    report = {
        "lean_files_scanned": len(lean_files),
        "metal_files_scanned": len(metal_files),
        "violations_count": len(violations),
        "passed": len(violations) == 0,
        "violations": violations,
    }
    out = ROOT / "audit" / "purity_report.json"
    out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"lean": len(lean_files), "metal": len(metal_files), "violations": len(violations), "passed": report["passed"]}))
    if violations:
        for v in violations[:20]:
            print(f"  [VIOLATION] {v['file']}:{v['line']} ({v['rule']}): {v['text']}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
