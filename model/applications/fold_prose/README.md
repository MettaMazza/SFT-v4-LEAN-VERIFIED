# FoldProse (`.fp`) — A Zero-Axiom, Self-Hosting Plain-English Programming Language & Autonomous Turing Tape Derived from Smithian Fold Theory

**Author:** Maria Smith · Ernos Labs (ORCID: [0009-0006-4259-6932](https://orcid.org/0009-0006-4259-6932))  
**Website:** [ErnosLabs.com](https://ErnosLabs.com) · **Correspondence:** [Maria.smith.sftoe@gmail.com](mailto:Maria.smith.sftoe@gmail.com) · **Community:** [SFT Discord](https://discord.gg/QCNkzq6kZC)  
**Version:** 2.0 (Complete Zero-Axiom Self-Hosting Proof Closure + Autonomous Turing Tape & Halting Resolution)  
**Toolchain:** Lean 4.35.0 (`packages = []`, zero Mathlib, zero external libraries, zero classical axioms)  
**Zenodo Papers:** Main FoldProse Paper [Concept DOI `10.5281/zenodo.25249866`](https://doi.org/10.5281/zenodo.25249866) (Version 1.0: [`10.5281/zenodo.25249867`](https://doi.org/10.5281/zenodo.25249867)) · Companion Standalone Paper: *Autonomous SFT Turing Tape & Integrated Halting Problem Resolution* (`publication/autonomous-turing-tape/`)  
**Repositories:** Standalone language repository [`MettaMazza/FoldProse`](https://github.com/MettaMazza/FoldProse) · Parent SFT Lean repository [`MettaMazza/SFT-v4-LEAN-VERIFIED`](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED)

---

## What FoldProse Is

**FoldProse** is a statically typed, self-hosting, self-compiling programming language written in **plain-English Fluid Prose** (`.fp`) whose value ontology, universal lexical discipline, type system, parser, canonical prose emitter, static checker, big-step semantics, prefix-free virtual machine bytecode (`.sftbc`), compiler, full multi-byte UTF-8 codec, machine-checked self-hosted compiler equivalence & arbitrary-generation fixpoint theorem, **autonomous SFT Turing tape with integrated Halting Problem resolution**, and dual 5-gate `SFT.Engine` admissions are constructively derived inside **Smithian Fold Theory (SFT v4)** in Lean 4.35.0 with **zero axioms** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`, `0 sorryAx`).

Every FoldProse program obeys SFT's foundational mathematical constraints by construction:

- **No semantic zero (`SFT-ROOT-THERE-IS-NO-NOTHING`)**: `Count` is strictly positive ($n \ge 1$). Zero literals (`0`), leading-zero literals, NUL characters anywhere in source, `0`-based indexing, and self-subtraction producing zero are universally rejected (`Lexer.lex_rejects_any_nul`, `Lexer.lex_rejects_leading_zero`, `Values.mkCount_zero_rejected`, `Values.countSubGuarded_self_rejected`).
- **No floating-point numbers and no signed negatives**: Floating-point numerals and negative signs are universally rejected at the lexer (`Lexer.lex_rejects_float_literal`, `Lexer.lex_rejects_minus_prefix`). Exact fractions live in reduced SFT `Part` ($0 < p/q \le 1$, $\gcd(p,q)=1$) and `Ratio` ($p/q > 0$, $\gcd(p,q)=1$). Orientation and exact cancellation live in `FoldScalar` (`forward r`, `counter r`, `empty_one`).
- **Native Fold mathematics & Autonomous Turing Tape**: Exact 2-fibre Fold ($F(x)$), lower/upper preimages ($x/2$, $(x+1)/2$), Riemann mirror ($1 - x$), guarded `take`, and exact SFT rational arithmetic (e.g., $\alpha^{-1} = 503846395469 / 3676744786$) are first-class primitives. Every finite binary tape encodes into ONE reduced `Part` (`AutonomousTape.tapeEncode_exact`) shifted autonomously by `fold` with zero head pointers and zero blank-zero arrays, extends to a bijectively reversible two-fraction Turing tape `(L, R)` (`stepLeft_stepRight`, `stepRight_stepLeft`), and resolves halting constructively at zero axioms (`decideAutonomousTape_sound_complete`, `tmRunCertified_sound`, `sft_halting_reconciliation`).
- **Unambiguous plain-English Fluid Prose**: Zero colons, zero indentation sensitivity, explicit `Done.` block closures, possessive field access (`fibres's lower`), exhaustive algebraic `Check`/`When` matching, universal static type soundness (`CheckerSoundness.checkProgram_sound`), and universal emit–parse–check round-trip (`ProseSoundness.parseSource_emitProgram_universal`).
- **Prefix-free SFT-VM bytecode (`.sftbc`)**: Grounded in `SFT.InformationScience.CompressionPrefix` with proved prefix-free 34-tag codebook (`opcodeCodebookPrefixFree`), unique stream parsing (`opcodeStreamUniqueParse`), zero semantic `0` numerals anywhere on the wire (`EMPTY` vs `N <pos>`, `PB T`/`PB F`), and full multi-byte UTF-8 single-string `.sftbc` codec round-trip (`CodecSoundness.decodeProgram_encodeProgram_universal`).
- **Machine-Checked Zero-Axiom Self-Hosting & Arbitrary-Generation Fixpoint**: A 3,721-line Fluid Prose compiler (`compiler.fp`, 148,383 bytes, 10 records, 40 choices, 86 functions) is both **formally proved equivalent to Lean's reference compiler across all 5 compilation stages at zero axioms** (`SelfHostSoundness.selfHost_eval_sound`, `selfHost_stage1_vm_sound`, `selfHost_fixpoint_theorem`, `selfHost_fixpoint_iterated` for every generation $k \in \mathbb{N}$) and **live-verified** through `boot0` $\to$ `stage1.sftbc` $\to$ `stage2.sftbc` $\to$ `stage3.sftbc` to the byte-identical 91,710-byte / 11,215-line fixpoint (`sha256:9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761`), matching Lean's `stage1BC ++ "\n"` byte-for-byte.

---

## Unified Monistic Model & Host Compatibility Bridge

Smithian Fold Theory (SFT) is a **single monistic mathematical model** derived from one operational root (`SFT-ROOT-THERE-IS-NO-NOTHING`) with zero classical axioms. In the main 2,781-entry SFT-V4 Lean 4 formalization (DOI `10.5281/zenodo.25120662`), this exact substrate derives physical constants and structures independently validated blind against CODATA 2022 and external measurements. Built strictly from the exact same zero-axiom carriers and rules, FoldProse and the Autonomous SFT Turing Tape provide **cumulative constructive computational proof and supporting evidence** for that unified model.

- **One-Way Host OS & Hardware Compatibility Bridge (`Main.lean` + `leanc`)**: None of the **24 pure audited modules** (`46,035` lines, `8,300` declarations, `0` axioms) imports `Main.lean`, `IO`, or any classical axiom. `SFT/Applications/FoldProse/Main.lean` (456 lines) and Lean 4.35.0's `leanc` sit strictly *outside* the proved core as a one-way host compatibility bridge connecting the pure zero-axiom SFT functions to conventional files, stdin/stdout, and native ARM64 execution—without entering, altering, or weakening any proof.

---

## Verification Summary (Machine-Checked Facts)

| Check | Verified Result |
|---|---|
| Lean 4.35.0 full-environment axiom audit (`collectAxioms`) | **24 pure modules · 46,035 lines · 8,300 declarations · 0 axiom violations · 0 warnings** |
| Transitive Lean closure | **172 modules** (25 FoldProse + 147 core SFT, 1,019.3 KiB, `packages = []`, no Mathlib) |
| Universal lexical exclusions (`Lexer.lean`) | `lex_rejects_any_nul`, `lex_rejects_leading_zero`, `lex_rejects_minus_prefix`, `lex_rejects_float_literal` |
| Universal compiler & full UTF-8 `.sftbc` codec | `compileProgram_sound`, `decodeProgram_encodeProgram_universal`, `compile_encodeProgram_decodeProgram_run_sound` |
| Universal static type & Fluid Prose round-trip | `checkProgram_sound`, `checked_compiled_vm_sound`, `parseSource_emitProgram_universal`, `emitProgram_parse_check_compile_vm_sound` |
| Zero-axiom self-hosted compiler equivalence & fixpoint | `selfHost_eval_sound`, `selfHost_stage1_vm_sound`, **`selfHost_fixpoint_theorem`**, **`selfHost_fixpoint_iterated`** ($\forall k \in \mathbb{N}$) |
| Autonomous SFT Turing Tape & Halting Resolution (`AutonomousTape.lean`) | `tapeEncode_exact`, `tapeReversible_bothDirections`, **`decideAutonomousTape_sound_complete`**, **`tmRunCertified_sound`**, **`sft_halting_reconciliation`** |
| Dual 5-Gate `SFT.Engine` admissions (`Admission` + `AutonomousTapeAdmission`) | `SFT-COMP-FOLDPROSE-001` (`FP-CAND-00`) & `SFT-COMP-FOLDPROSE-TAPE-001` (`TP-CAND-00`), **1,040 real SHA-256 digests live-verified** |
| 3-Stage self-hosting fixpoint (`stage1 == stage2 == stage3`) | `sha256:9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761` (91,710 B, 11,215 lines; `== stage1BC ++ "\n"`) |
| Demo 1 (`ErnosLabs.com`): `hello_world.fp` (`eval == boot0 == stage2`) | `sha256:eee46d019452254f0a29e8e2b098474a57f487164e43717d613aea3d0e3f3a2f` (5,785 B, interactive SFT lab) |
| Demo 2 (`ErnosLabs.com`): `fold_labyrinth.fp` (`eval == boot0 == stage2`) | `sha256:1c30776350708ed6061397d9e18c9e2cf3a63c874f7426aa6790931ba19a9781` (9,993 B, 4-chamber puzzle game, score `41/41`) |
| Demo 3 (`ErnosLabs.com`): `autonomous_turing_tape.fp` (`eval == boot0 == stage2`) | `sha256:e6f3349ab7955a107bac0173e524b83b4c187e4565afb2f06c8d29523dc62dd1` (21,307 B, interactive tape & halting resolver) |
| Physics & AST parity suite: `pos_sft_physics.fp` | `sha256:640d9173e77caede6b6ff9f060400df3add90716a94992da2a393f126a4e535a` (1,062 B) |
| Negative controls (`neg_zero`, `neg_negative`, `neg_float`, `neg_nonexhaustive`) | All 4 rejected identically by both `boot0` and `stage2` |

---

## Quickstart & Interactive Demos (`ErnosLabs.com`)

### 1. Build, Zero-Axiom Audit (All 24 Pure Modules), and Link `boot0`

```bash
./applications/fold_prose/scripts/build_all.sh
```

### 2. Reproduce All 7 Verification Checks (Fixpoint, 1,040 Live SHA-256 Digests & All 3 Demos)

```bash
./applications/fold_prose/verify_fixpoint.sh
```

### 3. Launch the Interactive `ErnosLabs.com` Demos (Running on Self-Hosted `stage2` Bytecode)

```bash
# Unified interactive demo menu:
./applications/fold_prose/demos/play_demos.sh

# Or launch any flagship demo directly:
./applications/fold_prose/demos/run_hello.sh   # Demo 1: Interactive Welcome & Live SFT Lab
./applications/fold_prose/play_game.sh         # Demo 2: Fold Labyrinth (4-Chamber Puzzle Game)
./applications/fold_prose/demos/run_tape.sh    # Demo 3: Autonomous Turing Tape & Halting Resolver
```

---

## Documentation Index

- [**Main Zenodo Paper (Concept DOI `10.5281/zenodo.25249866`)**](https://doi.org/10.5281/zenodo.25249866) — Complete Version 2.0 peer-review-ready paper (`publication/fold-prose/SFT_PAPER.pdf`), source correspondence, QA receipt, and evidence archive.
- [**Standalone Companion Paper: Autonomous SFT Turing Tape & Halting Resolution**](../../publication/autonomous-turing-tape/manuscript.md) — Dedicated standalone paper (`publication/autonomous-turing-tape/SFT_PAPER.pdf`) covering single-fraction & reversible two-fraction Turing tapes, exact 2-adic halting decidability, certified multi-state perpetual-loop resolution, and `SFT-COMP-CBL-HALTING-001` reconciliation.
- [**Language Specification (`docs/LANGUAGE_SPEC.md`)**](docs/LANGUAGE_SPEC.md) — Complete FoldProse (`.fp`) lexical grammar, universal lexical exclusions, Fluid Prose BNF syntax, SFT type system, all 24 unary and 25 binary operators, and demo reference.
- [**Formal Proofs & Zero-Axiom Audit (`docs/PROOFS_AND_AUDIT.md`)**](docs/PROOFS_AND_AUDIT.md) — Complete 24-pure-module Lean 4.35.0 proof architecture (`46,035` lines, `8,300` declarations, `0` violations), theorem catalog with exact line numbers, dual 5-gate `SFT.Engine` admissions, and host bridge.
- [**Bytecode & SFT-VM Architecture (`docs/BYTECODE_AND_VM.md`)**](docs/BYTECODE_AND_VM.md) — Prefix-free 34-tag codebook (`CompressionPrefix`), zero-free `.sftbc` wire format, 25-instruction stack machine, and full multi-byte UTF-8 codec round-trip proof.
- [**Self-Hosting & Reproducibility Guide (`docs/SELF_HOSTING_AND_REPRODUCIBILITY.md`)**](docs/SELF_HOSTING_AND_REPRODUCIBILITY.md) — 3,721-line `compiler.fp`, 6-module zero-axiom equivalence & arbitrary-generation fixpoint proof, CLI reference, and reproduction steps.
- [**Verification Receipt (`VERIFICATION_SUMMARY.txt`)**](VERIFICATION_SUMMARY.txt) — Machine-checked hashes, declaration counts, and fixpoint receipt.
