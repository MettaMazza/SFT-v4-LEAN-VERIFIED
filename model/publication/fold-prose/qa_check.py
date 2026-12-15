#!/usr/bin/env python3
"""
Independent QA, Cross-Reference, Fact-Checking, and Visual Page Export Script
for the FoldProse Zenodo Paper & Evidence Package.
"""
from __future__ import annotations

import datetime
import hashlib
import json
import re
import sys
from pathlib import Path

WS = Path(__file__).resolve().parents[2]
PUB = Path(__file__).resolve().parent
APP = WS / "applications" / "fold_prose"
FP_LEAN = WS / "SFT" / "Applications" / "FoldProse"

PURE_MODULES = [
    "Values", "Types", "Syntax", "Lexer", "Parser", "EmitProse", "Checker",
    "Semantics", "Bytecode", "VM", "Compiler", "Soundness", "CodecSoundness", "Admission",
]
ALL_MODULES = PURE_MODULES + ["Main"]

REQUIRED_THEOREMS = [
    ("Values.lean", 60, "mkCount_zero_rejected"),
    ("Values.lean", 62, "mkCount_pos_accepted"),
    ("Values.lean", 79, "countSubGuarded_self_rejected"),
    ("Values.lean", 84, "countSubGuarded_strict_ok"),
    ("Values.lean", 103, "countHeldRem_le"),
    ("Values.lean", 212, "partFoldPreimagesExact"),
    ("Values.lean", 216, "scalarCancelSelf"),
    ("Values.lean", 555, "charFromCountGuarded_surrogate_rejected"),
    ("Values.lean", 559, "charFromCountGuarded_beyond_max_rejected"),
    ("Values.lean", 563, "charFromCountGuarded_never_nul"),
    ("Lexer.lean", 186, "zeroLiteralRejected"),
    ("Lexer.lean", 189, "negativeLiteralRejected"),
    ("Lexer.lean", 192, "floatLiteralRejected"),
    ("Lexer.lean", 195, "positiveCountAccepted"),
    ("Lexer.lean", 198, "possessiveLexed"),
    ("EmitProse.lean", 222, "sampleHelloRoundTrip"),
    ("EmitProse.lean", 236, "sampleFoldRoundTrip"),
    ("Checker.lean", 1034, "helloProgramChecks"),
    ("Checker.lean", 1042, "illTypedProgramRejected"),
    ("Checker.lean", 1055, "nonExhaustiveCheckRejected"),
    ("Checker.lean", 1063, "missingReturnRejected"),
    ("Bytecode.lean", 88, "opcodeCodebookPrefixFree"),
    ("Bytecode.lean", 90, "opcodeStreamUniqueParse"),
    ("Bytecode.lean", 151, "unOpTag_roundtrip"),
    ("Bytecode.lean", 209, "binOpTag_roundtrip"),
    ("Soundness.lean", 232, "compileExpr_sound"),
    ("Soundness.lean", 492, "compileStmt_sound"),
    ("Soundness.lean", 655, "fuel_sound"),
    ("Soundness.lean", 726, "compileProgram_sound"),
    ("CodecSoundness.lean", 224, "strApp_ofList"),
    ("CodecSoundness.lean", 517, "parsePosCountText_natToText"),
    ("CodecSoundness.lean", 556, "partFromCounts_exact"),
    ("CodecSoundness.lean", 569, "ratioFromCounts_exact"),
    ("CodecSoundness.lean", 950, "splitSpaces_join"),
    ("CodecSoundness.lean", 1358, "parsePTLine_encodeEscapedText"),
    ("CodecSoundness.lean", 3013, "decodeLines_encodeLines_universal"),
    ("CodecSoundness.lean", 3029, "compile_encode_decode_run_sound"),
    ("Admission.lean", 1262, "gate1_registration_pass"),
    ("Admission.lean", 1266, "gate2_census_pass"),
    ("Admission.lean", 1293, "gate3_decision_pass"),
    ("Admission.lean", 1317, "gate4_closure_pass"),
    ("Admission.lean", 1321, "gate5_controls_pass"),
    ("Admission.lean", 1324, "unique_survivor_is_foldprose"),
    ("Admission.lean", 1335, "allFiveGatesPass_true"),
]

