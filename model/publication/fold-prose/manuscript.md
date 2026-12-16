# FoldProse: A Zero-Axiom, Self-Hosting Plain-English Programming Language as a Constructive Computational Proof of Smithian Fold Theory

**Maria Smith** · Ernos Labs (ORCID: [0009-0006-4259-6932](https://orcid.org/0009-0006-4259-6932))  
Version 2.0 (Complete Zero-Axiom Self-Hosting Proof Closure & Autonomous SFT Turing Tape) · 16 December 2026  
Claim IDs: `SFT-COMP-FOLDPROSE-001`, `SFT-COMP-FOLDPROSE-TAPE-001`  
Interactive Demos: [ErnosLabs.com](https://ErnosLabs.com) · Correspondence: [Maria.smith.sftoe@gmail.com](mailto:Maria.smith.sftoe@gmail.com) · SFT Discord: [discord.gg/QCNkzq6kZC](https://discord.gg/QCNkzq6kZC)  
Standalone Repository: [github.com/MettaMazza/FoldProse](https://github.com/MettaMazza/FoldProse) · Parent SFT Lean Repository: [github.com/MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED)  
Concept DOI: [10.5281/zenodo.25249866](https://doi.org/10.5281/zenodo.25249866) (Version 1.0: [10.5281/zenodo.25249867](https://doi.org/10.5281/zenodo.25249867))

## Abstract

We present **FoldProse** (`.fp`), a statically typed, plain-English, self-hosting, self-compiling programming language whose value ontology, lexical discipline, type system, parser, canonical prose emitter, static checker, big-step reference semantics, prefix-free virtual machine bytecode (`.sftbc`), compiler, full multi-byte UTF-8 codec, machine-checked self-hosted compiler equivalence and fixpoint theorem, **autonomous SFT Turing tape with integrated halting problem resolution**, and dual five-gate admission proofs are constructively derived inside **Smithian Fold Theory (SFT v4)** in Lean 4.35.0 with **zero classical axioms** (`0 propext`, `0 Classical.choice`, `0 Quot.sound`, `0 Lean.ofReduceBool`, `0 sorryAx`) and **zero external libraries**. Every FoldProse program obeys SFT's foundational constraints by construction: strictly positive `Count` (\(n \ge 1\)), exact reduced `Part` (\(0 < p/q \le 1\)) and `Ratio` (\(p/q > 0\)), oriented `FoldScalar` cancellation (`forward`, `counter`, `empty_one`), 1-based indexing, exhaustive algebraic `Check`/`When` matching, guarded Unicode scalar conversion prohibiting silent NUL fallback, and universal lexical exclusion of NUL, semantic zero, signed negative numerals, and floating-point literals. Across **24 pure Lean modules** totaling **46,035 lines** and **8,300 kernel-audited declarations** with **0 axiom violations** and **0 warnings** (closing every Version 1.0 formalization target and adding the complete autonomous Turing tape), we prove: (1) universal lexical exclusions (`lex_rejects_any_nul`, `lex_rejects_leading_zero`, `lex_rejects_minus_prefix`, `lex_rejects_float_literal`); (2) universal compiler soundness (`compileProgram_sound`), establishing \(\mathrm{runVM}(\mathrm{compileProgram}\;p)\;\mathrm{fuel}\;\mathrm{io} = \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}\); (3) prefix-free unique decodability (`opcodeStreamUniqueParse`) and full multi-byte UTF-8 single-string `.sftbc` codec round-trip (`decodeProgram_encodeProgram_universal`, `compile_encodeProgram_decodeProgram_run_sound`); (4) universal static type, scope, exhaustiveness, and return-path soundness (`checkProgram_sound`, `checked_compiled_vm_sound`); (5) universal Fluid Prose emit–parse–check round-trip (`parseSource_emitProgram_universal`, `parseSource_checkProgram_emitProgram_universal`, `emitProgram_parse_check_compile_vm_sound`); (6) **complete five-stage zero-axiom self-hosted compiler equivalence and arbitrary-generation fixpoint** (`selfHost_eval_sound`, `selfHost_stage1_vm_sound`, `selfHost_fixpoint_theorem`, `selfHost_fixpoint_iterated` proving \(\forall k \in \mathbb{N},\;\mathrm{iteratedStageBC}\;f\;k = \mathrm{ok}\;\mathrm{stage1BC}\)); (7) **an autonomous SFT Turing tape with integrated halting problem resolution** (`AutonomousTape.lean`: pointer-free single-fraction tape encoding `tapeEncode_exact`, bijective bidirectional reversible two-fraction tape `tapeReversible_bothDirections`, total constructive 2-adic halting decider `decideAutonomousTape_sound_complete`, certified perpetual-loop non-halting for reversible multi-state SFT Turing machines `tmRunCertified_sound` & `tmOscillator_never_halts`, and unified halting reconciliation `sft_halting_reconciliation` integrating `SFT-COMP-CBL-HALTING-001`, developed in full in companion Paper `FP-2` [5]); and (8) **dual five-gate `SFT.Engine` admissions** (`SFT-COMP-FOLDPROSE-001` \(\to\) unique survivor `FP-CAND-00`; `SFT-COMP-FOLDPROSE-TAPE-001` \(\to\) unique survivor `TP-CAND-00`) bound to 11 unique admitted SFT-V4 `COVERAGE.json` claims with all **1,040 genuine canonical SHA-256 digests** verified live. A 3,721-line plain-English compiler (`compiler.fp`) compiles itself across three live stages (`boot0` \(\to\) `stage1` \(\to\) `stage2` \(\to\) `stage3`) to the byte-identical **91,710-byte** fixpoint (`sha256:9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761`), matching Lean's formalized `stage1BC ++ "\n"` byte-for-byte, and drives three upgraded interactive demonstrations for [ErnosLabs.com](https://ErnosLabs.com)—including a live plain-English Autonomous Turing Tape & Halting Explorer (`autonomous_turing_tape.fp`)—with exact three-way parity. Because Smithian Fold Theory is a single unified monistic mathematical model—whose physical derivations are formally proved in Lean 4 and independently validated blind against CODATA 2022 and experimental measurements—FoldProse and its autonomous SFT Turing tape provide direct cumulative constructive computational proof and supporting evidence that the exact same zero-axiom substrate natively realizes end-to-end verified computation, reversible tape dynamics, halting resolution, and machine-checked self-hosting.

**Keywords:** Smithian Fold Theory; FoldProse; Lean 4; zero-axiom formalization; verified compiler; self-hosting compiler; arbitrary-generation fixpoint; autonomous Turing tape; halting problem resolution; reversible computation; prefix-free bytecode; plain-English programming language; constructive mathematics.

---

## 1. Introduction: Computational Proof Within a Unified Monistic Model

Smithian Fold Theory (SFT) is a single monistic mathematical model built from one operational root (`SFT-ROOT-THERE-IS-NO-NOTHING`) using strictly positive counts, exact reduced fractions through structural One, oriented cancellation scalars, and zero classical axioms [1, 2]. Across the 2,781-entry SFT-V4 Lean 4 formalization, this exact zero-axiom substrate derives physical structure and fundamental constants—including the inverse fine-structure constant \(\alpha^{-1} = 503846395469 / 3676744786\)—that are independently validated blind against CODATA 2022 and external experimental measurements [1, 2].

A direct question follows within the same unified model: *does the exact zero-axiom SFT substrate—stripped of semantic zero, signed negative numerals, floating-point approximations, `propext`, `Classical.choice`, and `Quot.sound`—also natively support universal computation, full compiler and static-checker verification, plain-English round-trip syntax, and machine-checked self-hosting without adding a single axiom or external carrier?*

This paper answers that question completely and constructively by building, formally proving end-to-end, and bootstrapping **FoldProse** (`.fp`) inside SFT v4 in Lean 4.35.0. Version 2.0 closes all four formalization targets left open in Version 1.0 alongside universal lexical exclusions, bringing the entire language stack—from character-level lexing through self-hosted compilation fixpoint across every generation \(k \in \mathbb{N}\)—under simultaneous zero-axiom Lean kernel verification.

### 1.1 Cumulative Proof Within One Unified Substrate

In a monistic framework, physics and computation are not disconnected categories—they are manifestations of the same zero-axiom mathematical structure:

1. **Physical Derivations (Formalized in Lean 4 and Blind-Validated Externally).** SFT's physical claims and parameter-free constants (such as \(\alpha^{-1} = 503846395469 / 3676744786\) and the wider 2,781-entry SFT-V4 ledger [1, 2]) are formally derived in Lean 4 and independently validated blind against CODATA 2022 and experimental reality.
2. **Constructive Computational Proof (Cumulative Evidence on the Exact Same Substrate).** FoldProse establishes constructively—inside Lean 4's kernel with an empty axiom dependency list—that the **very same** SFT carriers, Fold dynamics, and zero-axiom rules also natively express a formally verified plain-English language, static type checker, prefix-free virtual machine, full multi-byte UTF-8 bytecode codec, and 3,721-line self-hosting compiler whose equivalence to the reference Lean compiler and arbitrary-generation fixpoint are themselves proved at zero axioms. Together with the blind-validated physical derivations, this provides cumulative proof and supporting evidence for the unified SFT model.

### 1.2 Headline Verified Results (Version 2.0)

| Verification Artifact | Verified Metric / Outcome |
|---|---|
| Pure Lean 4.35.0 core | **24 modules · 46,035 lines · 8,300 declarations · 0 axiom violations · 0 warnings** |
| Transitive Lean closure | **172 modules** (25 FoldProse + 147 core SFT, 1,019.3 KiB core SFT, no Mathlib, `packages = []`) |
| Universal lexical exclusions | `lex_rejects_any_nul`, `lex_rejects_leading_zero`, `lex_rejects_minus_prefix`, `lex_rejects_float_literal` |
| Universal compiler soundness | `compileProgram_sound`: \(\forall\, p, \mathrm{fuel}, \mathrm{io}:\;\mathrm{runVM}(\mathrm{compileProgram}\;p)\;\mathrm{fuel}\;\mathrm{io} = \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}\) |
| Full UTF-8 `.sftbc` codec | `decodeProgram_encodeProgram_universal` & `compile_encodeProgram_decodeProgram_run_sound` (full multi-byte UTF-8) |
| Universal static type soundness | `checkProgram_sound` & `checked_compiled_vm_sound` (zero type/scope/exhaustiveness/return errors) |
| Universal prose round-trip | `parseSource_emitProgram_universal`, `parseSource_checkProgram_emitProgram_universal`, `emitProgram_parse_check_compile_vm_sound` |
| Zero-axiom self-host equivalence | `selfHost_eval_sound`, `selfHost_stage1_vm_sound`, **`selfHost_fixpoint_theorem`**, **`selfHost_fixpoint_iterated`** (\(\forall k \in \mathbb{N}\)) |
| Autonomous Turing tape & halting | `tapeEncode_exact`, `tapeReversible_bothDirections`, **`decideAutonomousTape_sound_complete`**, **`tmRunCertified_sound`**, **`sft_halting_reconciliation`** |
| Unicode scalar guard | `charFromCountGuarded_never_nul`: rejects surrogates (`55296..57343`) and `> 0x10FFFF`; never yields NUL |
| Dual five-gate `SFT.Engine` admission | `allFiveGatesPass_true` (`FP-CAND-00`) & `tapeAllFiveGatesPass_true` (`TP-CAND-00`) · 11 `COVERAGE.json` claims · **1,040 live SHA-256 digests** |
| Self-hosted Fluid Prose compiler | `compiler.fp`: 3,721 lines · 148,383 bytes · 10 records · 40 choices · 86 functions · 0 forbidden `0` or negative literals |
| Live 3-stage fixpoint | `stage1 == stage2 == stage3`: `sha256:9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761` (91,710 B, 11,215 lines; `== stage1BC ++ "\n"`) |
| Interactive `ErnosLabs.com` demos | 3 upgraded demos (`hello_world.fp`, `fold_labyrinth.fp`, `autonomous_turing_tape.fp`) · `verify_fixpoint.sh`: **7/7 checks pass** (`eval == boot0 == stage2`) |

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
\begin{aligned}
\forall\, (c : \mathrm{Count})\,(s : \mathrm{String}),\quad & \mathrm{charFromCountGuarded}\;c = \mathrm{Except.ok}\;s \\
&\implies \exists\, \chi,\; s = \mathrm{String.ofList}\;[\chi] \land \chi.\mathrm{val.toNat} = c.\mathrm{val} \land 0 < \chi.\mathrm{val.toNat}.
\end{aligned}
\]

### 2.2 Complete FoldProse Type System

| FoldProse Type | Lean Type | Runtime Carrier | Indexing / Invariant |
|---|---|---|---|
| `Count` | `FType.tCount` | `Values.Count` | Strictly positive \(n \ge 1\) |
| `Part` | `FType.tPart` | `ExactPartCarrier.Part` | Reduced \(0 < p/q \le 1\) |
| `Ratio` | `FType.tRatio` | `PositiveFraction` | Reduced \(p/q > 0\) |
| `Scalar` | `FType.tScalar` | `FoldScalar` | `forward r` / `counter r` / `empty_one` |
| `Bool` | `FType.tBool` | `Bool` | `true` / `false` |
| `Text` | `FType.tText` | `String` | Full multi-byte UTF-8, 1-based indexing |
| `List of T` | `FType.tList T` | `List SFTVal` | Homogeneous, 1-based indexing |
| Record `R` | `FType.tRecord R` | `vRecord R fields` | Declared via `A R has ... .` |
| Choice `C` | `FType.tChoice C` | `vChoice C V args` | Algebraic sum, exhaustive `Check` |

---

## 3. Plain-English Fluid Prose Grammar, Universal Lexical Exclusions, and Static Checking

FoldProse adopts **plain-English Fluid Prose** inspired by natural-language programming while enforcing strict formal unambiguity: zero colons (`:`), zero indentation sensitivity, period-terminated sentences (`.`), and explicit `Done.` block closures.

### 3.1 Universal Lexical Exclusion Theorems (`Lexer.lean`)

The tokenizer (`Lexer.Token`, 8 constructors: `tWord`, `tCount`, `tText`, `tDot`, `tComma`, `tLParen`, `tRParen`, `tAposS`) enforces SFT's numerical and NUL boundaries at the character level before parsing begins. Alongside concrete witness tests (`zeroLiteralRejected`, `negativeLiteralRejected`, `floatLiteralRejected`, `positiveCountAccepted`, `possessiveLexed`), Version 2.0 proves **universal** zero-axiom lexical exclusion theorems over all source strings:
- **Universal NUL Exclusion (`lex_ok_no_nul` L608, `lex_rejects_any_nul` L622):** For every source `src` containing a NUL character (`U+0000`) anywhere—including inside string literals or `#` comments—`lex src ≠ .ok ts` for every token stream `ts`.
- **Universal Zero & Leading-Zero Exclusion (`lex_rejects_leading_zero` L628, `lex_rejects_zero_prefix` L632):** Every `'0'`-prefixed token stream is rejected unconditionally (`lex (strApp "0" suffix) = .error ...`).
- **Universal Negative-Sign Exclusion (`lex_rejects_minus_prefix` L641, `lex_rejects_minus_prefix_str` L645):** Every `'-'`-prefixed token stream is rejected unconditionally (`lex (strApp "-" suffix) = .error ...`).
- **Universal Floating-Point Exclusion (`lex_rejects_float_literal` L688):** Any positive digit sequence followed by `.` and a fractional digit (`<posDigits>.<digit>...`) is rejected unconditionally by `lexCharsAux`.

### 3.2 Concrete Syntax, Operators, and Canonical Round-Trip

Top-level declarations define records (`A FibrePair has lower as Part, upper as Part.`), algebraic choices (`A MoveCmd can be CmdFold, or CmdUnknown with raw as Text.`), and typed functions (`To find_fibres with target as Part returning FibrePair. ... Done.`). Statements cover `Let ... be ... .`, `Set ... to ... .`, `Say ... .`, `Give back ... .`, `If ... Otherwise. ... Done.`, `While ... Done.`, and `Check ... When ... Done.`.

The expression grammar provides **24 unary operators** (`not`, `fold of`, `lower_preimage of`, `upper_preimage of`, `mirror of`, `is_proper of`, `part_num of`, `part_den of`, `part_to_ratio of`, `ratio_num of`, `ratio_den of`, `reciprocal of`, `forward`, `counter`, `negate of`, `is_empty_one of`, `show`, `text_empty of`, `list_empty of`, `char_from_code`, `list_head of`, `list_tail of`, `list_reverse of`, `text_join of`), **25 binary operators** (`plus`, `minus`, `times`, `divided_by`, `quotient_by`, `held_remainder_by`, `is_multiple_of`, `take ... from`, `make_part ... over`, `make_ratio ... over`, `equals`, `differs_from`, `is_below`, `is_above`, `is_at_most`, `is_at_least`, `and_also`, `or_else`, `joined_with`, `text_has ... at`, `char_code of ... at`, `list_has ... at`, `item ... of`, `list_push ... with`, `list_prepend ... with`), ternary `list_set` and `text_slice`, record/choice construction, possessive `'s` field access, function calls, `read_line`, and `read_source`. Source string literals support `\n`, `\t`, `\"`, and `\\`. `Parser.lean` hardens all fuel-0 recursive boundaries so exhausted parser fuel always returns an explicit error rather than silently truncating tails.

`Checker.lean` statically enforces well-typed expressions, homogeneous lists, valid record fields, **exhaustive `Check` arms** (`nonExhaustiveCheckRejected`), rejection of ill-typed operations (`illTypedProgramRejected`), and guaranteed return paths (`missingReturnRejected`), with full universal static soundness proved in `CheckerSoundness.lean` (Section 5.4). `EmitProse.lean` renders any AST back into canonical Fluid Prose with universal emit–parse–check round-trip proved in `ProseSoundness.lean` (Section 5.5).

---

## 4. Prefix-Free SFT-VM Bytecode and Virtual Machine

FoldProse compiles to `.sftbc`, a structured stack-machine bytecode grounded directly in `SFT.InformationScience.CompressionPrefix` (`Bytecode.lean`, `VM.lean`).

### 4.1 Prefix-Free 34-Tag Codebook and Zero-Free Wire Format

All 25 instruction opcodes (`PC`, `PP`, `PR`, `PE`, `PB`, `PT`, `PL`, `LV`, `UO`, `BO`, `LS`, `TS`, `MR`, `GF`, `MC`, `CL`, `RL`, `RS`, `LT`, `ST`, `SY`, `RT`, `IF`, `WH`, `CK`) and 9 structural delimiters (`FN`, `P`, `F`, `ARM`, `B`, `DO`, `ELSE`, `END`, `HALT`) form `Bytecode.opcodeCodebook`. Two zero-axiom theorems prove prefix-freeness and unique stream parsing:
- `Bytecode.opcodeCodebookPrefixFree` (L88): `prefixFree opcodeCodebook = true`.
- `Bytecode.opcodeStreamUniqueParse` (L90): instantiates `CompressionPrefix.uniqueParse`, proving that for any two opcode word streams `left` and `right` drawn from `opcodeCodebook`, \(\mathrm{concatenate}(\mathrm{left}) = \mathrm{concatenate}(\mathrm{right}) \implies \mathrm{left} = \mathrm{right}\).

No numeral `0` appears anywhere in canonical `.sftbc` files: positive counts serialize as `[1-9][0-9]*`; zero arities serialize as `EMPTY` and positive arities \(k \ge 1\) as `N <k>`; booleans serialize as `PB T` and `PB F`; multi-byte UTF-8 string literals serialize as `PT "<escaped>"` with `\n`, `\t`, `\r`, `\"`, `\\` escaped and all multi-byte UTF-8 code sequences preserved verbatim; and all 24 unary and 25 binary tags (including `IMU` for `is_multiple_of`) have proved round-trip theorems (`unOpTag_roundtrip`, `binOpTag_roundtrip`). Control flow uses tree-structured `IF ... ELSE ... END`, `WH ... DO ... END`, and `CK ... ARM ... DO ... END ... END` blocks rather than raw jump offsets.

---

## 5. Zero-Axiom Formalization Architecture and Complete Universal Proofs

### 5.1 Complete 24-Module Zero-Axiom Audit

Every pure module under `SFT.Applications.FoldProse.*` is audited simultaneously via Lean's `Lean.collectAxioms` across the full environment (`applications/fold_prose/scripts/build_all.sh`, receipt `audit_summary.json`). Maintaining an empty axiom list across 46,035 lines of Lean 4.35.0 requires disciplined constructive proof engineering: every `structure`/`inductive` sets `genInjectivity false` (suppressing `propext`-based `.injEq`); `UInt8` comparisons use `.toNat`; wildcard constructor patterns and nested list patterns (which trigger Lean's `propext`-dependent `_sparseCasesOn`) are eliminated in favor of exhaustive wildcard-free extractors; dual-argument mutual inductions use explicit `termination_by structural` and factored non-mutual list wrappers (avoiding `WellFounded`/`Quot.sound`); `funext` is eliminated via pointwise `CallMatch`; and fixpoint theorems are parameterized over abstract source/bytecode strings so Lean's kernel verifies `SelfHostSoundness.lean` in under 10 seconds without reducing 91 KiB concrete terms.

| Lean Module | Lines | Decls | Ax. | Headline Verified Theorems |
|---|---:|---:|---:|---|
| <span style="white-space:nowrap">`Values`</span> | 585 | 247 | 0 | `mkCount_zero_rejected`, `partFoldPreimagesExact`, `scalarCancelSelf`, `charFromCountGuarded_never_nul` |
| <span style="white-space:nowrap">`Types`</span> | 203 | 150 | 0 | `FType` decidable equality, manual `.inj` lemmas |
| <span style="white-space:nowrap">`Syntax`</span> | 134 | 386 | 0 | `UnOp` (24), `BinOp` (25), `Expr`, `Stmt`, `Program` AST |
| <span style="white-space:nowrap">`Lexer`</span> | 715 | 132 | 0 | `lex_rejects_any_nul`, `lex_rejects_leading_zero`, `lex_rejects_minus_prefix`, `lex_rejects_float_literal` |
| <span style="white-space:nowrap">`Parser`</span> | 1,052 | 147 | 0 | Unambiguous recursive-descent Fluid Prose parser |
| <span style="white-space:nowrap">`EmitProse`</span> | 239 | 54 | 0 | `sampleHelloRoundTrip`, `sampleFoldRoundTrip` |
| <span style="white-space:nowrap">`Checker`</span> | 1,066 | 193 | 0 | `illTypedProgramRejected`, `nonExhaustiveCheckRejected`, `missingReturnRejected` |
| <span style="white-space:nowrap">`Semantics`</span> | 1,246 | 165 | 0 | Fuel-bounded big-step reference evaluator `evalProgram` |
| <span style="white-space:nowrap">`Bytecode`</span> | 793 | 308 | 0 | `opcodeCodebookPrefixFree`, `opcodeStreamUniqueParse`, `unOpTag_roundtrip`, `binOpTag_roundtrip` |
| <span style="white-space:nowrap">`VM`</span> | 279 | 74 | 0 | Fuel-bounded stack-machine `runVM` / `execInstrs` |
| <span style="white-space:nowrap">`Compiler`</span> | 94 | 37 | 0 | Structured AST-to-SFT-VM `compileProgram` / `compileSource` |
| <span style="white-space:nowrap">`Soundness`</span> | 779 | 322 | 0 | `compileExpr_sound`, `compileStmt_sound`, `fuel_sound`, **`compileProgram_sound`** |
| <span style="white-space:nowrap">`CodecSoundness`</span> | 4,061 | 493 | 0 | `decode_utf8Encode`, `parsePTLine_encodeEscapedText`, **`decodeProgram_encodeProgram_universal`** |
| <span style="white-space:nowrap">`CheckerSoundness`</span> | 2,725 | 325 | 0 | `checkExpr_sound`, `checkStmt_sound`, **`checkProgram_sound`**, **`checked_compiled_vm_sound`** |
| <span style="white-space:nowrap">`ProseSoundness`</span> | 5,900 | 960 | 0 | **`parseSource_emitProgram_universal`**, **`parseSource_checkProgram_emitProgram_universal`**, **`emitProgram_parse_check_compile_vm_sound`** |
| <span style="white-space:nowrap">`SelfHostCompiler`</span> | 10,471 | 2,537 | 0 | `selfHostCompiler_wfProse`, `selfHostCompiler_checks`, `selfHostCompiler_wfVM`, `selfHostSource_parse_check` |
| <span style="white-space:nowrap">`SelfHostCore`</span> | 1,522 | 220 | 0 | `evalCallFuel_mono`, `evalWhileFuel_mono`, `textSliceOneBased_utf8`, `textJoinList_eq_foldr` |
| <span style="white-space:nowrap">`SelfHostBackend`</span> | 1,578 | 142 | 0 | Stage 4: `ev_escape_text`, `ev_emit_expr`, `ev_emit_stmt`, **`ev_emit_program_bc`** |
| <span style="white-space:nowrap">`SelfHostChecker`</span> | 2,762 | 287 | 0 | Stage 3: `ev_norm_expr`, `ev_normalize_program`, `ev_check_expr`, **`ev_check_program`** |
| <span style="white-space:nowrap">`SelfHostParser`</span> | 3,745 | 275 | 0 | Stage 2: `parseTokens_preserves_noNul`, **`ev_parse_program`** |
| <span style="white-space:nowrap">`SelfHostSoundness`</span> | 2,204 | 180 | 0 | Stages 1 & 5: `ev_lex_source`, `ev_main`, `selfHost_eval_sound`, **`selfHost_fixpoint_theorem`**, **`selfHost_fixpoint_iterated`** |
| <span style="white-space:nowrap">`Admission`</span> | 1,357 | 226 | 0 | `gate1`..`gate5`, `unique_survivor_is_foldprose`, `allFiveGatesPass_true`, `verifyAll520CanonicalHashes` |
| <span style="white-space:nowrap">`AutonomousTape`</span> | 1,222 | 336 | 0 | `tapeEncode_exact`, `tapeReversible_bothDirections`, **`decideAutonomousTape_sound_complete`**, **`tmRunCertified_sound`**, **`sft_halting_reconciliation`** |
| <span style="white-space:nowrap">`AutonomousTapeAdmission`</span> | 1,303 | 104 | 0 | `tape_gate1`..`tape_gate5`, `tape_unique_survivor_is_tp00`, `tapeAllFiveGatesPass_true`, `verifyAll520TapeCanonicalHashes` |
| <span style="white-space:nowrap">**Total (24 Pure)**</span> | **46,035** | **8,300** | **0** | **0 `propext` · 0 `Classical.choice` · 0 `Quot.sound` · 0 `ofReduceBool` · 0 warnings** |

### 5.2 Theorem 5.1: Universal Compiler Soundness (`Soundness.lean`)

**Theorem 5.1 (`Soundness.compileProgram_sound`, L726).** *For every FoldProse `Program` \(p\), call-depth bound \(\mathrm{fuel} : \mathbb{N}\), and `IOState` \(\mathrm{io}\),*
\[
\mathrm{runVM}(\mathrm{compileProgram}\;p)\;\mathrm{fuel}\;\mathrm{io} = \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}.
\]

*Proof structure.* Instruction-list composition (`execInstrs_append`, `execInstrs_single`) and stack-frame popping (`popN_push_loop`, `popN_append_rev`) establish expression, statement, and block simulation (`compileExpr_sound`, `compileStmt_sound`, `compileStmts_sound`, `compileCheckArms_sound`) under pointwise `CallMatch evalCall vmCall`, followed by outer induction on call-depth `fuel` (`fuel_sound`).

### 5.3 Theorem 5.2 & Corollary 5.3: Full Multi-Byte UTF-8 Single-String `.sftbc` Codec Round-Trip (`CodecSoundness.lean`)

Version 2.0 lifts the Version 1.0 ASCII-only `PT` restriction to **unrestricted multi-byte Unicode UTF-8 strings** and upgrades the theorem from line-list encoding (`encodeLines`/`decodeLines`) to full single-string `.sftbc` file serialization (`encodeProgram`/`decodeProgram`). Define `WellFormedVMProgram p` to hold when every identifier (function, parameter, variable, record, field, choice, variant) is a non-empty space-free ASCII word (`IsSafeWord`), placing **no ASCII restriction** on any `iPushText` literal.

**Theorem 5.2 (`CodecSoundness.decodeProgram_encodeProgram_universal`, L4043).** *For every `VMProgram` \(p\) satisfying `WellFormedVMProgram p` (with arbitrary 1–4 byte UTF-8 `Text` literals),*
\[
\mathrm{decodeProgram}(\mathrm{encodeProgram}\;p) = \mathrm{Except.ok}\;p.
\]

*Proof structure.* We prove constructive full-Unicode UTF-8 round-trip (`charOfNat_eq_any` L189, `decode_utf8Encode` L532, `chars_ofList_any` L543, `string_ofList_chars` L551) across all 1-, 2-, 3-, and 4-byte UTF-8 encodings (`0x0000..0xD7FF` and `0xE000..0x10FFFF`), universal positive decimal and reduced-fraction recovery (`parsePosCountText_natToText` L918, `partFromCounts_exact` L957, `ratioFromCounts_exact` L970), universal multi-byte escaped `PT` line recovery (`parsePTLine_encodeEscapedText` L1800), line-list inversion (`decodeLines_encodeLines_universal` L3464), and newline-splitting inversion over the full joined `.sftbc` file (`splitLines_encodeProgram_universal` L4005).

**Corollary 5.3 (`CodecSoundness.compile_encodeProgram_decodeProgram_run_sound`, L4053).** *For every FoldProse `Program` \(p\), `fuel`, and `io` with `WellFormedVMProgram (compileProgram p)`,*
\[
\begin{aligned}
&\left(\mathrm{match}\;\mathrm{decodeProgram}(\mathrm{encodeProgram}(\mathrm{compileProgram}\;p))\;\mathrm{with}\right. \\
&\qquad \left.\mid\;\mathrm{error}\;e \Rightarrow \mathrm{error}\;e \;\mid\; \mathrm{ok}\;v \Rightarrow \mathrm{runVM}\;v\;\mathrm{fuel}\;\mathrm{io}\right)
= \mathrm{evalProgram}\;p\;\mathrm{fuel}\;\mathrm{io}.
\end{aligned}
\]

### 5.4 Theorem 5.4 & Corollary 5.5: Universal Static Type, Scope, Exhaustiveness & Return Soundness (`CheckerSoundness.lean`)

Let `HasType recs chs v ty` denote structural well-typing of runtime value `v` at `FType` `ty`, and let `IsSFTDomainOrFuelError err` characterize strictly the explicit SFT domain guards (positive subtraction, `take`, `make_part`, `quotient_by`, `mirror` on `1/1`, `char_from_code` surrogates/out-of-range, empty-list head/tail, 1-based bounds) and call/loop fuel exhaustion—excluding all type mismatches, unbound variables, unknown functions, arity mismatches, missing fields, non-exhaustive `Check`, and missing `Give back` returns.

**Theorem 5.4 (`CheckerSoundness.checkProgram_sound`, L2622).** *For every `Program` \(p, p'\) with `checkProgram p = .ok p'`, every `fuel : Nat`, and every `io : IOState`, there exists `mainSig` with `lookupFnSig (programFnSigs p') "main" = some mainSig` such that:*
\[
\begin{aligned}
&\left(\exists\, \mathrm{out},\;\mathrm{evalProgram}\;p'\;\mathrm{fuel}\;\mathrm{io} = \mathrm{ok}\;\mathrm{out} \land \mathrm{HasType}\;p'.\mathrm{recs}\;p'.\mathrm{chs}\;\mathrm{out.value}\;\mathrm{mainSig.retType}\right) \\
&\qquad \lor\; \left(\exists\, \mathrm{err},\;\mathrm{evalProgram}\;p'\;\mathrm{fuel}\;\mathrm{io} = \mathrm{error}\;\mathrm{err} \land \mathrm{IsSFTDomainOrFuelError}\;\mathrm{err}\right).
\end{aligned}
\]

*Proof structure.* Constructive decidability lemmas (`strEq_eq` L168, `ftypeBeq_eq` L197, `expectTy_ok_eq` L218) feed mutual structural induction for `checkExpr_sound` (L1496), `checkStmt_sound` (L1903), and `checkStmts_sound` (L2125), proving preservation of environment typing, guaranteed `Check` variant coverage with exact binder arities, and mandatory return-path termination whenever `mustRet = true`, followed by outer induction on call-depth `fuel` (`evalFuel_typed`). Composing with Corollary 5.3 yields **Corollary 5.5 (`CheckerSoundness.checked_compiled_vm_sound`, L2702)**: every checked, compiled, encoded, decoded, and SFT-VM-executed program yields a well-typed `main` value or an explicit SFT domain/fuel error.

### 5.5 Theorems 5.6 & 5.7: Universal Fluid Prose Round-Trip & Unresolve-Idempotence (`ProseSoundness.lean`)

**Theorem 5.6 (`ProseSoundness.parseSource_emitProgram_universal`, L4879).** *For every `Program` \(p\) satisfying `WellFormedProseProgram p` (valid identifiers, non-empty record/choice/arm lists, NUL-free full multi-byte UTF-8 text literals),*
\[
\mathrm{parseSource}(\mathrm{emitProgram}\;p) = \mathrm{Except.ok}\;p.
\]

**Theorem 5.7 (`ProseSoundness.parseSource_checkProgram_emitProgram_universal`, L5869).** *For every checked program `checkProgram p = .ok p'` with `WellFormedProseProgram (unresolveProgram p')`,*
\[
\begin{aligned}
&\left(\mathrm{match}\;\mathrm{parseSource}(\mathrm{emitProgram}\;p')\;\mathrm{with}\right. \\
&\qquad \left.\mid\;\mathrm{error}\;e \Rightarrow \mathrm{error}\;e \;\mid\; \mathrm{ok}\;\mathrm{ast} \Rightarrow \mathrm{checkProgram}\;\mathrm{ast}\right)
= \mathrm{Except.ok}\;p'.
\end{aligned}
\]

*Proof structure.* `lex_emitProgram_eq` (L2055) proves that lexing canonical Fluid Prose recovers the exact token stream `emitProgramToks p`; `parseTokens_emitProgramToks` (L4803) proves deterministic recursive-descent inversion across all expression precedence tiers, statements, records, choices, and functions; and `emitProgram_unresolveProgram` (L4992), `normalizeProgram_unresolve_idempotent` (L5775), and `checkProgram_unresolve_idempotent` (L5838) bridge resolved checked ASTs back through `unresolveProgram`. Composing with Corollary 5.3 yields **`ProseSoundness.emitProgram_parse_check_compile_vm_sound` (L5881)**—the complete universal zero-axiom chain from emitted plain-English Fluid Prose source all the way to SFT-VM execution.

### 5.6 Theorems 5.8–5.11: Machine-Checked Zero-Axiom Self-Hosted Compiler Equivalence & Arbitrary-Generation Fixpoint (`SelfHostCompiler`–`SelfHostSoundness`)

Six modules (`22,282` lines, `3,641` declarations, `0` axioms, `0` warnings) formally prove inside Lean 4.35.0 that the FoldProse self-hosted compiler agrees identically with Lean's reference compiler across every valid input program and is an exact fixpoint across every self-compilation generation \(k \in \mathbb{N}\):

1. **Formalized Compiler AST & Canonical Source (`SelfHostCompiler.lean`).** `selfHostCompiler` encodes the complete 10-record, 40-choice, 86-function self-hosted compiler AST; `selfHostSource := emitProgram (unresolveProgram selfHostCompiler)` (120,049 bytes) is its canonical comment-free Fluid Prose emission; and `selfHostCompiler_wfProse` (L10258), `selfHostCompiler_normalize` (L10450), `selfHostCompiler_checks` (L10455), `selfHostCompiler_wfVM` (L10459), and `selfHostSource_parse_check` (L10463) establish well-formedness, checking, and parse–check round-trip at zero axioms.
2. **Five-Stage Constructive Equivalence Algebra (`SelfHostCore`, `SelfHostBackend`, `SelfHostChecker`, `SelfHostParser`, `SelfHostSoundness`).** Using fuel-monotonic evaluation predicates `EvCall` / `EvPureCall` (`evalCallFuel_mono` L579, `evalWhileFuel_mono` L583) and UTF-8 slicing/joining lemmas (`textSliceOneBased_utf8` L1394, `textJoinList_eq_foldr` L1462), we prove exact equivalence for every compilation phase:
   - **Stage 1 (Lexer):** `SelfHostSoundness.ev_lex_source` (L2009) — `lex_source` returns `LexOk (encToks ts)` for every `Lexer.lex src = .ok ts`.
   - **Stage 2 (Parser):** `SelfHostParser.ev_parse_program` (L3733) — `parse_program` returns `ParseOk (encProg ast)` for every `Parser.parseTokens ts = .ok ast`.
   - **Stage 3 (Normalizer & Checker):** `SelfHostChecker.ev_normalize_program` (L1800) and `ev_check_program` (L2730) — `check_program` returns `CheckOk (encProg checked)` for every `Checker.checkProgram ast = .ok checked`.
   - **Stage 4 (Code Generator):** `SelfHostBackend.ev_emit_program_bc` (L1537) — `emit_program_bc` returns `encodeProgram (compileProgram checked)` verbatim.
   - **Stage 5 (Complete Driver):** `SelfHostSoundness.ev_main` (L2026) — composes Stages 1–4 inside `main` from `read_source` to `Say`.

Let `stage1VM := compileProgram selfHostCompilerNorm` and `stage1BC := encodeProgram stage1VM`.

**Theorem 5.8 (`SelfHostSoundness.selfHost_eval_sound`, L2056).** *For every FoldProse source `src` (full multi-byte UTF-8) with `parseSource src = .ok ast` and `checkProgram ast = .ok checked`,*
\[
\begin{aligned}
\exists\, f_0,\;\forall\, f \ge f_0,\quad & \mathrm{evalProgram}\;\mathrm{selfHostCompilerNorm}\;f\;(\mathrm{emptyIO}\;[]\;\mathrm{src}) \\
&= \mathrm{Except.ok}\;\langle \mathrm{vCount}\;1,\;[\mathrm{encodeProgram}(\mathrm{compileProgram}\;\mathrm{checked})],\;[] \rangle.
\end{aligned}
\]

**Theorem 5.9 (`SelfHostSoundness.selfHost_stage1_vm_sound`, L2092).** *Under the same hypotheses, decoding `stage1BC` and running it on `SFT-VM` yields the exact same `.sftbc` output:*
\[
\begin{aligned}
\exists\, f_0,\;\forall\, f \ge f_0,\quad &\left(\mathrm{match}\;\mathrm{decodeProgram}\;\mathrm{stage1BC}\;\mathrm{with}\right. \\
&\quad \left.\mid\;\mathrm{error}\;e \Rightarrow \mathrm{error}\;e \;\mid\; \mathrm{ok}\;v \Rightarrow \mathrm{runVM}\;v\;f\;(\mathrm{emptyIO}\;[]\;\mathrm{src})\right) \\
&= \mathrm{Except.ok}\;\langle \mathrm{vCount}\;1,\;[\mathrm{encodeProgram}(\mathrm{compileProgram}\;\mathrm{checked})],\;[] \rangle.
\end{aligned}
\]

**Theorem 5.10 (`SelfHostSoundness.selfHost_fixpoint_theorem`, L2132).** *Compiling `selfHostSource` via `Compiler.compileSource` yields `stage1BC`, and running decoded `stage1BC` on `SFT-VM` with `selfHostSource` reproduces `[stage1BC]` identically:*
\[
\begin{aligned}
&\mathrm{compileSource}\;\mathrm{selfHostSource} = \mathrm{Except.ok}\;\mathrm{stage1BC}\;\land \\
&\exists\, f_0,\;\forall\, f \ge f_0,\;\left(\mathrm{match}\;\mathrm{decodeProgram}\;\mathrm{stage1BC}\;\mathrm{with}\right. \\
&\qquad \left.\mid\;\mathrm{error}\;e \Rightarrow \mathrm{error}\;e \;\mid\; \mathrm{ok}\;v \Rightarrow \mathrm{runVM}\;v\;f\;(\mathrm{emptyIO}\;[]\;\mathrm{selfHostSource})\right) \\
&\qquad = \mathrm{Except.ok}\;\langle \mathrm{vCount}\;1,\;[\mathrm{stage1BC}],\;[] \rangle.
\end{aligned}
\]

**Corollary 5.11 (`SelfHostSoundness.selfHost_fixpoint_iterated`, L2199).** *Let `iteratedStageBC f k` denote the \(k\)-th iterated self-compilation starting from `stage1BC`. Then for every generation \(k \in \mathbb{N}\),*
\[
\exists\, f_0,\;\forall\, f \ge f_0,\;\forall\, k : \mathbb{N},\quad \mathrm{iteratedStageBC}\;f\;k = \mathrm{Except.ok}\;\mathrm{stage1BC}.
\]

### 5.7 Theorems 5.12–5.16: Autonomous SFT Turing Tape & Integrated Halting Problem Resolution (`AutonomousTape.lean`)

Classical Turing machines presume an infinite tape initialized with semantic `0` blanks and an external signed integer head pointer—violating `SFT-ROOT-THERE-IS-NO-NOTHING`. `AutonomousTape.lean` (1,222 lines, 336 declarations, 0 axioms; developed in full standalone detail in companion Paper `FP-2` [5]) replaces the classical tape with an **autonomous positive-fraction Fold tape** and proves complete zero-axiom halting resolution across three unified layers:

1. **Single-Fraction Autonomous Fold Tape (`tapeEncode_exact` L233, `tapeShift_exact` L240, `historicalTape_exact` L244).** Every finite binary tape `bs : List Bool` rewinds via exact lower (`y/2`) and upper (`(y+1)/2`) Fold preimages onto structural One (`1/1`) into a single reduced `Part` `tapeEncode bs`. Applying `foldPart` shifts the entire tape left by one cell with no head pointer (`tapeUndo_fold` L175, `tapeRecovery` L211) and lands cleanly on `1/1` at step `bs.length`—e.g., `[1,1,0,1,1,1,0]` encodes uniquely to `111/128` and replays verbatim in 7 autonomous Fold steps.
2. **Bidirectional Reversible Two-Fraction Tape (`tapeReversible_bothDirections` L344, `readHead_writeHead` L351, `writeHead_preserves_rest` L358).** Pairing left and right stacks into `TapeReg := Part × Part` (empty tape `(1/1, 1/1)`) defines bijective `stepRight` and `stepLeft` transfers obeying `stepLeft (stepRight r) = r` (L308), `stepRight (stepLeft r) = r` (L318), and \(n\)-step reversibility in both directions with lossless local head updates (`writeHead_readHead` L369).
3. **Total Constructive Autonomous-Tape Halting Resolution (`decideAutonomousTape_sound_complete` L691).** Every reduced `Part` \(x = p/q \in (0,1]\) decomposes constructively via `decomposeTwo_spec` (L518) as \(q = 2^a \cdot m\) (\(m\) odd). **Theorem 5.14** proves at zero axioms that `decideAutonomousTape x` always terminates and yields a complete self-verifying dichotomy combining `dyadic_halts_at_one` (L528), `nonDyadic_never_halts_at_one` (L551), and `nonDyadic_exact_periodic_orbit` (L575) with exact period \(T = \mathrm{ord}_m(2) \le m\) (verified witnesses: `5/8` \(\to\) `haltsAtOne 3`, `111/128` \(\to\) `haltsAtOne 7`, `1/3` \(\to\) `periodicOrbit 0 3 2`, `3/20` \(\to\) `periodicOrbit 2 5 4`, `13/80` \(\to\) `periodicOrbit 4 5 4`, `5/7` \(\to\) `periodicOrbit 0 7 3`):
\[
\begin{aligned}
m = 1 &\implies \mathrm{tapeWalk}\;a\;x = 1 \;\land\; (\forall k < a,\;\mathrm{tapeWalk}\;k\;x \neq 1) \\
      &\qquad \land\; (\forall k,\;\mathrm{tapeWalk}\;(a+k)\;x = 1), \\
m > 1 &\implies (\forall n,\;\mathrm{tapeWalk}\;n\;x \neq 1) \;\land\; \mathrm{FirstBinaryOrder}\;m\;T \\
      &\qquad \land\; \mathrm{tapeWalk}\;(a+T)\;x = \mathrm{tapeWalk}\;a\;x.
\end{aligned}
\]

4. **Multi-State Reversible SFT Turing Machines & Certified Loop Non-Halting (`tmRunCertified_sound` L1092, `tmOscillator_never_halts` L1161).** For any multi-state `SFTTuringMachine` operating on `TapeReg`, `tmRunCertified` returns `haltedAccept`, `haltedReject`, `certifiedLoop entry period rep`, or `budgetReached`. **Theorem 5.15 (`tmRunCertified_sound`)** proves universally that any `certifiedLoop entry period rep` guarantees \(\forall k,\;\mathrm{tmStepN}\;m\;(entry + k\cdot period)\;\mathrm{init} = \mathrm{stepped}\;\mathrm{rep}\) and **never halts at any future step \(t \in \mathbb{N}\)** (`tm_repeat_never_halts` L917). Machine-checked witnesses include a reversible binary incrementer (`tmIncrementer_halts_verified` L1139), even-ones parity recognizer (`tmParity2_accept_verified` L1145, `tmParity2_reject_verified` L1150), and a 2-state perpetual oscillator caught at `certifiedLoop 2 2` (`tmOscillator_loop_certified` L1157, `tmOscillator_never_halts` L1161).

5. **Unified Halting Reconciliation (`sft_halting_reconciliation` L1181).** **Theorem 5.16** unifies in one zero-axiom conjunction: (i) total decidability of every autonomous Fold tape `x : Part`; (ii) machine-checked perpetual non-halting of certified multi-state loops (`tmOscillator_never_halts`); and (iii) constructive exclusion of any total internal self-negating halting predictor over an unbounded self-referential registry (`SFT.Computation.HaltingBoundary.totalInternalPredictionExcluded`, `SFT-COMP-CBL-HALTING-001`).

---

## 6. Dual Five-Gate `SFT.Engine` Admissions and 256-Candidate Forcing

`Admission.lean` (`SFT-COMP-FOLDPROSE-001`) and `AutonomousTapeAdmission.lean` (`SFT-COMP-FOLDPROSE-TAPE-001`) bind both the FoldProse language stack and the Autonomous SFT Turing Tape into the same five-gate admission engine (`SFT.Engine`) that governs all admitted SFT-V4 claims, with **zero placeholder hashes** and **1,040 genuine canonical SHA-256 digests** verified live.

### 6.1 Gate 1: Registration Against 7 Admitted SFT-V4 Claims

`gate1_registration_pass` (L1262) proves empty violation lists with `root = [SFT-ROOT-THERE-IS-NO-NOTHING]`, `axioms = []`, `freeParameters = []`, and explicit binding to 7 `model_admitted: True` (`depth_independent`, `independently_replicated`) claims from `COVERAGE.json`:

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

`gate2_census_pass` (L1266) proves exact cardinality 256, pairwise unique candidate IDs, non-blank forms, and valid `sha256:<64 hex>` digests via type-safe `Hex64` structures (`sha256OfHex64_valid`). `gate3_decision_pass` (L1293) and `unique_survivor_is_foldprose` (L1324) prove that 255 candidates are explicitly eliminated and **`FP-CAND-00`** is the unique survivor.

### 6.3 Gates 4 & 5: Closure, Controls, and Live 520 Canonical SHA-256 Verification

`gate4_closure_pass` (L1317) certifies depth-independent universal closure, and `gate5_controls_pass` (L1321) executes all four required controls (`boundary` including `mkCount? 0 = none`, `charFromCountGuarded 55296` rejection, and `missingReturnProgram`; `false_premise` rejecting ill-typed and non-exhaustive programs; `tampered_artifact` rejecting invalid bytecode opcodes; and `tampered_source` rejecting injected zero literals). `allFiveGatesPass_true` (L1335) combines all five gates at zero axioms.

Every single digest—3 top-level certificate headers, 1 census certificate, 4 controls, 256 candidate traces, and 256 decision proofs (**520 digests total**)—is a genuine `SFT.Host.Canonical.identity` SHA-256 hash. At runtime, `Admission.verifyAll520CanonicalHashes` recomputes all 520 hashes inside `boot0 self-test` and checks byte-exact agreement.

### 6.4 Second Five-Gate Admission: Autonomous SFT Turing Tape (`SFT-COMP-FOLDPROSE-TAPE-001`)

`AutonomousTapeAdmission.lean` (1,303 lines, 104 declarations, 0 axioms) applies the identical five-gate `SFT.Engine` discipline to Claim ID `SFT-COMP-FOLDPROSE-TAPE-001`, proving `tape_gate1_registration_pass` (L1209), `tape_gate2_census_pass` (L1213), `tape_gate3_decision_pass` (L1240), `tape_gate4_closure_pass` (L1264), `tape_gate5_controls_pass` (L1268), `tape_unique_survivor_is_tp00` (L1271), and `tapeAllFiveGatesPass_true` (L1282). Gate 1 binds to 7 `model_admitted` SFT-V4 `COVERAGE.json` claims—sharing 3 foundational claims with Section 6.1 (`SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-FOUNDATION-ONE-001`, `SFT-COMP-FORM-ABSTRACT-MACHINE-001`) and adding 4 tape-and-halting claims (**11 unique admitted SFT-V4 claims** across both admissions):

| # | Additional SFT-V4 Tape & Halting Claim ID | Verified `COVERAGE.json` Receipt Hash |
|---:|---|---|
| 8 | `SFT-FOUNDATION-FOLD-DYNAMICS-001` | `sha256:ffaa7c3740dd747aecfc858391cec140dd6c1b3c8ab219ca798fccfc1785b675` |
| 9 | `SFT-COMP-FORM-UNIVERSALITY-001` | `sha256:83a401709b86991de5f38a49e7794379ea0c041fb2a406a245f900bf11bcb598` |
| 10 | `SFT-COMP-CBL-HALTING-001` | `sha256:a33ae0f08db036bcde17a25eb3d6605dcfbcd3fa0492176faaf553110d2368e2` |
| 11 | `SFT-QUANTUM-REVX-TAPE-MACHINE-006` | `sha256:e8e58c21f295a561303c01aef080746002f60b6e468924ed0866027ff08852eb` |

Over an orthogonal \(2^8 = 256\)-candidate Cartesian tape-and-halting grammar (`TP-CAND-00` through `TP-CAND-ff`), 255 candidates are explicitly eliminated and **`TP-CAND-00`** is proved the unique survivor (see companion Paper `FP-2` [5] for the full axis table and certificate receipts). `verifyAll520TapeCanonicalHashes` recomputes all 520 genuine SHA-256 digests live inside `boot0 self-test`, bringing combined live admission verification to **10/10 gates** and **1,040 genuine canonical SHA-256 digests**.

---

## 7. Live Self-Hosting Bootstrap and 3-Stage Byte-Identical Fixpoint

Complementing Theorems 5.8–5.11, the human-formatted, `#`-commented plain-English compiler `applications/fold_prose/compiler.fp` (**3,721 lines**, **148,383 bytes**, **10 records**, **40 choices**, **86 functions**, SHA-256 `95c37d8647d963453082250ae597000dc7e9e781e7c2d4b3845cd8d038bd73ea`, containing zero semantic `0` numerals, zero negative signs, and zero floating-point literals) parses to the exact checked AST `selfHostCompilerNorm` and compiles live to the exact same bytecode as Lean's formalized `stage1BC`.

Using the native ARM64 `boot0` binary (`applications/fold_prose/.build/fold_prose_lean`), `verify_fixpoint.sh` executes a three-stage live bootstrap:

1. **Stage 0 \(\to\) Stage 1 (`boot0` compiles `compiler.fp`):** produces `stage1.sftbc` (91,710 bytes, 11,215 prefix-free SFT-VM lines), verified byte-for-byte equal to Lean's `SelfHostSoundness.stage1BC` (91,709 bytes) `+ "\n"`.
2. **Stage 1 \(\to\) Stage 2 (`stage1.sftbc` runs on SFT-VM to compile `compiler.fp`):** produces `stage2.sftbc`.
3. **Stage 2 \(\to\) Stage 3 (`stage2.sftbc` runs on SFT-VM to compile `compiler.fp`):** produces `stage3.sftbc`.

All three compiled artifacts are **byte-for-byte identical**, verified independently by both the zero-axiom Lean streaming hasher (`SFT.Host.SHA256Streaming.digest`) and macOS `shasum -a 256`:

| Stage | Pipeline (on `compiler.fp`) | Size (B) | Lines | Verified SHA-256 Digest |
|---:|---|---:|---:|---|
| 1 | `boot0` \(\to\) `stage1.sftbc` | 91,710 | 11,215 | `9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761` |
| 2 | `stage1.sftbc` \(\to\) `stage2.sftbc` | 91,710 | 11,215 | `9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761` |
| 3 | `stage2.sftbc` \(\to\) `stage3.sftbc` | 91,710 | 11,215 | `9337f65e2c2da2a2b22b8248314b7ccd59618964f7b14a8343854b2726f03761` |

---

## 8. Interactive `ErnosLabs.com` Demonstrations and Differential Parity

Every demonstration is written 100% in plain-English FoldProse, designed for clarity, immediate visual comprehension, and live interaction on [ErnosLabs.com](https://ErnosLabs.com) (with a unified menu launcher `demos/play_demos.sh`). Each demo compiles under both `boot0` and self-hosted `stage2.sftbc` to byte-identical `.sftbc` bytecode and produces byte-identical stdout across reference `eval`, `boot0` SFT-VM `run`, and `stage2` SFT-VM `run`.

### 8.1 Demo 1: Interactive Hello World & SFT Sandbox (`demos/hello_world.fp`)
Upgraded to a clear, guided **178-line** (`7,545`-byte, source `sha256:e3382c72b18aa2ebeba98cc2565909c6de3b5e3d702d3375f7520798613b1559`) live showcase. On startup it immediately presents four clean SFT pillars—Fold preimages of `1/2` (`1/4` and `3/4`), Riemann mirror & guarded `take` (`mirror of 1/4 = 3/4`), oriented `FoldScalar` cancellation to `empty_one`, and exact SFT \(\alpha^{-1} = 503846395469 / 3676744786\) with integer quotient `137`—followed by an autonomous Turing tape preview (`111/128` vs `1/3`) and an interactive sandbox (`inspect`, `cancel`, `quit`) where visitors test arbitrary positive fractions `p/q` directly in FoldProse. Both `boot0` and `stage2` emit byte-identical bytecode (`5,785` bytes, `561` lines, `sha256:eee46d019452254f0a29e8e2b098474a57f487164e43717d613aea3d0e3f3a2f`).

### 8.2 Demo 2: Playable Game — *Fold Labyrinth: Path to the One* (`demos/fold_labyrinth.fp`)
Upgraded to a **328-line** (`12,856`-byte, source `sha256:61980708edd02db83c92ad85801c3997536c5b866867efc5242b059ff55fcc6c`) interactive **four-chamber** exact-rational puzzle game written 100% in plain-English FoldProse. Alongside an instant visual 16-cell ruler, live next-move outcome preview, breadcrumb path trail, contextual `hint` command, and one-line SFT theorem notes, Version 2.0 adds Chamber 4 (*The Autonomous Tape Lock*, solving `7/16 = [0,1,1,0] -> 1/1` via autonomous Fold shifts). Both `boot0` and `stage2` emit byte-identical bytecode (`9,993` bytes, `966` lines, `sha256:1c30776350708ed6061397d9e18c9e2cf3a63c874f7426aa6790931ba19a9781`), clearing all four chambers par-optimally with an exact SFT score of `41/41` and exact three-way `eval == boot0 == stage2` parity.

### 8.3 Demo 3: Live Autonomous SFT Turing Tape & Halting Explorer (`demos/autonomous_turing_tape.fp`)
A brand-new **675-line** (`28,576`-byte, source `sha256:907fd064b8b08b95c86720248147839e1f68e7dbd8f2e39e23ea00e6dc040a84`) interactive computational proof implementing `AutonomousTape.lean` directly in executable plain-English FoldProse across five modes: (1) `tour` (`a`) guided showcase; (2) `encode` (`e`) arbitrary binary bitstring \(\leftrightarrow\) single positive fraction encoder with live step-by-step autonomous Fold replay; (3) `halt` (`h`) live exact 2-adic halting decider classifying any fraction `p/q` into dyadic `HALTS AT 1/1` vs. non-dyadic `NEVER HALTS (PERIODIC ORBIT)` with exact transient depth \(a\), odd core \(m\), minimal binary order \(T = \mathrm{ord}_m(2)\), and orbit trace; (4) `tape` (`t`) hands-on bidirectional reversible two-fraction Turing tape (`left`, `right`, `write0`, `write1`, `roundtrip`); and (5) `machine` (`m`) multi-state reversible SFT Turing machine simulator running all three Lean-verified machines (Binary Incrementer, Even-Ones Parity Recognizer, and Perpetual 2-State Oscillator caught live as `CERTIFIED LOOP: entry=2, period=2`) plus the interactive `SFT-COMP-CBL-HALTING-001` diagonal boundary demonstration. Both `boot0` and `stage2` emit byte-identical bytecode (`21,307` bytes, `2,136` lines, `sha256:e6f3349ab7955a107bac0173e524b83b4c187e4565afb2f06c8d29523dc62dd1`) with exact three-way parity.

### 8.4 Comprehensive Parity Suite and Negative Controls
- `tests/pos_sft_physics.fp` (57 lines): recursive `Choice` trees (`sum_tree = 37`), binary transient depth of \(5/8 \to 1/4 \to 1/2 \to 1/1\) (`depth_5_8 = 3`), Riemann mirror involution on `3/7`, and oriented scalar cancellation; byte-identical `boot0 == stage2` (`sha256:640d9173e77caede6b6ff9f060400df3add90716a94992da2a393f126a4e535a`, 1,062 bytes).
- Canonical `emit-prose` round-trip: re-emitted prose compiles under `stage2` and executes with byte-identical output.
- Four negative controls (`neg_zero.fp`, `neg_negative.fp`, `neg_float.fp`, `neg_nonexhaustive.fp`): all four are rejected with matching errors by both `boot0` and `stage2`.

---

## 9. Proof Closure, Host Compatibility Bridge, and Reproducibility

### 9.1 Complete Closure of All Formalization Targets

Version 2.0 leaves **zero remaining open formalization targets** in the FoldProse language stack and adds the complete autonomous SFT Turing tape proof:

1. **Full Multi-Byte UTF-8 Single-String `.sftbc` Codec Round-Trip — Closed (`CodecSoundness.lean`).** `decodeProgram_encodeProgram_universal` and `compile_encodeProgram_decodeProgram_run_sound` quantify over unrestricted multi-byte Unicode `PT` literals and full newline-joined `.sftbc` wire strings at zero axioms.
2. **Universal Static Type, Scope, Exhaustiveness & Return Soundness — Closed (`CheckerSoundness.lean`).** `checkProgram_sound` and `checked_compiled_vm_sound` eliminate all runtime type, scope, arity, field, non-exhaustive `Check`, and missing-return failures for every statically accepted program at zero axioms.
3. **Universal Plain-English Fluid Prose Round-Trip & Unresolve-Idempotence — Closed (`ProseSoundness.lean`).** `parseSource_emitProgram_universal`, `parseSource_checkProgram_emitProgram_universal`, and `emitProgram_parse_check_compile_vm_sound` verify canonical prose round-trip universally at zero axioms.
4. **Machine-Checked Self-Hosted Compiler Equivalence & Arbitrary-Generation Fixpoint — Closed (`SelfHostCompiler`–`SelfHostSoundness`).** `ev_lex_source`, `ev_parse_program`, `ev_check_program`, `ev_emit_program_bc`, `selfHost_eval_sound`, `selfHost_stage1_vm_sound`, `selfHost_fixpoint_theorem`, and `selfHost_fixpoint_iterated` prove complete five-stage equivalence and arbitrary-generation fixpoint stability inside Lean's kernel at zero axioms, alongside universal lexical exclusions (`Lexer.lean`).
5. **Autonomous SFT Turing Tape & Integrated Halting Problem Resolution — Closed (`AutonomousTape.lean`, `AutonomousTapeAdmission.lean`).** `tapeEncode_exact`, `tapeReversible_bothDirections`, `decideAutonomousTape_sound_complete`, `tmRunCertified_sound`, `tmOscillator_never_halts`, `sft_halting_reconciliation`, and `tapeAllFiveGatesPass_true` (`TP-CAND-00`, 520 live SHA-256 digests) constructively realize a zero-free reversible SFT Turing tape and complete halting resolution at zero axioms, paired with a standalone companion paper [5] and live plain-English `ErnosLabs.com` demo (`autonomous_turing_tape.fp`).

### 9.2 One-Way Host OS and Hardware Compatibility Bridge (`Main.lean` + `leanc`)

None of the **24 pure audited modules** (`46,035` lines, `8,300` declarations, `0` axiom violations, `0` warnings) imports `Main.lean`, `IO`, or any classical axiom; every theorem checks in Lean 4.35.0's kernel with an empty axiom list independently of the host executable. `Main.lean` (456 lines) and Lean 4.35.0's `leanc` sit strictly *outside* the proved core as a **one-way host compatibility bridge** connecting the pure zero-axiom SFT functions to conventional files, stdin/stdout, and native ARM64 execution—making the zero-axiom language compatible with standard computers without entering, altering, or weakening any proof.

### 9.3 Full Reproducibility

All Lean sources (the 25 FoldProse modules plus the exact 147 transitive core SFT modules, 172 modules total), the 3,721-line `compiler.fp`, all three upgraded `ErnosLabs.com` demos, tests, documentation, build script (`build.py`), and verification harness (`verify_fixpoint.sh`) are archived in the standalone repository ([github.com/MettaMazza/FoldProse](https://github.com/MettaMazza/FoldProse)), the parent SFT Lean repository ([github.com/MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED)), and `SOURCE_AND_EVIDENCE.zip` accompanying this Zenodo record. With Lean 4.35.0 installed, two commands reproduce every proof, full-environment axiom audit, native link, 1,040 live SHA-256 checks, 3-stage fixpoint, and all three interactive demos:

```bash
./scripts/build_all.sh       # 24-module zero-axiom audit (8,300 decls, 0 violations) + boot0 link
./verify_fixpoint.sh         # All 7 fixpoint, 1,040 SHA-256, 3-demo parity & negative control checks
```

---

## References

1. M. Smith, *Smithian Fold Theory (SFT v4): Full 2,781-Entry Zero-Axiom Lean 4 Formalization (Edition 0.12)*, Zenodo (2026), DOI: [10.5281/zenodo.25120662](https://doi.org/10.5281/zenodo.25120662).
2. M. Smith, *The fine-structure constant from first principles: an exact zero-parameter Fold derivation*, Zenodo Standalone Paper 1 (2026), DOI: [10.5281/zenodo.24337250](https://doi.org/10.5281/zenodo.24337250).
3. M. Smith, *SFT-v4-LEAN-VERIFIED* (Parent Lean 4.35.0 Zero-Axiom Repository), GitHub (2026), [https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED).
4. M. Smith, *FoldProse: Zero-Axiom Self-Hosting Plain-English SFT Programming Language* (Standalone Repository), GitHub (2026), [https://github.com/MettaMazza/FoldProse](https://github.com/MettaMazza/FoldProse).
5. M. Smith, *An Autonomous SFT Turing Tape with Integrated Halting Problem Resolution: Constructive Zero-Axiom Proofs in Lean 4 and Plain-English FoldProse*, Companion Paper `FP-2`, Ernos Labs / Zenodo (2026).
6. L. de Moura and S. Ullrich, *The Lean 4 Theorem Prover and Programming Language*, CADE-28, LNAI 12699, pp. 625–635 (2021).
