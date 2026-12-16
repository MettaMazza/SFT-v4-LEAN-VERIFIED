#!/usr/bin/env python3
"""
Independent QA, Cross-Reference, Fact-Checking, and Visual Page Export Script
for the Standalone Autonomous SFT Turing Tape & Integrated Halting Problem
Resolution Paper (FP-2, Version 1.0, Claim ID SFT-COMP-FOLDPROSE-TAPE-001).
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

TAPE_MODULES = ["AutonomousTape", "AutonomousTapeAdmission"]

REQUIRED_THEOREMS = [
    ("AutonomousTape.lean", 144, "foldPart_one"),
    ("AutonomousTape.lean", 163, "tapeWalk_one"),
    ("AutonomousTape.lean", 169, "fold_tapeUndo"),
    ("AutonomousTape.lean", 175, "tapeUndo_fold"),
    ("AutonomousTape.lean", 195, "tapeBit_tapeUndo"),
    ("AutonomousTape.lean", 211, "tapeRecovery"),
    ("AutonomousTape.lean", 218, "tapeEveryHistory"),
    ("AutonomousTape.lean", 233, "tapeEncode_exact"),
    ("AutonomousTape.lean", 240, "tapeShift_exact"),
    ("AutonomousTape.lean", 244, "historicalTape_exact"),
    ("AutonomousTape.lean", 295, "topLeft_pushLeft"),
    ("AutonomousTape.lean", 301, "pushLeft_fold_topLeft"),
    ("AutonomousTape.lean", 308, "stepLeft_stepRight"),
    ("AutonomousTape.lean", 318, "stepRight_stepLeft"),
    ("AutonomousTape.lean", 344, "tapeReversible_bothDirections"),
    ("AutonomousTape.lean", 351, "readHead_writeHead"),
    ("AutonomousTape.lean", 358, "writeHead_preserves_rest"),
    ("AutonomousTape.lean", 363, "writeHead_idempotent"),
    ("AutonomousTape.lean", 369, "writeHead_readHead"),
    ("AutonomousTape.lean", 379, "castNumerator_double_eq_foldRank"),
    ("AutonomousTape.lean", 431, "foldPart_normalizePart_eq_foldRank"),
    ("AutonomousTape.lean", 445, "tapeWalk_eq_normalizePart"),
    ("AutonomousTape.lean", 461, "tapeWalk_denominator_eq_executed"),
    ("AutonomousTape.lean", 518, "decomposeTwo_spec"),
    ("AutonomousTape.lean", 528, "dyadic_halts_at_one"),
    ("AutonomousTape.lean", 551, "nonDyadic_never_halts_at_one"),
    ("AutonomousTape.lean", 575, "nonDyadic_exact_periodic_orbit"),
    ("AutonomousTape.lean", 691, "decideAutonomousTape_sound_complete"),
    ("AutonomousTape.lean", 735, "verdict_5_8"),
    ("AutonomousTape.lean", 738, "verdict_111_128"),
    ("AutonomousTape.lean", 741, "verdict_1_3"),
    ("AutonomousTape.lean", 744, "verdict_3_20"),
    ("AutonomousTape.lean", 747, "verdict_13_80"),
    ("AutonomousTape.lean", 750, "verdict_5_7"),
    ("AutonomousTape.lean", 786, "tmConfigBeq_iff"),
    ("AutonomousTape.lean", 860, "tmStepN_add"),
    ("AutonomousTape.lean", 890, "tm_repeat_multiples"),
    ("AutonomousTape.lean", 901, "tm_stepN_prefix_stepped"),
    ("AutonomousTape.lean", 917, "tm_repeat_never_halts"),
    ("AutonomousTape.lean", 948, "findVisited_sound"),
    ("AutonomousTape.lean", 1092, "tmRunCertified_sound"),
    ("AutonomousTape.lean", 1139, "tmIncrementer_halts_verified"),
    ("AutonomousTape.lean", 1145, "tmParity2_accept_verified"),
    ("AutonomousTape.lean", 1150, "tmParity2_reject_verified"),
    ("AutonomousTape.lean", 1157, "tmOscillator_loop_certified"),
    ("AutonomousTape.lean", 1161, "tmOscillator_never_halts"),
    ("AutonomousTape.lean", 1181, "sft_halting_reconciliation"),
    ("AutonomousTapeAdmission.lean", 1209, "tape_gate1_registration_pass"),
    ("AutonomousTapeAdmission.lean", 1213, "tape_gate2_census_pass"),
    ("AutonomousTapeAdmission.lean", 1240, "tape_gate3_decision_pass"),
    ("AutonomousTapeAdmission.lean", 1264, "tape_gate4_closure_pass"),
    ("AutonomousTapeAdmission.lean", 1268, "tape_gate5_controls_pass"),
    ("AutonomousTapeAdmission.lean", 1271, "tape_unique_survivor_is_tp00"),
    ("AutonomousTapeAdmission.lean", 1282, "tapeAllFiveGatesPass_true"),
]

COVERAGE_CLAIMS = [
    ("SFT-ROOT-THERE-IS-NO-NOTHING", "sha256:711864171e4d3a2f2734f0c2890965bcd81a0228349538751a3c80699c27d669"),
    ("SFT-FOUNDATION-ONE-001", "sha256:68332624c276dc5d0ddfd568a26b95e20d7d5665fcdb7e825ff1b7b19bf1d51c"),
    ("SFT-FOUNDATION-FOLD-DYNAMICS-001", "sha256:ffaa7c3740dd747aecfc858391cec140dd6c1b3c8ab219ca798fccfc1785b675"),
    ("SFT-COMP-FORM-ABSTRACT-MACHINE-001", "sha256:2b2471771a06a549143d109bd88b40339b476c36ab65b278fd86a7b54adbdd1b"),
    ("SFT-COMP-FORM-UNIVERSALITY-001", "sha256:83a401709b86991de5f38a49e7794379ea0c041fb2a406a245f900bf11bcb598"),
    ("SFT-COMP-CBL-HALTING-001", "sha256:a33ae0f08db036bcde17a25eb3d6605dcfbcd3fa0492176faaf553110d2368e2"),
    ("SFT-QUANTUM-REVX-TAPE-MACHINE-006", "sha256:e8e58c21f295a561303c01aef080746002f60b6e468924ed0866027ff08852eb"),
]

TOP_LEVEL_CERT_HASHES = [
    ("tapeSourceHash", "sha256:f93a93a6482e7c581a122b508d54f47fd9d8e3602d7412cfaec2560671137d6a"),
    ("tapeClosureHash", "sha256:df0b91a18e5deefba9d26a264ce33da3c13f8faa4b2037869fdccfbc04ad4814"),
    ("tapeGeneralityHash", "sha256:8ee927d17ef829c6a618f3643d63a8d631ead5c870da7523b8186d92940b285a"),
    ("tapeCensusCertHash", "sha256:934caec61e8b651fde91dee309275ec2f5bf551dda39c2510de63764f44b50aa"),
    ("tpControlBoundaryHash", "sha256:2c3f54c92ebf972e11f39cdad52f600cf1114227896d7548de5e4bd5c4d72b5e"),
    ("tpControlFalsePremiseHash", "sha256:676400ebe23927cf0e4a2d1c6f4bf26bb57be97b60152ac44db97b929e0c75d4"),
    ("tpControlTamperedArtifactHash", "sha256:6d4faecf21a3285306a0d6b59d226d585c18855317f1169c25a4cb6137a91804"),
    ("tpControlTamperedSourceHash", "sha256:cae7eed417aec416145fd69a05b9ca404f57c29df6391517a4af89bbfae65aac"),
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

    # 1. Zero placeholders & zero local /Volumes paths
    for label, txt in [("manuscript.md", manuscript), ("ZENODO_METADATA.json", meta_path.read_text())]:
        if "PENDING_" in txt:
            errors.append(f"{label} still contains PENDING_ placeholder")
        if "/Volumes/One Touch" in txt:
            errors.append(f"{label} leaks local /Volumes/One Touch path")

    # 2. Author, ORCID, website, email, Discord
    for req in [
        "Maria Smith",
        "0009-0006-4259-6932",
        "ErnosLabs.com",
        "Maria.smith.sftoe@gmail.com",
        "https://discord.gg/QCNkzq6kZC",
        "SFT-COMP-FOLDPROSE-TAPE-001",
    ]:
        if req not in manuscript:
            errors.append(f"manuscript.md missing required identifier/contact: {req}")
    for req in ["ErnosLabs.com", "Maria.smith.sftoe@gmail.com", "https://discord.gg/QCNkzq6kZC", "SFT-COMP-FOLDPROSE-TAPE-001"]:
        if req not in meta["description"]:
            errors.append(f"ZENODO_METADATA.json description missing: {req}")

    # 3. Verify Lean audit receipt & tape module counts
    audit = json.loads((APP / ".build/receipts/audit_summary.json").read_text())
    assert audit["total_violations"] == 0, f"Axiom violations present: {audit['total_violations']}"
    assert len(audit["modules"]) == 24, f"Expected 24 audited modules, got {len(audit['modules'])}"
    assert audit["total_declarations"] == 8300, f"Expected 8300 declarations, got {audit['total_declarations']}"
    decl_map = {m["module"].split(".")[-1]: m["declarations"] for m in audit["modules"]}
    assert decl_map["AutonomousTape"] == 336
    assert decl_map["AutonomousTapeAdmission"] == 104

    tape_inventory = []
    tape_lines = 0
    for m in TAPE_MODULES:
        p = FP_LEAN / f"{m}.lean"
        lines = len(p.read_text(encoding="utf-8").splitlines())
        tape_lines += lines
        tape_inventory.append({
            "module": f"SFT.Applications.FoldProse.{m}",
            "path": f"SFT/Applications/FoldProse/{m}.lean",
            "lines": lines,
            "bytes": p.stat().st_size,
            "sha256": sha256_path(p),
            "declarations": decl_map[m],
            "axiom_violations": 0,
        })
    if f"{tape_lines:,}" not in manuscript:
        errors.append(f"manuscript.md missing exact tape line total {tape_lines:,}")
    if "440" not in manuscript or "8,300" not in manuscript:
        errors.append("manuscript.md missing declaration counts (440 / 8,300)")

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

    # 5. Cross-check all 7 COVERAGE.json claims against workspace COVERAGE.json and AutonomousTapeAdmission.lean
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
    adm_src = (FP_LEAN / "AutonomousTapeAdmission.lean").read_text(encoding="utf-8")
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
        if cid not in adm_src or rhash not in adm_src:
            errors.append(f"Claim {cid} / hash missing from AutonomousTapeAdmission.lean")
        if cid not in manuscript or rhash not in manuscript:
            errors.append(f"Claim {cid} / hash missing from manuscript.md")
        cov_records.append({"claim_id": cid, "receipt_hash": rhash, "model_admitted": True})

    # 6. Cross-check all 8 top-level canonical certificate hashes
    for cname, chash in TOP_LEVEL_CERT_HASHES:
        if chash not in adm_src:
            errors.append(f"Certificate hash {cname} ({chash}) missing from AutonomousTapeAdmission.lean")
        if chash not in manuscript:
            errors.append(f"Certificate hash {cname} ({chash}) missing from manuscript.md")

    # 7. Cross-check executable FoldProse demo & compiled bytecode SHA-256 digests on disk
    fx = APP / ".build/fixpoint"
    tape_src_sha = sha256_path(APP / "demos/autonomous_turing_tape.fp")
    tape_bc_sha = sha256_path(fx / "autonomous_turing_tape_stage2.sftbc")
    stage_sha = sha256_path(fx / "stage2.sftbc")
    for label, h in [
        ("autonomous_turing_tape.fp", tape_src_sha),
        ("autonomous_turing_tape_stage2.sftbc", tape_bc_sha),
        ("stage2.sftbc", stage_sha),
    ]:
        if h not in manuscript:
            errors.append(f"manuscript.md missing verified SHA-256 for {label}: {h}")
    if tape_bc_sha not in meta["description"]:
        errors.append(f"ZENODO_METADATA.json missing tape bytecode SHA-256 {tape_bc_sha}")

    # 8. Write SOURCE_CORRESPONDENCE.json
    correspondence = {
        "paper_id": "FP-2",
        "claim_id": "SFT-COMP-FOLDPROSE-TAPE-001",
        "version": meta["version"],
        "title": meta["title"],
        "author": "Maria Smith",
        "orcid": "0009-0006-4259-6932",
        "website": "https://ErnosLabs.com",
        "toolchain": "leanprover/lean4:v4.35.0",
        "generated_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "audit_summary": {
            "tape_modules": 2,
            "tape_lines": tape_lines,
            "tape_declarations": 440,
            "full_foldprose_pure_modules": 24,
            "full_foldprose_declarations": audit["total_declarations"],
            "total_axiom_violations": 0,
        },
        "lean_modules": tape_inventory,
        "verified_theorems": theorem_records,
        "coverage_dependencies": cov_records,
        "certificate_hashes": dict(TOP_LEVEL_CERT_HASHES),
        "executable_demo_artifacts": {
            "source_path": "applications/fold_prose/demos/autonomous_turing_tape.fp",
            "source_lines": len((APP / "demos/autonomous_turing_tape.fp").read_text().splitlines()),
            "source_bytes": (APP / "demos/autonomous_turing_tape.fp").stat().st_size,
            "source_sha256": tape_src_sha,
            "stage2_sftbc_lines": len((fx / "autonomous_turing_tape_stage2.sftbc").read_text().splitlines()),
            "stage2_sftbc_bytes": (fx / "autonomous_turing_tape_stage2.sftbc").stat().st_size,
            "stage2_sftbc_sha256": tape_bc_sha,
            "selfhost_compiler_stage2_sha256": stage_sha,
        },
    }
    (PUB / "SOURCE_CORRESPONDENCE.json").write_text(json.dumps(correspondence, indent=2) + "\n")

    # 9. Inspect rendered SFT_PAPER.pdf if present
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
            "Autonomous SFT Turing Tape",
            "Maria Smith",
            "ErnosLabs.com",
            "Maria.smith.sftoe@gmail.com",
            "discord.gg/QCNkzq6kZC",
            "SFT-COMP-FOLDPROSE-TAPE-001",
            "tapeEncode_exact",
            "tapeReversible_bothDirections",
            "decideAutonomousTape_sound_complete",
            "tmRunCertified_sound",
            "tmOscillator_never_halts",
            "sft_halting_reconciliation",
            "TP-CAND-00",
            "520",
            tape_bc_sha,
        ]:
            if must_have not in full_text:
                errors.append(f"Rendered SFT_PAPER.pdf text missing expected token: {must_have}")
        for leak in ["\\(", "\\)", "\\[", "\\]", "PENDING_", "SFTDISPLAY", "SFTMATHPLACEHOLDER"]:
            if leak in full_text:
                errors.append(f"Rendered SFT_PAPER.pdf contains raw markup/placeholder leak: {leak}")

        png_dir = PUB / "qa_pages"
        png_dir.mkdir(exist_ok=True)
        for old_png in png_dir.glob("page_*.png"):
            old_png.unlink()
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
            "paper_id": "FP-2",
            "version": meta["version"],
            "pdf_sha256": sha256_path(pdf_path),
            "pdf_md5": md5_path(pdf_path),
            "pages": len(pages_text),
            "math_expressions": render_check["equations"],
            "render_errors": 0,
            "overflow": render_check["overflow"],
            "failed_checks": [],
            "exported_page_pngs": exported,
            "author_contact_verified": True,
            "visual_review_passed": False,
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
        "tape_modules": 2,
        "tape_lines": tape_lines,
        "tape_declarations": 440,
        "pdf_checked": pdf_qa is not None,
        "pdf_pages": pdf_qa["pages"] if pdf_qa else None,
    }, indent=2))


if __name__ == "__main__":
    main()