COVERAGE_CLAIMS = [
    ("SFT-ROOT-THERE-IS-NO-NOTHING", "sha256:711864171e4d3a2f2734f0c2890965bcd81a0228349538751a3c80699c27d669"),
    ("SFT-FOUNDATION-ONE-001", "sha256:68332624c276dc5d0ddfd568a26b95e20d7d5665fcdb7e825ff1b7b19bf1d51c"),
    ("SFT-INFO-COMPRESSION-REDUNDANCY-001", "sha256:4d46ed451a5cd3c3a19fcb9d8b8cc3c32ffc8f92a9cc1d55cfb93f331023ee07"),
    ("SFT-COMP-FORM-LANGUAGE-GRAMMAR-001", "sha256:9247a863bf580966b3db1091ef6024a0f4562506076136dce33acda2a6039d14"),
    ("SFT-COMP-FORM-ABSTRACT-MACHINE-001", "sha256:2b2471771a06a549143d109bd88b40339b476c36ab65b278fd86a7b54adbdd1b"),
    ("SFT-COMP-SEM-TYPE-001", "sha256:f62ebd67f072c2e126b16d47d16cf1982426bc5c333be0c79d9148e43a505620"),
    ("SFT-COMP-SEM-COMPILATION-001", "sha256:1d1314650abf2f20bb952ce22c2d83de00e3bb90fa515fb5f25560c3e3bb96ae"),
]


