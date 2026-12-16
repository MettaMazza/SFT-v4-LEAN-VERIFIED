# Self-Hosting Bootstrap, Zero-Axiom Equivalence Proof & Reproducibility Guide (Version 2.0)

---

## 1. Architecture of the Self-Hosted Compiler (`compiler.fp`)

`applications/fold_prose/compiler.fp` is a **3,721-line (148,383-byte)** complete FoldProse compiler written 100% in plain-English Fluid Prose—comprising **10 records, 40 algebraic choices, and 86 typed functions**, with **zero semantic `0` literals, zero negative signs, zero floats, and zero colons**.

It mirrors every phase of the verified Lean 4.35.0 `boot0` compiler inside FoldProse itself:
1. **Fluid Prose Lexer (`lex_source`)**: 1-based UTF-8 byte/character scanner over `read_source`, rejecting NUL anywhere in source, `0`, leading-zero literals, negative signs, floats, and invalid punctuation while lexing words, positive counts, escaped text, `.`, `,`, `(`, `)`, and `'s`.
2. **Recursive-Descent Parser (`parse_program`)**: Parses `Record` (`A ... has ...`), `Choice` (`A ... can be ...`), and `To ... returning ... Done.` declarations, all 7 statement forms, all 24 unary operators, all 25 binary operators, `list_set`, `text_slice`, records, choices, calls, and `'s` field projections into algebraic `Choice`/`Record` AST values.
3. **Normalizer & Static Type/Exhaustiveness Checker (`check_program`)**: Resolves record/choice names, verifies unique declarations, variable bindings, operator typing, record field types, exhaustive `Check`/`When` arms with matching payload arities, and guaranteed return paths.
4. **Structured SFT-VM Code Generator & Canonical `.sftbc` Emitter (`emit_program_bc`)**: Emits the exact prefix-free `.sftbc` bytecode stream (`SFTBC 1 ... HALT`) with `EMPTY`/`N <pos>` arities and full multi-byte UTF-8 escaped `PT "..."` literals via balanced `text_join`.

---

## 2. Machine-Checked Zero-Axiom Self-Hosting Equivalence & Fixpoint Proof

In Version 2.0, equivalence of the self-hosted compiler is **not only tested cryptographically—it is formally proved inside Lean 4.35.0's kernel at zero axioms** across six dedicated proof modules (`SelfHostCompiler`, `SelfHostCore`, `SelfHostBackend`, `SelfHostChecker`, `SelfHostParser`, `SelfHostSoundness`: **22,282 lines, 3,641 declarations, 0 axiom violations, 0 warnings**):

1. **Formalized AST & Canonical Source (`SelfHostCompiler.lean`)**: Encodes the exact 10-record, 40-choice, 86-function AST `selfHostCompiler` and its canonical comment-free Fluid Prose emission `selfHostSource := emitProgram (unresolveProgram selfHostCompiler)` (120,049 bytes), proving `selfHostCompiler_wfProse`, `selfHostCompiler_normalize`, `selfHostCompiler_checks`, `selfHostCompiler_wfVM`, and `selfHostSource_parse_check`.
2. **Stage-by-Stage Universal Equivalence**:
   - **Stage 1 Lexer (`SelfHostSoundness.ev_lex_source`)**: For every `src` accepted by `Lexer.lex src = .ok ts`, `lex_source` returns `LexOk (encToks ts)` over full multi-byte UTF-8.
   - **Stage 2 Parser (`SelfHostParser.ev_parse_program`)**: For every `ts` accepted by `Parser.parseTokens ts = .ok ast`, `parse_program` returns `ParseOk (encProg ast)`.
   - **Stage 3 Normalizer & Checker (`SelfHostChecker.ev_normalize_program`, `ev_check_program`)**: For every `ast` accepted by `Checker.checkProgram ast = .ok checked`, `check_program` returns `CheckOk (encProg checked)`.
   - **Stage 4 Code Generator (`SelfHostBackend.ev_emit_program_bc`)**: For every NUL-free checked program `checked`, `emit_program_bc` emits `encodeProgram (compileProgram checked)` verbatim.
   - **Stage 5 Complete Driver (`SelfHostSoundness.ev_main`)**: Composes all four stages from `read_source` through `Say`.
3. **Four Headline Machine-Checked Self-Hosting Theorems (`SelfHostSoundness.lean`)**:
   - **`selfHost_eval_sound` (L2056)**: For every valid FoldProse source `src` (full multi-byte UTF-8) with `parseSource src = .ok ast` and `checkProgram ast = .ok checked`, evaluating `selfHostCompilerNorm` on `src` outputs `[encodeProgram (compileProgram checked)]`.
   - **`selfHost_stage1_vm_sound` (L2092)**: Decoding `stage1BC := encodeProgram (compileProgram selfHostCompilerNorm)` and running it on `SFT-VM` with any valid FoldProse source `src` outputs the exact same `.sftbc` bytecode as Lean's reference compiler.
   - **`selfHost_fixpoint_theorem` (L2132)**: Compiling `selfHostSource` via `Compiler.compileSource` produces `stage1BC`, **and** running decoded `stage1BC` on `SFT-VM` with `selfHostSource` reproduces `[stage1BC]` identically.
   - **`selfHost_fixpoint_iterated` (L2199)**: For sufficient fuel `f0` and **every generation $k \in \mathbb{N}$**, the $k$-th iterated self-compilation `iteratedStageBC f k` equals `Except.ok stage1BC`.

