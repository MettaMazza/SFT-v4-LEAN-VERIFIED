# FoldProse: A Zero-Axiom, Self-Hosting Plain-English Programming Language as a Constructive Computational Proof of Smithian Fold Theory

**Maria Smith** · Ernos Labs (ORCID: [0009-0006-4259-6932](https://orcid.org/0009-0006-4259-6932))  
Version 1.0 · 15 December 2026 · Claim ID: `SFT-COMP-FOLDPROSE-001`  
Correspondence: [Maria.smith.sftoe@gmail.com](mailto:Maria.smith.sftoe@gmail.com) · SFT Discord: [discord.gg/QCNkzq6kZC](https://discord.gg/QCNkzq6kZC)  
Standalone Repository: [github.com/MettaMazza/FoldProse](https://github.com/MettaMazza/FoldProse) · Parent SFT Lean Repository: [github.com/MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED)  
DOI: `PENDING_ZENODO_DOI`

## Abstract

We present **FoldProse** (`.fp`), a statically typed, plain-English, self-hosting, self-compiling programming language whose value ontology, type system, big-step reference semantics, prefix-free virtual machine bytecode (`.sftbc`), compiler, codec, and five-gate admission proof are constructively derived inside **Smithian Fold Theory (SFT v4)** in Lean 4.35.0 with **zero classical axioms** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`) and **zero external libraries**. Every FoldProse program obeys SFT's foundational constraints by construction: strictly positive `Count` (\(n \ge 1\)), exact reduced `Part` (\(0 < p/q \le 1\)) and `Ratio` (\(p/q > 0\)), oriented `FoldScalar` cancellation (`forward`, `counter`, `empty_one`), 1-based indexing, exhaustive algebraic `Check`/`When` matching, guarded Unicode scalar conversion prohibiting silent NUL fallback, and strict rejection of semantic zero, signed negative numerals, and floating-point literals. Across **14 pure Lean modules** totaling **11,065 lines** and **2,794 kernel-audited declarations** with **0 axiom violations**, we prove: (1) universal compiler soundness (`compileProgram_sound`), establishing \(\mathrm{runVM}(\mathrm{compileProgram}\;p)\;\mathrm{fuel}\;\mathrm{io} = \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}\) for every program, fuel bound, and I/O state; (2) prefix-free unique decodability of the 34-tag opcode codebook via `SFT.InformationScience.CompressionPrefix`; (3) universal bytecode codec round-trip (`decodeLines_encodeLines_universal`) and end-to-end compile–encode–decode–run soundness (`compile_encode_decode_run_sound`) for every well-formed program; (4) universal absence of NUL fallback in `char_from_code` (`charFromCountGuarded_never_nul`); and (5) all five `SFT.Engine` admission gates bound to 7 admitted SFT-V4 `COVERAGE.json` claims over a \(2^8 = 256\)-candidate Cartesian grammar with one unique survivor (`FP-CAND-00`) and all **520 real canonical SHA-256 digests** verified live. A 3,610-line compiler written entirely in plain-English FoldProse (`compiler.fp`) compiles itself across three stages (`boot0` \(\to\) `stage1` \(\to\) `stage2` \(\to\) `stage3`) to a byte-identical **88,026-byte** fixpoint (`sha256:12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23`), and executes interactive demonstrations including exact SFT mathematics and a playable three-chamber Fold puzzle game with exact three-way parity. We carefully delineate the epistemic scope: FoldProse provides a constructive computational proof of SFT's internal mathematical consistency and algorithmic completeness, complementing—never replacing—independent empirical measurement comparisons (such as CODATA 2022) for testing physical reality.

**Keywords:** Smithian Fold Theory; FoldProse; Lean 4; zero-axiom formalization; verified compiler; self-hosting compiler; three-stage bootstrap fixpoint; prefix-free bytecode; plain-English programming language; constructive mathematics.

---

## 1. Introduction and Epistemic Scope

Smithian Fold Theory (SFT) builds mathematical physics and information science from a single operational root (`SFT-ROOT-THERE-IS-NO-NOTHING`) using strictly positive counts, exact reduced fractions through structural One, oriented cancellation scalars, and zero classical axioms [1, 2]. A natural scientific question follows: *is a zero-axiom mathematical substrate stripped of semantic zero, signed negative numerals, floating-point approximations, `propext`, `Classical.choice`, and `Quot.sound` genuinely rich enough to support universal computation, compiler verification, and full self-hosting without hidden escapes?*

This paper answers that question constructively by building, proving, and bootstrapping **FoldProse** (`.fp`)—a complete, readable, plain-English programming language derived strictly inside SFT v4 in Lean 4.35.0.

### 1.1 Two Distinct Pillars of Validation

We maintain a strict separation between two complementary forms of scientific evidence:

1. **Empirical Physical Reality (Independent Measurements).** Whether SFT's derived constants match physical reality is tested strictly against independent experimental observations, such as CODATA 2022 intervals for the inverse fine-structure constant \(\alpha^{-1} = 503846395469 / 3676744786\) and the wider 2,781-entry SFT-V4 ledger [1, 2]. Building a programming language does not establish empirical physics.
2. **Constructive Computational Proof (Formal Consistency and Expressivity).** FoldProse establishes constructively—inside Lean 4's kernel with an empty axiom dependency list—that SFT's restricted mathematical ontology is internally consistent, algorithmically universal, capable of hosting a formally verified compiler and prefix-free virtual machine, and capable of self-compiling a 3,610-line compiler written solely in plain-English SFT prose to a byte-identical three-stage fixpoint.

### 1.2 Headline Verified Results

| Verification Artifact | Verified Metric / Outcome |
|---|---|
| Pure Lean 4.35.0 core (`Values` .. `Admission`) | **14 modules · 11,065 lines · 2,794 declarations · 0 axiom violations · 0 warnings** |
| Transitive Lean closure (no Mathlib, `packages = []`) | **100 modules** (15 FoldProse + 85 core SFT modules, 597.5 KiB) |
| Universal compiler soundness (`compileProgram_sound`) | \(\forall\, p, \mathrm{fuel}, \mathrm{io}:\;\mathrm{runVM}(\mathrm{compileProgram}\;p)\;\mathrm{fuel}\;\mathrm{io} = \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}\) |
| Universal bytecode codec (`decodeLines_encodeLines_universal`) | \(\forall\, p:\;\mathrm{WellFormedVMProgram}\;p \implies \mathrm{decodeLines}(\mathrm{encodeLines}\;p) = \mathrm{Except.ok}\;p\) |
| End-to-end execution (`compile_encode_decode_run_sound`) | Compile \(\to\) encode \(\to\) decode \(\to\) runVM \(=\) `evalProgram` (0 axioms) |
| Unicode scalar guard (`charFromCountGuarded_never_nul`) | Rejects surrogates (`55296..57343`) and `> 0x10FFFF`; never yields NUL |
| Five-gate `SFT.Engine` admission (`allFiveGatesPass_true`) | 7 admitted `COVERAGE.json` claims · \(2^8 = 256\) candidates · 1 unique survivor (`FP-CAND-00`) · **all 520 real SHA-256 digests live-verified** |
| Self-hosted Fluid Prose compiler (`compiler.fp`) | 3,610 lines · 141,871 bytes · 0 forbidden `0` or negative literals |
| 3-stage fixpoint (`stage1 == stage2 == stage3`) | `sha256:12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23` (88,026 bytes, 10,868 lines) |
| Flagship demos & negative controls (`verify_fixpoint.sh`) | **7/7 checks pass** (`eval == boot0 == stage2` byte-identical parity) |

---

## 2. SFT Ontological Foundation and Value Carriers

Every runtime value in FoldProse (`SFT.Applications.FoldProse.Values`) is constructed directly over SFT v4's core foundation modules with no IEEE-754 floats, no signed integer types, and no semantic zero scalar.

### 2.1 Strictly Positive Counts, Exact Parts, Ratios, and Oriented Scalars

1. **Strictly Positive Counts (`Count`).** Defined as the dependent pair \(\{n : \mathbb{N} \mid 0 < n\}\). Zero construction fails by `mkCount_zero_rejected : mkCount? 0 = none`, while `mkCount_pos_accepted` witnesses every \(n > 0\). Count subtraction `countSubGuarded a b` succeeds only when \(b < a\) (`countSubGuarded_self_rejected`, `countSubGuarded_strict_ok`). Integer division `quotient_by` succeeds only when \(a \ge b\), and remainder uses SFT's **held remainder** in \(\{1, \dots, b\}\):
\[
\mathrm{heldRem}(a, b) = \begin{cases} b, & b \mid a,\\ a \bmod b, & b \nmid a, \end{cases}
\qquad 1 \le \mathrm{heldRem}(a, b) \le b,
\]
proved in `countHeldRem_le`.

2. **Exact Reduced Parts (`Part`) and Fold Dynamics.** Imported directly from `SFT.Foundation.ExactPartCarrier.Part`, representing reduced positive rationals \(p/q\) with \(0 < p \le q\) and \(\gcd(p, q) = 1\). The canonical SFT Fold operator and its two exact preimage fibres act as primitive FoldProse operations:
\[
F(x) = \begin{cases} 2x, & 0 < x \le \tfrac{1}{2},\\ 2x - 1, & \tfrac{1}{2} < x \le 1, \end{cases}
\qquad
\pi_{\mathrm{lo}}(x) = \frac{x}{2},
\qquad
\pi_{\mathrm{hi}}(x) = \frac{x + 1}{2}.
\]
`Values.partFoldPreimagesExact` proves universally that for every `Part` \(p\),
\[
F(\pi_{\mathrm{lo}}(p)) = p \quad\text{and}\quad F(\pi_{\mathrm{hi}}(p)) = p.
\]
The Riemann mirror operator (`mirror of x`) computes \(1 - x\) on proper parts (\(x < 1\)) via `SFT.Mathematics.RiemannMirror` and rejects structural One (`1/1`) rather than emitting zero. Guarded `take sub from whole` computes \(\mathrm{whole} - \mathrm{sub}\) only when \(\mathrm{sub} < \mathrm{whole}\).

3. **Exact Positive Ratios (`Ratio`) and Oriented `FoldScalar`.** Unbounded positive rationals live in `SFT.Foundation.ExactOperations.PositiveFraction` (\(p, q > 0\), \(\gcd(p, q) = 1\)), enabling exact arithmetic on physical constants such as \(\alpha^{-1} = 503846395469 / 3676744786\). Signed magnitude is replaced by `SFT.Mathematics.FoldScalar.FoldScalar` with constructors `forward r`, `counter r`, and exact cancellation `empty_one`. `Values.scalarCancelSelf` proves universally:
\[
\forall\, r : \mathrm{PositiveFraction},\quad \mathrm{scalarAdd}(\mathrm{forward}\;r,\;\mathrm{counter}\;r) = \mathrm{empty\_one}.
\]

4. **Guarded Unicode Scalar Conversion (`charFromCountGuarded`).** Standard Lean `Char.ofNat` silently maps invalid surrogate code points (`55296..57343`) and out-of-range code points (`> 0x10FFFF`) to NUL (`0`), which would violate SFT's prohibition on synthesizing zero. FoldProse replaces raw `Char.ofNat` in `Semantics.lean` with `Values.charFromCountGuarded` and proves three zero-axiom theorems: `charFromCountGuarded_surrogate_rejected`, `charFromCountGuarded_beyond_max_rejected`, and the universal theorem:
\[
\forall\, (c : \mathrm{Count})\,(s : \mathrm{String}),\; \mathrm{charFromCountGuarded}\;c = \mathrm{Except.ok}\;s \implies \exists\, \chi,\; s = \mathrm{String.ofList}\;[\chi] \land \chi.\mathrm{val.toNat} = c.\mathrm{val} \land 0 < \chi.\mathrm{val.toNat}.
\]

### 2.2 Complete FoldProse Type System

| FoldProse Type | Lean Representation | Runtime Carrier | Indexing / Invariant |
|---|---|---|---|
| `Count` | `FType.tCount` | `Values.Count` | Strictly positive \(n \ge 1\) |
| `Part` | `FType.tPart` | `ExactPartCarrier.Part` | Reduced \(0 < p/q \le 1\) |
| `Ratio` | `FType.tRatio` | `ExactOperations.PositiveFraction` | Reduced \(p/q > 0\) |
| `Scalar` | `FType.tScalar` | `FoldScalar.FoldScalar` | `forward r` / `counter r` / `empty_one` |
| `Bool` | `FType.tBool` | `Bool` | `true` / `false` |
| `Text` | `FType.tText` | `String` | 1-based character indexing |
| `List of T` | `FType.tList T` | `List SFTVal` | Homogeneous, 1-based indexing |
| Record `R` | `FType.tRecord R` | `vRecord R fields` | Declared via `A R has ... .` |
| Choice `C` | `FType.tChoice C` | `vChoice C V args` | Algebraic sum, exhaustive `Check` |

---

## 3. Plain-English Fluid Prose Grammar and Static Checking

FoldProse adopts **plain-English Fluid Prose** inspired by natural-language programming while enforcing strict formal unambiguity: zero colons (`:`), zero indentation sensitivity, period-terminated sentences (`.`), and explicit `Done.` block closures.

### 3.1 Lexical Exclusion of Forbidden Forms (`Lexer.lean`)

The tokenizer enforces SFT's numerical boundaries at the character level before parsing begins. Four zero-axiom theorems verify lexical behavior:
- `Lexer.zeroLiteralRejected`: `lex "Let x be 0."` returns `.error`.
- `Lexer.negativeLiteralRejected`: `lex "Let x be -5."` returns `.error`.
- `Lexer.floatLiteralRejected`: `lex "Let x be 3.14."` returns `.error`.
- `Lexer.positiveCountAccepted` & `Lexer.possessiveLexed`: positive numerals and possessive `'s` field selectors lex cleanly.

### 3.2 Concrete Syntax, Operators, and Canonical Round-Trip

Top-level declarations define records (`A FibrePair has lower as Part, upper as Part.`), algebraic choices (`A MoveCmd can be CmdFold, or CmdUnknown with raw as Text.`), and typed functions (`To find_fibres with target as Part returning FibrePair. ... Done.`). Statements cover `Let ... be ... .`, `Set ... to ... .`, `Say ... .`, `Give back ... .`, `If ... Otherwise. ... Done.`, `While ... Done.`, and `Check ... When ... Done.`.

The expression grammar provides **24 unary operators** (`not`, `fold of`, `lower_preimage of`, `upper_preimage of`, `mirror of`, `is_proper of`, `part_num of`, `part_den of`, `part_to_ratio of`, `ratio_num of`, `ratio_den of`, `reciprocal of`, `forward`, `counter`, `negate of`, `is_empty_one of`, `show`, `text_empty of`, `list_empty of`, `char_from_code`, `list_head of`, `list_tail of`, `list_reverse of`, `text_join of`), **25 binary operators** (`plus`, `minus`, `times`, `divided_by`, `quotient_by`, `held_remainder_by`, `is_multiple_of`, `take ... from`, `make_part ... over`, `make_ratio ... over`, `equals`, `differs_from`, `is_below`, `is_above`, `is_at_most`, `is_at_least`, `and_also`, `or_else`, `joined_with`, `text_has ... at`, `char_code of ... at`, `list_has ... at`, `item ... of`, `list_push ... with`, `list_prepend ... with`), ternary `list_set` and `text_slice`, record/choice construction, possessive `'s` field access, function calls, `read_line`, and `read_source`.

`Checker.lean` statically enforces well-typed expressions, homogeneous lists, valid record fields, **exhaustive `Check` arms** (`nonExhaustiveCheckRejected`), rejection of ill-typed operations (`illTypedProgramRejected`), and guaranteed return paths (`missingReturnRejected`). `EmitProse.lean` renders any AST back into canonical Fluid Prose with verified round-trip witnesses (`sampleHelloRoundTrip`, `sampleFoldRoundTrip`) and live end-to-end round-trip verification in `verify_fixpoint.sh`.

---

## 4. Prefix-Free SFT-VM Bytecode and Virtual Machine

FoldProse compiles to `.sftbc`, a structured stack-machine bytecode grounded directly in `SFT.InformationScience.CompressionPrefix` (`Bytecode.lean`, `VM.lean`).

### 4.1 Prefix-Free 34-Tag Codebook and Zero-Free Wire Format

All 25 instruction opcodes (`PC`, `PP`, `PR`, `PE`, `PB`, `PT`, `PL`, `LV`, `UO`, `BO`, `LS`, `TS`, `MR`, `GF`, `MC`, `CL`, `RL`, `RS`, `LT`, `ST`, `SY`, `RT`, `IF`, `WH`, `CK`) and 9 structural delimiters (`FN`, `P`, `F`, `ARM`, `B`, `DO`, `ELSE`, `END`, `HALT`) form `Bytecode.opcodeCodebook`. Two zero-axiom theorems prove prefix-freeness and unique stream parsing:
- `Bytecode.opcodeCodebookPrefixFree`: `prefixFree opcodeCodebook = true`.
- `Bytecode.opcodeStreamUniqueParse`: instantiates `CompressionPrefix.uniqueParse`, proving that for any two opcode word streams `left` and `right` drawn from `opcodeCodebook`, \(\mathrm{concatenate}(\mathrm{left}) = \mathrm{concatenate}(\mathrm{right}) \implies \mathrm{left} = \mathrm{right}\).

No numeral `0` appears anywhere in canonical `.sftbc` files: positive counts serialize as `[1-9][0-9]*`; zero arities serialize as `EMPTY` and positive arities \(k \ge 1\) as `N <k>`; booleans serialize as `PB T` and `PB F`; string literals serialize as `PT "<escaped>"` with `\n`, `\t`, `\r`, `\"`, `\\`; and all 24 unary and 25 binary tags have proved round-trip theorems (`unOpTag_roundtrip`, `binOpTag_roundtrip`). Control flow uses tree-structured `IF ... ELSE ... END`, `WH ... DO ... END`, and `CK ... ARM ... DO ... END ... END` blocks rather than raw jump offsets.

---

## 5. Zero-Axiom Formalization Architecture and Universal Proofs

### 5.1 Complete 14-Module Zero-Axiom Audit

Every pure FoldProse module is audited via Lean's `Lean.collectAxioms` across the full environment (`applications/fold_prose/build.py`, receipt `audit_summary.json`):

| Layer | Module (`SFT.Applications.FoldProse.*`) | Lines | Decls | Axiom Violations | Primary Theorems |
|---|---|---:|---:|---:|---|
| 1 | `Values` | 585 | 247 | 0 | `mkCount_zero_rejected`, `partFoldPreimagesExact`, `scalarCancelSelf`, `charFromCountGuarded_never_nul` |
| 2 | `Types` | 203 | 150 | 0 | `ftypeBeq_refl`, manual `.inj` lemmas |
| 3 | `Syntax` | 134 | 386 | 0 | AST constructors (`UnOp`, `BinOp`, `Expr`, `Stmt`, `Program`) |
| 4 | `Lexer` | 201 | 82 | 0 | `zeroLiteralRejected`, `negativeLiteralRejected`, `floatLiteralRejected` |
| 5 | `Parser` | 1,052 | 147 | 0 | Unambiguous Fluid Prose recursive-descent parser |
| 6 | `EmitProse` | 239 | 54 | 0 | `sampleHelloRoundTrip`, `sampleFoldRoundTrip` |
| 7 | `Checker` | 1,066 | 193 | 0 | `illTypedProgramRejected`, `nonExhaustiveCheckRejected`, `missingReturnRejected` |
| 8 | `Semantics` | 1,246 | 165 | 0 | Fuel-bounded big-step reference evaluator `evalProgram` |
| 9 | `Bytecode` | 793 | 308 | 0 | `opcodeCodebookPrefixFree`, `opcodeStreamUniqueParse`, `unOpTag_roundtrip`, `binOpTag_roundtrip` |
| 10 | `VM` | 279 | 74 | 0 | Fuel-bounded stack-machine `runVM` / `execInstrs` |
| 11 | `Compiler` | 94 | 37 | 0 | Structured AST-to-SFT-VM `compileProgram` |
| 12a | `Soundness` | 779 | 322 | 0 | `compileExpr_sound`, `compileStmt_sound`, `fuel_sound`, **`compileProgram_sound`** |
| 12b | `CodecSoundness` | 3,037 | 403 | 0 | `parsePosCountText_natToText`, `parsePTLine_encodeEscapedText`, **`decodeLines_encodeLines_universal`**, **`compile_encode_decode_run_sound`** |
| 13 | `Admission` | 1,357 | 226 | 0 | `gate1`..`gate5`, `unique_survivor_is_foldprose`, `allFiveGatesPass_true`, `verifyAll520CanonicalHashes` |
| **Total** | **14 Pure Audited Modules** | **11,065** | **2,794** | **0** | **0 `propext` · 0 `Classical.choice` · 0 `Quot.sound` · 0 `ofReduceBool`** |

To preserve an empty axiom list in Lean 4.35.0, every `structure`/`inductive` sets `genInjectivity false` (suppressing `propext`-based `.injEq`); `UInt8` comparisons use `.toNat` (avoiding `UInt8.instBEq`'s classical axioms); nested list patterns are avoided; `funext` is eliminated via pointwise `CallMatch`; recursive definitions are stepped by definitional `rfl` lemmas rather than `unfold` (which can emit `Quot.sound` `.eq_def` theorems); and arithmetic proofs use SFT's constructive `FractionReduction.remainderQuotient` and zero-axiom `Nat.sub` lemmas.

### 5.2 Theorem 5.1: Universal Compiler Soundness (`Soundness.lean`)

**Theorem (`Soundness.compileProgram_sound`, L726).** *For every FoldProse `Program` \(p\), call-depth bound \(\mathrm{fuel} : \mathbb{N}\), and `IOState` \(\mathrm{io}\),*
\[
\mathrm{runVM}(\mathrm{compileProgram}\;p)\;\mathrm{fuel}\;\mathrm{io} = \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}.
\]

*Proof structure.* We first prove instruction-list composition (`execInstrs_append`, `execInstrs_single`) and stack-frame popping (`popN_push_loop`, `popN_append_rev`). Given any two call handlers `evalCall` and `vmCall` satisfying pointwise `CallMatch evalCall vmCall`, structural induction proves `compileExpr_sound` (preserving stack prefix, environment, and `IOState` identically across both `.ok` and `.error` outcomes), `compileFieldExprs_sound`, `compileExprList_sound`, `compileStmt_sound`, `compileStmts_sound`, and `compileCheckArms_sound` (including `While` loop induction on loop fuel). Finally, `fuel_sound` performs outer induction on call-depth `fuel` using `lookupVMFn_map_compileFn`, yielding `compileProgram_sound` with zero axioms.

### 5.3 Theorem 5.2 & Corollary 5.3: Universal Bytecode Codec Round-Trip (`CodecSoundness.lean`)

Define `WellFormedVMProgram p` to hold when every function, parameter, variable, record, field, choice, and variant identifier is a non-empty space-free ASCII word (`IsSafeWord`) and every `iPushText` literal is ASCII (`IsAsciiText`).

**Theorem (`CodecSoundness.decodeLines_encodeLines_universal`, L3013).** *For every `VMProgram` \(p\) satisfying `WellFormedVMProgram p`,*
\[
\mathrm{decodeLines}(\mathrm{encodeLines}\;p) = \mathrm{Except.ok}\;p.
\]

*Proof structure.* We prove constructive UTF-8 byte-array preservation (`strApp_ofList`, `ascii_size`, `ascii_get`, `decode_ascii`), universal positive decimal round-trip (`parsePosCountText_natToText`), exact reduced fraction recovery (`partFromCounts_exact`, `ratioFromCounts_exact`), general space-delimited word splitting (`splitSpaces_join`), universal escaped string recovery over arbitrary `\n`, `\t`, `\r`, `\"`, `\\` sequences (`parsePTLine_encodeEscapedText`), prefix tag non-collision across all fixed and parameterized opcodes (`prefix_ne_tag`, `decodeOneInstr_prefix_dispatch`), and mutually inductive inversion of nested `MR`, `IF`, `WH`, `CK`/`ARM`, and `FN` blocks (`decodeInstrBlock_encInstrs`, `decodeOneInstr_encInstr`, `decodeCheckArms_encArms`, `decodeVMFns_encVMFns`).

**Corollary (`CodecSoundness.compile_encode_decode_run_sound`, L3029).** *For every FoldProse `Program` \(p\), `fuel`, and `io` with `WellFormedVMProgram (compileProgram p)`,*
\[
\left(\mathrm{match}\;\mathrm{decodeLines}(\mathrm{encodeLines}(\mathrm{compileProgram}\;p))\;\mathrm{with}\;|\;\mathrm{error}\;e \Rightarrow \mathrm{error}\;e\;|\;\mathrm{ok}\;v \Rightarrow \mathrm{runVM}\;v\;\mathrm{fuel}\;\mathrm{io}\right) = \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}.
\]

---

## 6. Five-Gate `SFT.Engine` Admission and 256-Candidate Forcing

`Admission.lean` binds FoldProse (`SFT-COMP-FOLDPROSE-001`) into the same five-gate admission engine (`SFT.Engine`) that governs all admitted SFT-V4 claims, with **zero placeholder hashes**.

### 6.1 Gate 1: Registration Against 7 Admitted SFT-V4 Claims

`gate1_registration_pass` proves empty violation lists with `root = [SFT-ROOT-THERE-IS-NO-NOTHING]`, `axioms = []`, `freeParameters = []`, and explicit binding to 7 `model_admitted: True` (`depth_independent`, `independently_replicated`) claims from `COVERAGE.json`:

| # | Admitted SFT-V4 Claim ID | Verified `COVERAGE.json` Receipt Hash |
|---:|---|---|
| 1 | `SFT-ROOT-THERE-IS-NO-NOTHING` | `sha256:711864171e4d3a2f2734f0c2890965bcd81a0228349538751a3c80699c27d669` |
| 2 | `SFT-FOUNDATION-ONE-001` | `sha256:68332624c276dc5d0ddfd568a26b95e20d7d5665fcdb7e825ff1b7b19bf1d51c` |
| 3 | `SFT-INFO-COMPRESSION-REDUNDANCY-001` | `sha256:4d46ed451a5cd3c3a19fcb9d8b8cc3c32ffc8f92a9cc1d55cfb93f331023ee07` |
| 4 | `SFT-COMP-FORM-LANGUAGE-GRAMMAR-001` | `sha256:9247a863bf580966b3db1091ef6024a0f4562506076136dce33acda2a6039d14` |
| 5 | `SFT-COMP-FORM-ABSTRACT-MACHINE-001` | `sha256:2b2471771a06a549143d109bd88b40339b476c36ab65b278fd86a7b54adbdd1b` |
| 6 | `SFT-COMP-SEM-TYPE-001` | `sha256:f62ebd67f072c2e126b16d47d16cf1982426bc5c333be0c79d9148e43a505620` |
| 7 | `SFT-COMP-SEM-COMPILATION-001` | `sha256:1d1314650abf2f20bb952ce22c2d83de00e3bb90fa515fb5f25560c3e3bb96ae` |

### 6.2 Gates 2 & 3: Complete \(2^8 = 256\)-Candidate Census and Unique Survivor Forcing

The language design space is the exact Cartesian product of 8 orthogonal binary axes (\(16 \times 16 = 256\) candidates, `FP-CAND-00` through `FP-CAND-ff`):

| Bit | Admitted Axis Value (`0`) | Rejected Axis Value (`1`) | SFT Constraint Enforced |
|---:|---|---|---|
| 0 | `positive_count` | `allows_zero` | `SFT-ROOT-THERE-IS-NO-NOTHING` |
| 1 | `exact_part_ratio` | `ieee_float` | Exact reduced `Part`/`Ratio` carrier |
| 2 | `oriented_scalar` | `signed_negative` | `FoldScalar` orientation ontology |
| 3 | `fluid_prose_dot_done` | `colon_indent` | Unambiguous Fluid Prose round-trip |
| 4 | `exhaustive_check` | `partial_match` | Exhaustive algebraic sum elimination |
| 5 | `one_based_index` | `zero_based_index` | Exclusion of semantic zero index |
| 6 | `prefix_free_sft_vm` | `unverified_c_target` | Prefix-free SFT-VM proof closure |
| 7 | `zero_axiom_proof` | `axiomatic_unproved` | Zero-axiom constructive soundness |

`gate2_census_pass` proves exact cardinality 256, pairwise unique candidate IDs, non-blank forms, and valid `sha256:<64 hex>` digests via type-safe `Hex64` structures (`sha256OfHex64_valid`). `gate3_decision_pass` and `unique_survivor_is_foldprose` prove that 255 candidates are explicitly eliminated and **`FP-CAND-00`** is the unique survivor.

### 6.3 Gates 4 & 5: Closure, Controls, and Live 520 Canonical SHA-256 Verification

`gate4_closure_pass` certifies depth-independent universal closure, and `gate5_controls_pass` executes all four required controls (`boundary` including `mkCount? 0 = none`, `charFromCountGuarded 55296` rejection, and `missingReturnProgram`; `false_premise` rejecting ill-typed and non-exhaustive programs; `tampered_artifact` rejecting invalid bytecode opcodes; and `tampered_source` rejecting injected zero literals). `allFiveGatesPass_true` combines all five gates at zero axioms.

Every single digest—3 top-level certificate headers, 1 census certificate, 4 controls, 256 candidate traces, and 256 decision proofs (**520 digests total**)—is a genuine `SFT.Host.Canonical.identity` SHA-256 hash. At runtime, `Admission.verifyAll520CanonicalHashes` recomputes all 520 hashes inside `boot0 self-test` and checks byte-exact agreement.

---

## 7. Self-Hosting Bootstrap and 3-Stage Byte-Identical Fixpoint

To demonstrate that SFT's plain-English language is not merely a toy interpreter target, we implemented the complete FoldProse compiler **inside FoldProse itself** (`applications/fold_prose/compiler.fp`: **3,610 lines**, **141,871 bytes**, SHA-256 `d534d48c419df38915b2ff4876425c736feef40069046c0e29786388bc811ce5`, containing zero semantic `0` numerals, zero negative signs, and zero floating-point literals).

Using the native ARM64 `boot0` binary compiled from the verified Lean core (`applications/fold_prose/.build/fold_prose_lean`), the verification harness (`verify_fixpoint.sh`) executes a three-stage bootstrap:

1. **Stage 0 \(\to\) Stage 1 (`boot0` compiles `compiler.fp`):** produces `stage1.sftbc` (88,026 bytes, 10,868 prefix-free SFT-VM lines).
2. **Stage 1 \(\to\) Stage 2 (`stage1.sftbc` runs on SFT-VM to compile `compiler.fp`):** produces `stage2.sftbc`.
3. **Stage 2 \(\to\) Stage 3 (`stage2.sftbc` runs on SFT-VM to compile `compiler.fp`):** produces `stage3.sftbc`.

All three compiled artifacts are **byte-for-byte identical**, verified independently by both the zero-axiom Lean streaming hasher (`SFT.Host.SHA256Streaming.digest`) and macOS `shasum -a 256`:

| Stage | Producer | Size (bytes) | Lines | Verified SHA-256 Digest |
|---|---|---:|---:|---|
| `stage1.sftbc` | Lean `boot0` \(\to\) `compiler.fp` | 88,026 | 10,868 | `12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23` |
| `stage2.sftbc` | `stage1.sftbc` on SFT-VM \(\to\) `compiler.fp` | 88,026 | 10,868 | `12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23` |
| `stage3.sftbc` | `stage2.sftbc` on SFT-VM \(\to\) `compiler.fp` | 88,026 | 10,868 | `12ee20bc0b8f503b1c65f9ecd630ee430134caf37c309b709ddb2b01ee790e23` |

---

## 8. Flagship Demonstrations and Differential Parity

Every demonstration program is compiled independently by both `boot0` and the self-hosted `stage2.sftbc` compiler, verified to emit byte-identical `.sftbc` bytecode, and verified to produce byte-identical stdout across three independent execution paths: reference Lean big-step `eval`, `boot0`-compiled SFT-VM `run`, and `stage2`-compiled SFT-VM `run`.

### 8.1 Demo 1: Hello World & Live SFT Mathematics (`demos/hello_world.fp`)
A 47-line plain-English program exercising `Record` (`FibrePair`), exact Fold preimages (`1/4` and `3/4` mapping under `fold` to `1/2`), Riemann mirror (`mirror of 1/4 = 3/4`), guarded `take` (`3/4 - 1/4 = 1/2`), oriented `FoldScalar` cancellation (`forward (1/2) minus forward (1/2) = empty_one`), and exact SFT \(\alpha^{-1} = 503846395469 / 3676744786\) with positive integer quotient `137`. Both `boot0` and `stage2` emit byte-identical bytecode (`sha256:6a8970aef00d244be9cf232c6fc191b5837d945ad056988c944ee74ef6da687f`, 1,447 bytes).

### 8.2 Demo 2: Playable Game — *Fold Labyrinth: Path to the One* (`demos/fold_labyrinth.fp`)
A 283-line interactive three-chamber puzzle game written 100% in plain-English FoldProse. Players navigate exact rational positions in \((0, 1]\) using SFT moves (`fold`, `lower`, `upper`, `mirror`, `probe`, `reset`, `help`, `quit`), rendered on a 16-cell exact rational map via `Record` (`Chamber`), `Choice` (`MoveCmd`, `TurnOutcome`), exhaustive `Check` dispatch, and `read_line`. Both `boot0` and `stage2` emit byte-identical bytecode (`sha256:5e22adc6217af5f9d00c0f6d7c7c7becdb8f98e0f3b73149e84bb2a0eed52e3a`, 7,739 bytes), clearing all three chambers par-optimally with an exact SFT score of `31`, with live interactive `play` output matching `run` and `eval` byte-for-byte.

### 8.3 Comprehensive Parity Suite and Negative Controls
- `tests/pos_sft_physics.fp` (57 lines): recursive `Choice` trees (`sum_tree = 37`), binary transient depth of \(5/8 \to 1/4 \to 1/2 \to 1/1\) (`depth_5_8 = 3`), Riemann mirror involution on `3/7`, and oriented scalar cancellation; byte-identical `boot0 == stage2` (`sha256:640d9173e77caede6b6ff9f060400df3add90716a94992da2a393f126a4e535a`, 1,062 bytes).
- Canonical `emit-prose` round-trip: re-emitted prose compiles under `stage2` and executes with byte-identical output.
- Four negative controls (`neg_zero.fp`, `neg_negative.fp`, `neg_float.fp`, `neg_nonexhaustive.fp`): all four are rejected with matching errors by both `boot0` and `stage2`.

---

## 9. Verification Boundaries, Limitations, and Reproducibility

Transparency requires stating exact verification boundaries explicitly:

1. **Kernel & Host Execution Boundary.** The 14 pure modules (`2,794` declarations) depend on zero axioms inside Lean 4.35.0's trusted kernel. Native execution (`fold_prose_lean`) adds `Main.lean` (448 lines of host `IO` file/console glue) linked through Lean 4.35.0's C compiler toolchain (`leanc`).
2. **Cryptographic vs. Formal Equivalence of `compiler.fp`.** Universal compiler soundness (`compileProgram_sound`) and universal codec invertibility (`decodeLines_encodeLines_universal`) are proved formally for the Lean `boot0` compiler. Equivalence of the 3,610-line plain-English `compiler.fp` to `boot0` is established empirically and cryptographically via the 3-stage byte-identical fixpoint (`stage1 == stage2 == stage3`) and differential parity across all positive and negative tests, rather than by a Lean proof quantifying over `compiler.fp`'s source AST.
3. **ASCII Precondition on Universal Codec Round-Trip.** `decodeLines_encodeLines_universal` quantifies over every `WellFormedVMProgram p` whose identifiers are non-empty space-free ASCII words and whose `PT` literals are ASCII strings (matching all FoldProse source programs and `compiler.fp`). General non-ASCII UTF-8 `PT` literals are handled at runtime by `SFT.Host.Text.decode` and left as straightforward future extension to the codec theorem.
4. **Empirical Physics Boundary.** As stated in Section 1.1, FoldProse proves the constructive mathematical consistency and computational completeness of SFT's rules; physical validity rests independently on SFT's parameter-free measurement comparisons [1, 2].

### 9.1 Full Reproducibility

All Lean sources (the 15 FoldProse modules plus the exact 85 transitive core SFT modules), the 3,610-line `compiler.fp`, demos, tests, documentation, build script (`build.py`), and verification harness (`verify_fixpoint.sh`) are archived both in the standalone repository ([github.com/MettaMazza/FoldProse](https://github.com/MettaMazza/FoldProse), commit `PENDING_STANDALONE_SHA`), the parent SFT Lean repository ([github.com/MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED), commit `PENDING_SFT_SHA`), and `SOURCE_AND_EVIDENCE.zip` accompanying this Zenodo record. With Lean 4.35.0 installed, two commands reproduce every proof, axiom audit, native link, 520 live SHA-256 checks, 3-stage fixpoint, and demo:

```bash
./scripts/build_all.sh       # 14-module zero-axiom audit (2,794 decls, 0 violations) + boot0 link
./verify_fixpoint.sh         # All 7 fixpoint, 520 SHA-256, demo parity & negative control checks
```

---

## References

1. M. Smith, *Smithian Fold Theory (SFT v4): Full 2,781-Entry Zero-Axiom Lean 4 Formalization (Edition 0.12)*, Zenodo (2026), DOI: [10.5281/zenodo.25120662](https://doi.org/10.5281/zenodo.25120662).
2. M. Smith, *The fine-structure constant from first principles: an exact zero-parameter Fold derivation*, Zenodo Standalone Paper 1 (2026), DOI: [10.5281/zenodo.24337250](https://doi.org/10.5281/zenodo.24337250).
3. M. Smith, *SFT-v4-LEAN-VERIFIED* (Parent Lean 4.35.0 Zero-Axiom Repository), GitHub (2026), [https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED).
4. M. Smith, *FoldProse: Zero-Axiom Self-Hosting Plain-English SFT Programming Language* (Standalone Repository), GitHub (2026), [https://github.com/MettaMazza/FoldProse](https://github.com/MettaMazza/FoldProse).
5. L. de Moura and S. Ullrich, *The Lean 4 Theorem Prover and Programming Language*, CADE-28, LNAI 12699, pp. 625–635 (2021).