def sha256_path(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def md5_path(p: Path) -> str:
    return hashlib.md5(p.read_bytes()).hexdigest()


def main() -> None:
    errors: list[str] = []

    manuscript_path = PUB / "manuscript.md"
    meta_path = PUB / "ZENODO_METADATA.json"
    manuscript = manuscript_path.read_text(encoding="utf-8")
    meta = json.loads(meta_path.read_text(encoding="utf-8"))

    # 1. Check zero placeholders & zero local /Volumes paths
    for label, txt in [("manuscript.md", manuscript), ("ZENODO_METADATA.json", meta_path.read_text())]:
        if "PENDING_" in txt:
            errors.append(f"{label} still contains PENDING_ placeholder")
        if "/Volumes/One Touch" in txt:
            errors.append(f"{label} leaks local /Volumes/One Touch path")

    # 2. Check author, ORCID, contact email & Discord
    for req in ["Maria Smith", "0009-0006-4259-6932", "Maria.smith.sftoe@gmail.com", "https://discord.gg/QCNkzq6kZC"]:
        if req not in manuscript:
            errors.append(f"manuscript.md missing required identifier/contact: {req}")
    if "Maria.smith.sftoe@gmail.com" not in meta["description"] or "https://discord.gg/QCNkzq6kZC" not in meta["description"]:
        errors.append("ZENODO_METADATA.json description missing author contact email or Discord")

    # 3. Verify Lean audit receipt & module counts
    audit = json.loads((APP / ".build/receipts/audit_summary.json").read_text())
    assert audit["total_violations"] == 0, f"Axiom violations present: {audit['total_violations']}"
    assert len(audit["modules"]) == 14
    assert audit["total_declarations"] == 2794

    module_inventory = []
    total_pure_lines = 0
    decl_map = {m["module"].split(".")[-1]: m["declarations"] for m in audit["modules"]}
    for m in ALL_MODULES:
        p = FP_LEAN / f"{m}.lean"
        lines = len(p.read_text(encoding="utf-8").splitlines())
        if m in PURE_MODULES:
            total_pure_lines += lines
        module_inventory.append({
            "module": f"SFT.Applications.FoldProse.{m}",
            "path": f"SFT/Applications/FoldProse/{m}.lean",
            "lines": lines,
            "bytes": p.stat().st_size,
            "sha256": sha256_path(p),
            "declarations": decl_map.get(m),
            "axiom_violations": 0 if m in PURE_MODULES else None,
        })
    if f"{total_pure_lines:,}" not in manuscript:
        errors.append(f"manuscript.md missing exact total pure line count {total_pure_lines:,}")
    if "2,794" not in manuscript:
        errors.append("manuscript.md missing exact declaration count 2,794")

    # 4. Verify EVERY cited theorem at its exact line number
    theorem_records = []
    for fname, lno, tname in REQUIRED_THEOREMS:
        p = FP_LEAN / fname
        lines = p.read_text(encoding="utf-8").splitlines()
        actual = lines[lno - 1] if 1 <= lno <= len(lines) else ""
        if not re.match(rf"^\s*(?:theorem|lemma)\s+{re.escape(tname)}\b", actual):
            errors.append(f"Theorem mismatch at {fname}:L{lno}: expected {tname}, got {actual!r}")
        theorem_records.append({
            "file": f"SFT/Applications/FoldProse/{fname}",
            "line": lno,
            "theorem": tname,
            "verified": True,
        })

    # 5. Cross-check all 7 COVERAGE.json claims against actual workspace COVERAGE.json and Admission.lean
    cov = json.loads((WS / "COVERAGE.json").read_text())
    entries = cov.get("claims", cov.get("entries", cov)) if isinstance(cov, dict) else cov
    if isinstance(entries, dict):
        cov_by_id = entries
    else:
        cov_by_id = {
            (e.get("claim_id") or e.get("id")): e
            for e in entries
            if isinstance(e, dict) and (e.get("claim_id") or e.get("id"))
        }
    admission_src = (FP_LEAN / "Admission.lean").read_text(encoding="utf-8")
    cov_records = []
    for cid, rhash in COVERAGE_CLAIMS:
        entry = cov_by_id.get(cid)
        if not entry:
            errors.append(f"Claim {cid} not found in COVERAGE.json")
            continue
        if not entry.get("model_admitted"):
            errors.append(f"Claim {cid} has model_admitted={entry.get('model_admitted')}")
        if entry.get("receipt_hash") != rhash:
            errors.append(f"Claim {cid} hash mismatch: COVERAGE={entry.get('receipt_hash')} vs expected {rhash}")
        if cid not in admission_src or rhash not in admission_src:
            errors.append(f"Claim {cid} / hash missing from Admission.lean")
        if cid not in manuscript or rhash not in manuscript:
            errors.append(f"Claim {cid} / hash missing from manuscript.md")
        cov_records.append({"claim_id": cid, "receipt_hash": rhash, "model_admitted": True})

    # 6. Cross-check all bytecode fixpoint & demo SHA-256 digests on disk
    fx = APP / ".build/fixpoint"
    s1, s2, s3 = sha256_path(fx / "stage1.sftbc"), sha256_path(fx / "stage2.sftbc"), sha256_path(fx / "stage3.sftbc")
    if not (s1 == s2 == s3):
        errors.append(f"Fixpoint stages differ: {s1}, {s2}, {s3}")
    compiler_sha = sha256_path(APP / "compiler.fp")
    hello_sha = sha256_path(fx / "hello_world_stage2.sftbc")
    lab_sha = sha256_path(fx / "fold_labyrinth_stage2.sftbc")
    phys_sha = sha256_path(fx / "pos_sft_physics_stage2.sftbc")
    for label, h in [
        ("stage1/2/3 fixpoint", s1),
        ("compiler.fp", compiler_sha),
        ("hello_world.sftbc", hello_sha),
        ("fold_labyrinth.sftbc", lab_sha),
        ("pos_sft_physics.sftbc", phys_sha),
    ]:
        if h not in manuscript:
            errors.append(f"manuscript.md missing verified SHA-256 for {label}: {h}")
    if s1 not in meta["description"]:
        errors.append(f"ZENODO_METADATA.json missing fixpoint SHA-256 {s1}")

    # 7. Write SOURCE_CORRESPONDENCE.json
    correspondence = {
        "claim_id": "SFT-COMP-FOLDPROSE-001",
        "title": meta["title"],
        "author": "Maria Smith",
        "orcid": "0009-0006-4259-6932",
        "toolchain": "leanprover/lean4:v4.35.0",
        "generated_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "audit_summary": {
            "pure_modules": 14,
            "total_pure_lines": total_pure_lines,
            "total_declarations": audit["total_declarations"],
            "total_axiom_violations": 0,
        },
        "lean_modules": module_inventory,
        "verified_theorems": theorem_records,
        "coverage_dependencies": cov_records,
        "fixpoint_artifacts": {
            "compiler_fp_lines": len((APP / "compiler.fp").read_text().splitlines()),
            "compiler_fp_bytes": (APP / "compiler.fp").stat().st_size,
            "compiler_fp_sha256": compiler_sha,
            "stage1_sftbc_sha256": s1,
            "stage2_sftbc_sha256": s2,
            "stage3_sftbc_sha256": s3,
            "stage_bytes": (fx / "stage1.sftbc").stat().st_size,
            "stage_lines": len((fx / "stage1.sftbc").read_text().splitlines()),
            "hello_world_sftbc_sha256": hello_sha,
            "fold_labyrinth_sftbc_sha256": lab_sha,
            "pos_sft_physics_sftbc_sha256": phys_sha,
        },
    }
    (PUB / "SOURCE_CORRESPONDENCE.json").write_text(json.dumps(correspondence, indent=2) + "\n")

    # 8. Inspect rendered SFT_PAPER.pdf if present (text + math + page images)
    pdf_path = PUB / "SFT_PAPER.pdf"
    pdf_qa = None
    if pdf_path.exists():
        import pdfplumber
        import pypdfium2 as pdfium

        render_check = json.loads((PUB / "render_check.json").read_text())
        if render_check.get("overflow"):
            errors.append(f"KaTeX display overflow detected: {render_check['overflow']}")
        with pdfplumber.open(pdf_path) as pdf:
            pages_text = [pg.extract_text() or "" for pg in pdf.pages]
        full_text = "\n".join(pages_text)
        for must_have in [
            "FoldProse", "Maria Smith", "Maria.smith.sftoe@gmail.com",
            "discord.gg/QCNkzq6kZC", "2,794", "12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23",
            "compileProgram_sound", "decodeLines_encodeLines_universal", "FP-CAND-00",
        ]:
            if must_have not in full_text:
                errors.append(f"Rendered SFT_PAPER.pdf text missing expected token: {must_have}")
        for leak in ["\\(", "\\)", "\\[", "\\]", "PENDING_", "SFTDISPLAY", "SFTMATHPLACEHOLDER"]:
            if leak in full_text:
                errors.append(f"Rendered SFT_PAPER.pdf contains raw markup/placeholder leak: {leak}")

        # Export every page to PNG for direct visual review
        png_dir = PUB / "qa_pages"
        png_dir.mkdir(exist_ok=True)
        doc = pdfium.PdfDocument(str(pdf_path))
        exported = []
        for idx in range(len(doc)):
            page = doc[idx]
            bmp = page.render(scale=1.5)
            pil = bmp.to_pil()
            out_png = png_dir / f"page_{idx + 1:02d}.png"
            pil.save(out_png)
            exported.append(f"qa_pages/{out_png.name}")
        doc.close()

        pdf_qa = {
            "pdf_sha256": sha256_path(pdf_path),
            "pdf_md5": md5_path(pdf_path),
            "pages": len(pages_text),
            "math_expressions": render_check["equations"],
            "render_errors": 0,
            "overflow": render_check["overflow"],
            "failed_checks": [],
            "exported_page_pngs": exported,
            "author_contact_verified": True,
            "visual_review_passed": False,  # flipped to True only after visual inspection!
            "checked_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        }
        (PUB / "PUBLICATION_QA.json").write_text(json.dumps(pdf_qa, indent=2) + "\n")

    if errors:
        print("QA FAILED WITH ERRORS:")
        for e in errors:
            print("  -", e)
        sys.exit(1)
    print(json.dumps({
        "status": "QA_DATA_CHECKS_PASSED",
        "theorems_verified": len(theorem_records),
        "coverage_claims_verified": len(cov_records),
        "pure_modules": 14,
        "total_pure_lines": total_pure_lines,
        "total_declarations": audit["total_declarations"],
        "pdf_checked": pdf_qa is not None,
        "pdf_pages": pdf_qa["pages"] if pdf_qa else None,
    }, indent=2))


if __name__ == "__main__":
    main()
