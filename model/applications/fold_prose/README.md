# FoldProse (`.fp`) — A Zero-Axiom, Self-Hosting Plain-English Programming Language Derived from Smithian Fold Theory

**Author:** Maria Smith · Ernos Labs (ORCID: [0009-0006-4259-6932](https://orcid.org/0009-0006-4259-6932))  
**Correspondence:** [Maria.smith.sftoe@gmail.com](mailto:Maria.smith.sftoe@gmail.com) · **Community:** [SFT Discord](https://discord.gg/QCNkzq6kZC)  
**Toolchain:** Lean 4.35.0 (`packages = []`, zero Mathlib, zero external libraries, zero classical axioms)  
**Zenodo Paper:** [DOI `10.5281/zenodo.25249867`](https://doi.org/10.5281/zenodo.25249867) · [`zenodo.org/records/25249867`](https://zenodo.org/records/25249867)  
**Repositories:** Standalone language repository [`MettaMazza/FoldProse`](https://github.com/MettaMazza/FoldProse) · Parent SFT Lean repository [`MettaMazza/SFT-v4-LEAN-VERIFIED`](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED)

---

## What FoldProse Is

**FoldProse** is a statically typed, self-hosting, self-compiling programming language written in **plain-English Fluid Prose** (`.fp`) whose entire value ontology, type system, reference semantics, prefix-free virtual machine bytecode (`.sftbc`), compiler, codec, and 5-gate admission proof are constructively derived inside **Smithian Fold Theory (SFT v4)** in Lean 4.35.0 with **zero axioms** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`).

Every FoldProse program obeys SFT's foundational mathematical constraints by construction:

- **No semantic zero (`SFT-ROOT-THERE-IS-NO-NOTHING`)**: `Count` is strictly positive ($n \ge 1$). Zero literals (`0`), leading-zero literals, `0`-based indexing, and self-subtraction producing zero are rejected at lex/type/runtime boundaries.
- **No floating-point numbers and no signed negatives**: Exact fractions live in reduced SFT `Part` ($0 < p/q \le 1$, $\gcd(p,q)=1$) and `Ratio` ($p/q > 0$, $\gcd(p,q)=1$). Orientation and exact cancellation live in `FoldScalar` (`forward r`, `counter r`, `empty_one`).
- **Native Fold mathematics**: Exact 2-fibre Fold ($F(x) = 2x$ for $x \le 1/2$, $2x-1$ for $x > 1/2$), lower/upper preimages ($x/2$ and $(x+1)/2$), Riemann mirror ($1 - x$ on proper parts), guarded `take`, and exact SFT rational arithmetic (e.g., $\alpha^{-1} = 503846395469 / 3676744786$) are first-class primitives.
- **Unambiguous plain-English Fluid Prose**: Zero colons, zero indentation sensitivity, explicit `Done.` block closures, possessive field access (`fibres's lower`), and exhaustive algebraic `Check`/`When` pattern matching.
- **Prefix-free SFT-VM bytecode (`.sftbc`)**: Grounded in `SFT.InformationScience.CompressionPrefix` with proved prefix-free codebook (`opcodeCodebookPrefixFree`), unique stream parsing (`opcodeStreamUniqueParse`), zero semantic `0` numerals anywhere on the wire (`EMPTY` vs `N <pos>`, `PB T`/`PB F`), and a universal zero-axiom codec round-trip proof (`decodeLines_encodeLines_universal`).
- **3-Stage Byte-Identical Self-Hosting Fixpoint**: A 3,610-line Fluid Prose compiler (`compiler.fp`, 141,871 bytes) compiles itself through `boot0` $\to$ `stage1.sftbc` $\to$ `stage2.sftbc` $\to$ `stage3.sftbc` with byte-identical SHA-256 across all three stages (`12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23`, 88,026 bytes / 10,868 lines).

---

## Epistemic Scope (Honest Scientific Boundaries)

FoldProse establishes a **constructive computational proof of SFT's mathematical consistency and algorithmic completeness**: starting solely from `SFT-ROOT-THERE-IS-NO-NOTHING` with zero classical axioms, zero floats, zero semantic zero, and zero signed integers, SFT's exact carriers and operations are rich enough to express, type-check, universally verify, and self-host a Turing-complete plain-English programming language, its compiler, and interactive programs.

Separately, **empirical physical reality** in SFT is tested by independent experimental measurement comparisons (such as CODATA 2022 constants in the main SFT-V4 ledger, DOI `10.5281/zenodo.25120662`)—never by building a compiler alone.

At the implementation boundary, two trust boundaries are explicitly documented rather than hidden:
1. **Host OS / Native Link Boundary**: The 14 pure formalization modules (`2,794` declarations) depend on zero axioms; `SFT/Applications/FoldProse/Main.lean` provides host `IO` file/console glue and links via Lean 4.35.0's `leanc` into the native ARM64 `boot0` executable.
2. **Self-Hosted Compiler Verification**: `boot0` (the Lean compiler) is universally proved sound (`Soundness.compileProgram_sound`) and universally codec-invertible (`CodecSoundness.decodeLines_encodeLines_universal`). Equivalence of the 3,610-line Fluid Prose `compiler.fp` to `boot0` is established cryptographically and differentially across the 3-stage self-compilation fixpoint (`stage1 == stage2 == stage3`) and all positive/negative test suites, rather than by a formal Lean proof over the 3,610-line `.fp` source string itself.

---

## Verification Summary (Verified Facts)

| Check | Verified Result |
|---|---|
| Lean 4.35.0 full-environment axiom audit (`collectAxioms`) | **14 pure modules, 2,794 declarations, 0 axiom violations, 0 warnings** |
| Universal compiler soundness (`Soundness.compileProgram_sound`) | $\forall\, p\;\text{fuel}\;\text{io},\;\text{runVM}(\text{compileProgram}\,p)\,\text{fuel}\,\text{io} = \text{evalProgram}\,p\,\text{fuel}\,\text{io}$ |
| Universal bytecode codec (`CodecSoundness.decodeLines_encodeLines_universal`) | $\forall\, p,\;\text{WellFormedVMProgram}\,p \to \text{decodeLines}(\text{encodeLines}\,p) = \text{.ok}\,p$ |
| End-to-end compile–encode–decode–run (`CodecSoundness.compile_encode_decode_run_sound`) | Proved universally with 0 axioms |
| Unicode surrogate / NUL guard (`Values.charFromCountGuarded_never_nul`) | Surrogates (`55296..57343`) and `> 0x10FFFF` rejected; never returns NUL |
| 5-Gate `SFT.Engine` admission (`Admission.allFiveGatesPass_true`) | 7 admitted `COVERAGE.json` claims, $2^8 = 256$ candidates, 1 unique survivor (`FP-CAND-00`), **all 520 real SHA-256 digests live-verified** |
| 3-Stage self-hosting fixpoint (`stage1 == stage2 == stage3`) | `sha256:12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23` (88,026 bytes, 10,868 lines) |
| Demo 1: `hello_world.fp` (`eval == boot0 == stage2`) | `sha256:6a8970aef00d244be9cf232c6fc191b5837d945ad056988c944ee74ef6da687f` |
| Demo 2: `fold_labyrinth.fp` (`eval == boot0 == stage2` + live `play`) | `sha256:5e22adc6217af5f9d00c0f6d7c7c7becdb8f98e0f3b73149e84bb2a0eed52e3a` |
| Physics & AST parity suite: `pos_sft_physics.fp` | `sha256:640d9173e77caede6b6ff9f060400df3add90716a94992da2a393f126a4e535a` |
| Negative controls (`neg_zero`, `neg_negative`, `neg_float`, `neg_nonexhaustive`) | All 4 rejected identically by both `boot0` and `stage2` |

---

## Quickstart

### 1. Build, Zero-Axiom Audit, and Link `boot0` (Lean 4.35.0)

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

*(In the standalone `MettaMazza/FoldProse` repository, run `./scripts/build_all.sh`.)*

### 2. Reproduce All 7 Verification Checks (Including 3-Stage Fixpoint & 520 Live SHA-256 Checks)

```bash
./applications/fold_prose/verify_fixpoint.sh
```

### 3. Run the Flagship Demos

```bash
# Demo 1: Hello World & live SFT mathematics (on self-hosted stage2 bytecode)
./applications/fold_prose/demos/run_hello.sh

# Demo 2: Play "Fold Labyrinth: Path to the One" interactively (on stage2 bytecode)
./applications/fold_prose/play_game.sh
```

---

## Documentation Index

- [**Zenodo Paper (`10.5281/zenodo.25249867`)**](https://doi.org/10.5281/zenodo.25249867) — Complete 12-page peer-review-ready paper (`SFT_PAPER.pdf`), source correspondence, QA receipt, and reproducible source/evidence archive.
- [**Language Specification (`docs/LANGUAGE_SPEC.md`)**](docs/LANGUAGE_SPEC.md) — Complete FoldProse (`.fp`) lexical grammar, Fluid Prose BNF syntax, SFT type system, all 24 unary and 25 binary operators, guarded failure rules, and annotated examples.
- [**Formal Proofs & Zero-Axiom Audit (`docs/PROOFS_AND_AUDIT.md`)**](docs/PROOFS_AND_AUDIT.md) — Complete 14-module Lean 4.35.0 proof architecture, zero-axiom methodology, theorem-by-theorem reference with exact line numbers, 5-gate `SFT.Engine` 256-candidate forcing, and honest boundaries.
- [**Bytecode & SFT-VM Architecture (`docs/BYTECODE_AND_VM.md`)**](docs/BYTECODE_AND_VM.md) — Prefix-free 34-tag codebook (`CompressionPrefix`), `.sftbc` wire format with zero semantic `0`, 25-instruction stack machine specification, and universal codec round-trip proof (`CodecSoundness.lean`).
- [**Self-Hosting & Reproducibility Guide (`docs/SELF_HOSTING_AND_REPRODUCIBILITY.md`)**](docs/SELF_HOSTING_AND_REPRODUCIBILITY.md) — Architecture of the 3,610-line Fluid Prose `compiler.fp`, 3-stage bootstrap fixpoint, CLI command reference, and step-by-step reproduction instructions.
- [**Verification Receipt (`VERIFICATION_SUMMARY.txt`)**](VERIFICATION_SUMMARY.txt) — Machine-checked hashes, declaration counts, and fixpoint receipt.
- [**Master Plan (`PLAN.txt`)**](PLAN.txt) — Original architectural specification from first principles.

---

## Sample FoldProse Program (`demos/hello_world.fp`)

```text
A FibrePair has lower as Part, upper as Part.

To find_fibres with target as Part returning FibrePair.
  Let lo be lower_preimage of target.
  Let hi be upper_preimage of target.
  Give back a new FibrePair with lower lo, upper hi.
Done.

To main returning Count.
  Let half be part 1 over 2.
  Let fibres be call find_fibres with half.
  Say ("Lower Fold preimage: " joined_with (show (fibres's lower))).
  Say ("Upper Fold preimage: " joined_with (show (fibres's upper))).
  Say ("Fold of 1/4:         " joined_with (show (fold of (fibres's lower)))).
  Say ("Riemann mirror 1/4:  " joined_with (show (mirror of (fibres's lower)))).
  Let alpha_inv be ratio 503846395469 over 3676744786.
  Say ("Exact SFT alpha^-1:  " joined_with (show alpha_inv)).
  Give back 1.
Done.
```