---

## 3. Live 3-Stage Byte-Identical Self-Compilation Fixpoint

```text
                    +-------------------------------------------+
                    |   Lean 4.35.0 Zero-Axiom Core (22 mods)   |
                    |   7,860 decls · 0 axioms · selfHost_fix   |
                    +---------------------+---------------------+
                                          |  one-way host bridge (boot0)
                                          v
    compiler.fp ───────► [ boot0 ] ───────────────► stage1.sftbc
   (3,721 lines)                                    SHA-256: 9337f65e...761
         │                                                │
         │                                         (runs on SFT-VM)
         ├────────────────────────────────────────────────┘
         v
    compiler.fp ───────► [ stage1.sftbc ] ────────► stage2.sftbc
                                                    SHA-256: 9337f65e...761
         │                                                │
         │                                         (runs on SFT-VM)
         ├────────────────────────────────────────────────┘
         v
    compiler.fp ───────► [ stage2.sftbc ] ────────► stage3.sftbc
                                                    SHA-256: 9337f65e...761
```

### Verified Cryptographic Fixpoint Receipt
- **Human-Formatted Source**: `applications/fold_prose/compiler.fp` (`3,721` lines, `148,383` bytes, `10` records, `40` choices, `86` functions, SHA-256 `95c37d8647d963453082250ae597000dc7e9e781e7c2d4b3845cd8d038bd73ea`)
- **Lean Canonical Correspondence**: `SelfHostSoundness.stage1BC` (`91,709` bytes) `+ "\n"` matches on-disk `stage1.sftbc` (`91,710` bytes, `11,215` prefix-free `.sftbc` lines) **byte-for-byte**.
- **`stage1.sftbc` SHA-256**: `9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761`
- **`stage2.sftbc` SHA-256**: `9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761`
- **`stage3.sftbc` SHA-256**: `9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761`

Every digest is cross-checked independently by both the zero-axiom Lean streaming hasher (`SFT.Host.SHA256Streaming.digest`) and macOS `shasum -a 256`.

---

## 4. Complete `boot0` CLI Reference (`fold_prose_lean`)

| Command | Description |
|---|---|
| `fold_prose_lean self-test` | Runs all 5 `SFT.Engine` gates, live-verifies all **520 canonical SHA-256 digests**, tests Fluid Prose round-trip, tests `compileProgram_sound` parity, and verifies all negative controls (including `charFromCountGuarded 55296` surrogate rejection). |
| `fold_prose_lean check <in.fp>` | Parses and statically type/exhaustiveness-checks `<in.fp>`. |
| `fold_prose_lean emit-prose <in.fp>` | Parses `<in.fp>` and emits canonical plain-English Fluid Prose to stdout. |
| `fold_prose_lean compile <in.fp> <out.sftbc>` | Compiles `<in.fp>` to prefix-free `.sftbc` bytecode and prints its SFT SHA-256 digest. |
| `fold_prose_lean eval <in.fp> [--source F] [--input F] [--stdin] [--fuel N]` | Runs `<in.fp>` directly via the big-step Lean reference evaluator (`Semantics.evalProgram`). |
| `fold_prose_lean run <prog.sftbc> [--source F] [--input F] [--stdin] [--fuel N]` | Decodes and runs `<prog.sftbc>` on the fuel-bounded SFT-VM (`VM.runVM`). |
| `fold_prose_lean play <prog.sftbc> [--source F]` | Interactive live console mode (real-time stdin/stdout) for games like `fold_labyrinth.fp`. |
| `fold_prose_lean sha256 <file>` | Computes exact SHA-256 using `SFT.Host.SHA256Streaming.digest`. |

---

## 5. Step-by-Step Reproducibility

### Prerequisites
- Lean 4.35.0 (`leanprover/lean4:v4.35.0` via `elan`)
- Python 3.9+ (standard library only) and POSIX shell (`shasum` or `sha256sum`)
- No Mathlib, no internet access required during build, no external Lean packages (`packages = []`).

### Full Verification Sequence

1. **Compile all 24 pure modules, run full-environment `collectAxioms` audit, and build native `boot0`:**
   ```bash
   ./applications/fold_prose/scripts/build_all.sh
   ```
   Expected final lines:
   ```text
   [AXIOM AUDIT PASS] 24 modules, 8300 declarations, 0 axiom violations
   [NATIVE BUILT] applications/fold_prose/.build/fold_prose_lean
   ```

2. **Run all 7 fixpoint, 1,040 live SHA-256, 3-demo, `emit-prose`, and negative-control checks:**
   ```bash
   ./applications/fold_prose/verify_fixpoint.sh
   ```
   Expected final line:
   ```text
   ALL 7 FOLDPROSE FIXPOINT & PARITY CHECKS PASSED!
   ```

3. **Run All Three Flagship Interactive `ErnosLabs.com` Demos Directly on Self-Hosted `stage2` Bytecode:**
   ```bash
   # Unified demo launcher menu:
   ./applications/fold_prose/demos/play_demos.sh

   # Demo 1: Interactive Welcome & Live SFT Lab
   ./applications/fold_prose/demos/run_hello.sh

   # Demo 2: Fold Labyrinth: Path to the One (4-Chamber Interactive Puzzle Game)
   ./applications/fold_prose/play_game.sh

   # Demo 3: Autonomous SFT Turing Tape & Integrated Halting Resolver
   ./applications/fold_prose/demos/run_tape.sh
   ```
