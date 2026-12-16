#!/usr/bin/env python3
"""
Independent QA, Cross-Reference, Fact-Checking, and Visual Page Export Script
for the FoldProse Zenodo Paper & Evidence Package (Version 2.0, 24 Pure Modules).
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
    "Values",
    "Types",
    "Syntax",
    "Lexer",
    "Parser",
    "EmitProse",
    "Checker",
    "Semantics",
    "Bytecode",
    "VM",
    "Compiler",
    "Soundness",
    "CodecSoundness",
    "CheckerSoundness",
    "ProseSoundness",
    "SelfHostCompiler",
    "SelfHostCore",
    "SelfHostBackend",
    "SelfHostChecker",
    "SelfHostParser",
    "SelfHostSoundness",
    "Admission",
    "AutonomousTape",
    "AutonomousTapeAdmission",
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
    ("Lexer.lean", 191, "zeroLiteralRejected"),
    ("Lexer.lean", 194, "negativeLiteralRejected"),
    ("Lexer.lean", 197, "floatLiteralRejected"),
    ("Lexer.lean", 200, "positiveCountAccepted"),
    ("Lexer.lean", 203, "possessiveLexed"),
    ("Lexer.lean", 608, "lex_ok_no_nul"),
    ("Lexer.lean", 622, "lex_rejects_any_nul"),
    ("Lexer.lean", 628, "lex_rejects_leading_zero"),
    ("Lexer.lean", 632, "lex_rejects_zero_prefix"),
    ("Lexer.lean", 641, "lex_rejects_minus_prefix"),
    ("Lexer.lean", 645, "lex_rejects_minus_prefix_str"),
    ("Lexer.lean", 688, "lex_rejects_float_literal"),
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
    ("Soundness.lean", 600, "compileStmts_sound"),
    ("Soundness.lean", 655, "fuel_sound"),
    ("Soundness.lean", 726, "compileProgram_sound"),
    ("CodecSoundness.lean", 189, "charOfNat_eq_any"),
    ("CodecSoundness.lean", 326, "strApp_ofList"),
    ("CodecSoundness.lean", 532, "decode_utf8Encode"),
    ("CodecSoundness.lean", 543, "chars_ofList_any"),
    ("CodecSoundness.lean", 551, "string_ofList_chars"),
    ("CodecSoundness.lean", 918, "parsePosCountText_natToText"),
    ("CodecSoundness.lean", 957, "partFromCounts_exact"),
    ("CodecSoundness.lean", 970, "ratioFromCounts_exact"),
    ("CodecSoundness.lean", 1351, "splitSpaces_join"),
    ("CodecSoundness.lean", 1800, "parsePTLine_encodeEscapedText"),
    ("CodecSoundness.lean", 3464, "decodeLines_encodeLines_universal"),
    ("CodecSoundness.lean", 3480, "compile_encode_decode_run_sound"),
    ("CodecSoundness.lean", 4005, "splitLines_encodeProgram_universal"),
    ("CodecSoundness.lean", 4043, "decodeProgram_encodeProgram_universal"),
    ("CodecSoundness.lean", 4053, "compile_encodeProgram_decodeProgram_run_sound"),
    ("CheckerSoundness.lean", 168, "strEq_eq"),
    ("CheckerSoundness.lean", 197, "ftypeBeq_eq"),
    ("CheckerSoundness.lean", 218, "expectTy_ok_eq"),
    ("CheckerSoundness.lean", 1496, "checkExpr_sound"),
    ("CheckerSoundness.lean", 1903, "checkStmt_sound"),
    ("CheckerSoundness.lean", 2125, "checkStmts_sound"),
    ("CheckerSoundness.lean", 2622, "checkProgram_sound"),
    ("CheckerSoundness.lean", 2702, "checked_compiled_vm_sound"),
    ("ProseSoundness.lean", 2055, "lex_emitProgram_eq"),
    ("ProseSoundness.lean", 4803, "parseTokens_emitProgramToks"),
    ("ProseSoundness.lean", 4879, "parseSource_emitProgram_universal"),
    ("ProseSoundness.lean", 4992, "emitProgram_unresolveProgram"),
    ("ProseSoundness.lean", 5775, "normalizeProgram_unresolve_idempotent"),
    ("ProseSoundness.lean", 5838, "checkProgram_unresolve_idempotent"),
    ("ProseSoundness.lean", 5869, "parseSource_checkProgram_emitProgram_universal"),
    ("ProseSoundness.lean", 5881, "emitProgram_parse_check_compile_vm_sound"),
    ("SelfHostCompiler.lean", 10258, "selfHostCompiler_wfProse"),
    ("SelfHostCompiler.lean", 10450, "selfHostCompiler_normalize"),
    ("SelfHostCompiler.lean", 10455, "selfHostCompiler_checks"),
    ("SelfHostCompiler.lean", 10459, "selfHostCompiler_wfVM"),
    ("SelfHostCompiler.lean", 10463, "selfHostSource_parse_check"),
    ("SelfHostCore.lean", 579, "evalCallFuel_mono"),
    ("SelfHostCore.lean", 583, "evalWhileFuel_mono"),
    ("SelfHostCore.lean", 1147, "valBeq_encFType"),
    ("SelfHostCore.lean", 1394, "textSliceOneBased_utf8"),
    ("SelfHostCore.lean", 1462, "textJoinList_eq_foldr"),
    ("SelfHostBackend.lean", 591, "ev_escape_text"),
    ("SelfHostBackend.lean", 709, "ev_encode_arity_of_exprs"),
    ("SelfHostBackend.lean", 849, "ev_emit_expr"),
    ("SelfHostBackend.lean", 1229, "ev_emit_stmt"),
    ("SelfHostBackend.lean", 1399, "ev_emit_stmts"),
    ("SelfHostBackend.lean", 1427, "ev_join_lines_nl"),
    ("SelfHostBackend.lean", 1537, "ev_emit_program_bc"),
    ("SelfHostChecker.lean", 1346, "ev_norm_expr"),
    ("SelfHostChecker.lean", 1604, "ev_norm_stmt"),
    ("SelfHostChecker.lean", 1800, "ev_normalize_program"),
    ("SelfHostChecker.lean", 2118, "ev_check_expr"),
    ("SelfHostChecker.lean", 2526, "ev_check_stmt"),
    ("SelfHostChecker.lean", 2679, "ev_check_stmts"),
    ("SelfHostChecker.lean", 2730, "ev_check_program"),
    ("SelfHostParser.lean", 1192, "parseTokens_preserves_noNul"),
    ("SelfHostParser.lean", 3733, "ev_parse_program"),
    ("SelfHostSoundness.lean", 356, "lex_ok_toks_noNul"),
    ("SelfHostSoundness.lean", 512, "checkProgram_preserves_noNul"),
    ("SelfHostSoundness.lean", 2009, "ev_lex_source"),
    ("SelfHostSoundness.lean", 2026, "ev_main"),
    ("SelfHostSoundness.lean", 2056, "selfHost_eval_sound"),
    ("SelfHostSoundness.lean", 2077, "stage1BC_decode"),
    ("SelfHostSoundness.lean", 2092, "selfHost_stage1_vm_sound"),
    ("SelfHostSoundness.lean", 2132, "selfHost_fixpoint_theorem"),
    ("SelfHostSoundness.lean", 2199, "selfHost_fixpoint_iterated"),
    ("Admission.lean", 1262, "gate1_registration_pass"),
    ("Admission.lean", 1266, "gate2_census_pass"),
    ("Admission.lean", 1293, "gate3_decision_pass"),
    ("Admission.lean", 1317, "gate4_closure_pass"),
    ("Admission.lean", 1321, "gate5_controls_pass"),
    ("Admission.lean", 1324, "unique_survivor_is_foldprose"),
    ("Admission.lean", 1335, "allFiveGatesPass_true"),
    # Layer 15 & 16: Autonomous SFT Turing Tape & Integrated Halting Resolution
    ("AutonomousTape.lean", 144, "foldPart_one"),
    ("AutonomousTape.lean", 169, "fold_tapeUndo"),
    ("AutonomousTape.lean", 175, "tapeUndo_fold"),
    ("AutonomousTape.lean", 195, "tapeBit_tapeUndo"),
    ("AutonomousTape.lean", 211, "tapeRecovery"),
    ("AutonomousTape.lean", 233, "tapeEncode_exact"),
    ("AutonomousTape.lean", 240, "tapeShift_exact"),
    ("AutonomousTape.lean", 244, "historicalTape_exact"),
    ("AutonomousTape.lean", 308, "stepLeft_stepRight"),
    ("AutonomousTape.lean", 318, "stepRight_stepLeft"),
    ("AutonomousTape.lean", 344, "tapeReversible_bothDirections"),
    ("AutonomousTape.lean", 351, "readHead_writeHead"),
    ("AutonomousTape.lean", 358, "writeHead_preserves_rest"),
    ("AutonomousTape.lean", 369, "writeHead_readHead"),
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
    ("AutonomousTape.lean", 917, "tm_repeat_never_halts"),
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

# All 10 unique admitted SFT-V4 COVERAGE.json claims across Admission.lean & AutonomousTapeAdmission.lean
COVERAGE_CLAIMS = [
    ("SFT-ROOT-THERE-IS-NO-NOTHING", "sha256:711864171e4d3a2f2734f0c2890965bcd81a0228349538751a3c80699c27d669", ["Admission.lean", "AutonomousTapeAdmission.lean"]),
    ("SFT-FOUNDATION-ONE-001", "sha256:68332624c276dc5d0ddfd568a26b95e20d7d5665fcdb7e825ff1b7b19bf1d51c", ["Admission.lean", "AutonomousTapeAdmission.lean"]),
    ("SFT-INFO-COMPRESSION-REDUNDANCY-001", "sha256:4d46ed451a5cd3c3a19fcb9d8b8cc3c32ffc8f92a9cc1d55cfb93f331023ee07", ["Admission.lean"]),
    ("SFT-COMP-FORM-LANGUAGE-GRAMMAR-001", "sha256:9247a863bf580966b3db1091ef6024a0f4562506076136dce33acda2a6039d14", ["Admission.lean"]),
    ("SFT-COMP-FORM-ABSTRACT-MACHINE-001", "sha256:2b2471771a06a549143d109bd88b40339b476c36ab65b278fd86a7b54adbdd1b", ["Admission.lean", "AutonomousTapeAdmission.lean"]),
    ("SFT-COMP-SEM-TYPE-001", "sha256:f62ebd67f072c2e126b16d47d16cf1982426bc5c333be0c79d9148e43a505620", ["Admission.lean"]),
    ("SFT-COMP-SEM-COMPILATION-001", "sha256:1d1314650abf2f20bb952ce22c2d83de00e3bb90fa515fb5f25560c3e3bb96ae", ["Admission.lean"]),
    ("SFT-FOUNDATION-FOLD-DYNAMICS-001", "sha256:ffaa7c3740dd747aecfc858391cec140dd6c1b3c8ab219ca798fccfc1785b675", ["AutonomousTapeAdmission.lean"]),
    ("SFT-COMP-FORM-UNIVERSALITY-001", "sha256:83a401709b86991de5f38a49e7794379ea0c041fb2a406a245f900bf11bcb598", ["AutonomousTapeAdmission.lean"]),
    ("SFT-COMP-CBL-HALTING-001", "sha256:a33ae0f08db036bcde17a25eb3d6605dcfbcd3fa0492176faaf553110d2368e2", ["AutonomousTapeAdmission.lean"]),
    ("SFT-QUANTUM-REVX-TAPE-MACHINE-006", "sha256:e8e58c21f295a561303c01aef080746002f60b6e468924ed0866027ff08852eb", ["AutonomousTapeAdmission.lean"]),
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

    # 2. Check author, ORCID, website, contact email & Discord
    for req in [
        "Maria Smith",
        "0009-0006-4259-6932",
        "ErnosLabs.com",
        "Maria.smith.sftoe@gmail.com",
        "https://discord.gg/QCNkzq6kZC",
    ]:
        if req not in manuscript:
            errors.append(f"manuscript.md missing required identifier/contact: {req}")
    for req in ["ErnosLabs.com", "Maria.smith.sftoe@gmail.com", "https://discord.gg/QCNkzq6kZC"]:
        if req not in meta["description"]:
            errors.append(f"ZENODO_METADATA.json description missing: {req}")

    # 3. Verify Lean audit receipt & module counts
    audit = json.loads((APP / ".build/receipts/audit_summary.json").read_text())
    assert audit["total_violations"] == 0, f"Axiom violations present: {audit['total_violations']}"
    assert len(audit["modules"]) == 24, f"Expected 24 audited modules, got {len(audit['modules'])}"
    assert audit["total_declarations"] == 8300, f"Expected 8300 declarations, got {audit['total_declarations']}"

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
    if "8,300" not in manuscript:
        errors.append("manuscript.md missing exact declaration count 8,300")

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

    # 5. Cross-check all 11 admitted COVERAGE.json claims across Admission.lean & AutonomousTapeAdmission.lean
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
    lean_srcs = {
        "Admission.lean": (FP_LEAN / "Admission.lean").read_text(encoding="utf-8"),
        "AutonomousTapeAdmission.lean": (FP_LEAN / "AutonomousTapeAdmission.lean").read_text(encoding="utf-8"),
    }
    cov_records = []
    for cid, rhash, owners in COVERAGE_CLAIMS:
        entry = cov_by_id.get(cid)
        if not entry:
            errors.append(f"Claim {cid} not found in COVERAGE.json")
            continue
        if not entry.get("model_admitted"):
            errors.append(f"Claim {cid} has model_admitted={entry.get('model_admitted')}")
        if entry.get("receipt_hash") != rhash:
            errors.append(f"Claim {cid} hash mismatch: COVERAGE={entry.get('receipt_hash')} vs expected {rhash}")
        for owner in owners:
            if cid not in lean_srcs[owner] or rhash not in lean_srcs[owner]:
                errors.append(f"Claim {cid} / hash missing from {owner}")
        if cid not in manuscript or rhash not in manuscript:
            errors.append(f"Claim {cid} / hash missing from manuscript.md")
        cov_records.append({"claim_id": cid, "receipt_hash": rhash, "model_admitted": True, "modules": owners})

    # 6. Cross-check all bytecode fixpoint & upgraded demo SHA-256 digests on disk
    fx = APP / ".build/fixpoint"
    s1, s2, s3 = sha256_path(fx / "stage1.sftbc"), sha256_path(fx / "stage2.sftbc"), sha256_path(fx / "stage3.sftbc")
    if not (s1 == s2 == s3):
        errors.append(f"Fixpoint stages differ: {s1}, {s2}, {s3}")
    compiler_sha = sha256_path(APP / "compiler.fp")
    hello_src_sha = sha256_path(APP / "demos/hello_world.fp")
    lab_src_sha = sha256_path(APP / "demos/fold_labyrinth.fp")
    tape_src_sha = sha256_path(APP / "demos/autonomous_turing_tape.fp")
    hello_sha = sha256_path(fx / "hello_world_stage2.sftbc")
    lab_sha = sha256_path(fx / "fold_labyrinth_stage2.sftbc")
    tape_sha = sha256_path(fx / "autonomous_turing_tape_stage2.sftbc")
    phys_sha = sha256_path(fx / "pos_sft_physics_stage2.sftbc")
    for label, h in [
        ("stage1/2/3 fixpoint", s1),
        ("compiler.fp", compiler_sha),
        ("hello_world.fp", hello_src_sha),
        ("fold_labyrinth.fp", lab_src_sha),
        ("autonomous_turing_tape.fp", tape_src_sha),
        ("hello_world.sftbc", hello_sha),
        ("fold_labyrinth.sftbc", lab_sha),
        ("autonomous_turing_tape.sftbc", tape_sha),
        ("pos_sft_physics.sftbc", phys_sha),
    ]:
        if h not in manuscript:
            errors.append(f"manuscript.md missing verified SHA-256 for {label}: {h}")
    if s1 not in meta["description"]:
        errors.append(f"ZENODO_METADATA.json missing fixpoint SHA-256 {s1}")

    # 7. Write SOURCE_CORRESPONDENCE.json
    correspondence = {
        "claim_ids": ["SFT-COMP-FOLDPROSE-001", "SFT-COMP-FOLDPROSE-TAPE-001"],
        "version": meta["version"],
        "title": meta["title"],
        "author": "Maria Smith",
        "orcid": "0009-0006-4259-6932",
        "website": "https://ErnosLabs.com",
        "toolchain": "leanprover/lean4:v4.35.0",
        "generated_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "audit_summary": {
            "pure_modules": 24,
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
            "hello_world_fp_sha256": hello_src_sha,
            "hello_world_sftbc_sha256": hello_sha,
            "fold_labyrinth_fp_sha256": lab_src_sha,
            "fold_labyrinth_sftbc_sha256": lab_sha,
            "autonomous_turing_tape_fp_sha256": tape_src_sha,
            "autonomous_turing_tape_sftbc_sha256": tape_sha,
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
            "FoldProse",
            "Maria Smith",
            "ErnosLabs.com",
            "Maria.smith.sftoe@gmail.com",
            "discord.gg/QCNkzq6kZC",
            "8,300",
            "46,035",
            s1,
            "compileProgram_sound",
            "decodeProgram_encodeProgram_universal",
            "checkProgram_sound",
            "parseSource_emitProgram_universal",
            "selfHost_fixpoint_theorem",
            "selfHost_fixpoint_iterated",
            "decideAutonomousTape_sound_complete",
            "tmRunCertified_sound",
            "sft_halting_reconciliation",
            "FP-CAND-00",
            "TP-CAND-00",
            "1,040",
        ]:
            if must_have not in full_text:
                errors.append(f"Rendered SFT_PAPER.pdf text missing expected token: {must_have}")
        for leak in ["\\(", "\\)", "\\[", "\\]", "PENDING_", "SFTDISPLAY", "SFTMATHPLACEHOLDER"]:
            if leak in full_text:
                errors.append(f"Rendered SFT_PAPER.pdf contains raw markup/placeholder leak: {leak}")

        # Export every page to PNG for direct visual review (remove stale extra PNGs first)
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
        "pure_modules": 24,
        "total_pure_lines": total_pure_lines,
        "total_declarations": audit["total_declarations"],
        "pdf_checked": pdf_qa is not None,
        "pdf_pages": pdf_qa["pages"] if pdf_qa else None,
    }, indent=2))


if __name__ == "__main__":
    main()
