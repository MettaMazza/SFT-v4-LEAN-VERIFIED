# Self-Hosting Bootstrap, 3-Stage Fixpoint & Reproducibility Guide

---

## 1. Architecture of the Self-Hosted Compiler (`compiler.fp`)

`applications/fold_prose/compiler.fp` is a **3,610-line (141,871-byte)** complete FoldProse compiler written 100% in plain-English Fluid Prose—with **zero semantic `0` literals, zero negative signs, zero floats, and zero colons**.

It mirrors every phase of the verified Lean 4.35.0 `boot0` compiler inside FoldProse itself:
1. **Fluid Prose Lexer**: 1-based byte/character scanner over `read_source`, rejecting `0`, leading-zero literals, negative signs, floats, and invalid punctuation while lexing words, positive counts, escaped text, `.`, `,`, `(`, `)`, and `'s`.
2. **Recursive-Descent Parser**: Parses `Record` (`A ... has ...`), `Choice` (`A ... can be ...`), and `To ... returning ... Done.` declarations, all 7 statement forms, all 24 unary operators, all 25 binary operators, `list_set`, `text_slice`, records, choices, calls, and `'s` field projections into algebraic `Choice`/`Record` AST values.
3. **Static Type & Exhaustiveness Checker**: Verifies variable bindings, operator typing, record field types, exhaustive `Check`/`When` arms with matching payload arities, and guaranteed return paths.
4. **Structured SFT-VM Code Generator & Canonical `.sftbc` Emitter**: Emits the exact prefix-free `.sftbc` bytecode stream (`SFTBC 1 ... HALT`) with `EMPTY`/`N <pos>` arities and escaped `PT "..."` literals via balanced `text_join`.

---

## 2. The 3-Stage Byte-Identical Self-Compilation Fixpoint

```text
                    +-------------------------------------------+
                    |   Lean 4.35.0 Zero-Axiom Core (14 mods)   |
                    |   2,794 decls · 0 axioms · compile_sound  |
                    +---------------------+---------------------+
                                          |  native link (boot0)
                                          v
    compiler.fp ───────► [ boot0 ] ───────────────► stage1.sftbc
   (3,610 lines)                                    SHA-256: 12ee20bc...e23
         │                                                │
         │                                         (runs on SFT-VM)
         ├────────────────────────────────────────────────┘
         v
    compiler.fp ───────► [ stage1.sftbc ] ────────► stage2.sftbc
                                                    SHA-256: 12ee20bc...e23
         │                                                │
         │                                         (runs on SFT-VM)
         ├────────────────────────────────────────────────┘
         v
    compiler.fp ───────► [ stage2.sftbc ] ────────► stage3.sftbc
                                                    SHA-256: 12ee20bc...e23
```

### Verified Cryptographic Fixpoint Receipt
- **Source**: `compiler.fp` (`3,610` lines, `141,871` bytes, SHA-256 `d534d48c419df38915b2ff4876425c736feef40069046c0e29786388bc811ce5`)
- **Compiled Bytecode Size**: `88,026` bytes, `10,868` prefix-free `.sftbc` lines
- **`stage1.sftbc` SHA-256**: `12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23`
- **`stage2.sftbc` SHA-256**: `12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23`
- **`stage3.sftbc` SHA-256**: `12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23`

Every digest is cross-checked independently by both the zero-axiom Lean streaming hasher (`SFT.Host.SHA256Streaming.digest`) and macOS `shasum -a 256`.

---

## 3. Complete `boot0` CLI Reference (`fold_prose_lean`)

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

## 4. Step-by-Step Reproducibility

### Prerequisites
- Lean 4.35.0 (`leanprover/lean4:v4.35.0` via `elan`)
- Python 3.9+ (standard library only) and POSIX shell (`shasum` or `sha256sum`)
- No Mathlib, no internet access required during build, no external Lean packages (`packages = []`).

### Full Verification Sequence

1. **Compile all 14 pure modules, run full-environment `collectAxioms` audit, and build native `boot0`:**
   ```bash
   python3 -B applications/fold_prose/build.py \
     SFT.Applications.FoldProse.Values SFT.Applications.FoldProse.Types \
     SFT.Applications.FoldProse.Syntax SFT.Applications.FoldProse.Lexer \
     SFT.Applications.FoldProse.Parser SFT.Applications.FoldProse.EmitProse \
     SFT.Applications.FoldProse.Checker SFT.Applications.FoldProse.Semantics \
     SFT.Applications.FoldProse.Bytecode SFT.Applications.FoldProse.VM \
     SFT.Applications.FoldProse.Compiler SFT.Applications.FoldProse.Soundness \
     SFT.Applications.FoldProse.CodecSoundness SFT.Applications.FoldProse.Admission \
     --native SFT.Applications.FoldProse.Main \
     --out applications/fold_prose/.build/fold_prose_lean
   ```
   Expected final lines:
   ```text
   [AXIOM AUDIT PASS] 14 modules, 2794 declarations, 0 axiom violations
   [NATIVE BUILT] applications/fold_prose/.build/fold_prose_lean
   ```

2. **Run all 7 fixpoint, SHA-256, demo, `emit-prose`, and negative-control checks:**
   ```bash
   ./applications/fold_prose/verify_fixpoint.sh
   ```
   Expected final line:
   ```text
   ALL 7 FOLDPROSE FIXPOINT & PARITY CHECKS PASSED!
   ```

3. **Run the Flagship Demos Directly on Self-Hosted `stage2` Bytecode:**
   ```bash
   # Demo 1: Hello World & live SFT mathematics
   ./applications/fold_prose/demos/run_hello.sh

   # Demo 2: Interactive SFT Puzzle Game (Fold Labyrinth: Path to the One)
   ./applications/fold_prose/play_game.sh

   # Or replay the par-optimal playthrough non-interactively:
   ./applications/fold_prose/play_game.sh < applications/fold_prose/demos/labyrinth_playthrough.txt
   ```
