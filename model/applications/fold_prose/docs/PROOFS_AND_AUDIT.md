# FoldProse Formal Proofs & Zero-Axiom Audit Reference (Version 2.0)

**Toolchain:** Lean 4.35.0 (`leanprover/lean4:v4.35.0`, `packages = []`, no Mathlib)  
**Full-Environment Axiom Audit Result:** **24 pure modules · 46,035 lines · 8,300 declarations · 0 axiom violations · 0 warnings**  
**Receipt:** `applications/fold_prose/.build/receipts/audit_summary.json`

---

## 1. Zero-Axiom Constructive Discipline

Every declaration across all **24 pure FoldProse Lean modules** (`SFT.Applications.FoldProse.Values` through `SFT.Applications.FoldProse.AutonomousTapeAdmission`) is checked simultaneously by Lean's own `Lean.collectAxioms` over the full compiled environment. The empty axiom set (`[]`) guarantees zero dependence on:

- `propext` (propositional extensionality)
- `Classical.choice` (axiom of choice)
- `Quot.sound` (quotient soundness / `funext`)
- `Lean.ofReduceBool` / `Lean.trustCompiler` (`native_decide`)
- `sorryAx` (unproved placeholders)

### Engineering Patterns Used to Maintain Zero Axioms at Scale (43,510 Lines)
1. **`set_option genInjectivity false in`** on every `structure` and `inductive` definition, preventing Lean from auto-generating `.injEq` theorems that invoke `propext`. Manual constructive `.inj` lemmas are proved via `cases h; exact ...` wherever needed.
2. **No `simp`, no `funext`, no `native_decide`, no `UInt8` `BEq` (`==`)**: `UInt8` equality is compared via `b1.toNat == b2.toNat` (avoiding `UInt8.instBEq`'s classical axiom path).
3. **No wildcard constructor matches or nested list patterns (`| [x] => ...`)**: Wildcard patterns over multi-constructor inductives (`Stmt`, `Expr`, `Token`) and nested list patterns trigger Lean's `_sparseCasesOn` matcher, which invokes `Nat.hasNotBit`/`Nat.land` (`propext`). Every pattern is peeled one constructor at a time or routed through exhaustive wildcard-free helpers (`SelfHostCore.takeStmts`, `stmtWhileBody`, `stmtIfThen`, `stmtCheckArmBody`).
4. **Pure structural recursion (`termination_by structural`)**: Non-pattern-matching list wrappers (`ev_emit_stmts_of_mem`, `ev_norm_*_of_mem`, `ev_check_stmts_of_mem`) are factored outside `mutual` blocks and dual-argument mutual inductions carry `termination_by structural`, preventing Lean from falling back to `WellFounded` / `Omega` / `List.sizeOf_lt_of_mem` (`Quot.sound`).
5. **Pointwise function-call equivalence (`CallMatch`) and fuel-monotonicity (`EvPureCall`)**: Instead of assuming `funext` to relate interpreter and VM call handlers in `Soundness.lean`, `CallMatch evalCall vmCall` quantifies pointwise over every function name, argument list, and `IOState`. Across the 6 self-host proof modules, `EvCall` / `EvPureCall` compose fuel-monotonically (`evalCallFuel_mono`, `evalWhileFuel_mono`) so every proof step remains kernel-light and zero-axiom.
6. **Parametric fixpoint abstraction**: `SelfHostSoundness.compileSource_of_parse_check`, `selfHost_fixpoint_of_parts`, and `iteratedStageAux_fixpoint` abstract over source and bytecode strings so Lean's kernel never unfolds concrete 91 KiB `stage1BC` terms—allowing `SelfHostSoundness.lean` to type-check in under 10 seconds.
7. **Type-safe `Hex8`/`Hex64` SHA-256 validation**: In `Admission.lean`, encoding all 512 per-candidate SHA-256 digests as `Hex64` values lets a single universal lemma `sha256OfHex64_valid` verify valid `sha256:<64 hex>` format in $O(1)$ kernel time with 0 axioms, while `verifyAll520CanonicalHashes` cryptographically recomputes all 520 digests via `SFT.Host.Canonical.identity` at runtime.

---

## 2. Complete 25-Module Architecture Table (24 Pure Audited + 1 Host Bridge)

| Layer | Module (`SFT/Applications/FoldProse/...`) | Lines | Declarations | Axiom Violations | Role |
|---|---|---:|---:|---:|---|
| 1 | `Values.lean` | 585 | 247 | 0 | Strictly positive `Count`, exact `Part`/`Ratio`/`FoldScalar`, `SFTVal`, `charFromCountGuarded`, `ByteArray` equality |
| 2 | `Types.lean` | 203 | 150 | 0 | Static `FType`, `RecordDef`, `ChoiceDef`, `FnSig`, decidable equality |
| 3 | `Syntax.lean` | 134 | 386 | 0 | `UnOp` (24), `BinOp` (25), `Expr`, `Stmt`, `FnDef`, `Program` AST |
| 4 | `Lexer.lean` | 715 | 132 | 0 | Plain-English Fluid Prose tokenizer + universal NUL, zero, negative, and float exclusion theorems |
| 5 | `Parser.lean` | 1,052 | 147 | 0 | Unambiguous recursive-descent Fluid Prose parser (hardened fuel-0 boundaries) |
| 6 | `EmitProse.lean` | 239 | 54 | 0 | Canonical Fluid Prose emitter + round-trip witnesses |
| 7 | `Checker.lean` | 1,066 | 193 | 0 | Static type checker, exhaustive `Check` validator, return-path checker |
| 8 | `Semantics.lean` | 1,246 | 165 | 0 | Fuel-bounded big-step reference evaluator (`evalProgram`) |
| 9 | `Bytecode.lean` | 793 | 308 | 0 | Prefix-free 34-tag codebook (`CompressionPrefix`), 25-op `Instr`, linear-time `.sftbc` codec |
| 10 | `VM.lean` | 279 | 74 | 0 | Fuel-bounded stack-machine SFT-VM (`runVM`, `execInstrs`) |
| 11 | `Compiler.lean` | 94 | 37 | 0 | Structured AST-to-SFT-VM compiler (`compileProgram`, `compileSource`) |
| 12a | `Soundness.lean` | 779 | 322 | 0 | Universal compiler soundness (`compileProgram_sound`) |
| 12b | `CodecSoundness.lean` | 4,061 | 493 | 0 | Full multi-byte UTF-8 single-string `.sftbc` codec round-trip (`decodeProgram_encodeProgram_universal`) & end-to-end execution |
| 12c | `CheckerSoundness.lean` | 2,725 | 325 | 0 | Universal static type, scope, exhaustiveness & return-path soundness (`checkProgram_sound`, `checked_compiled_vm_sound`) |
| 12d | `ProseSoundness.lean` | 5,900 | 960 | 0 | Universal Fluid Prose emit–parse–check round-trip & unresolve-idempotence (`parseSource_emitProgram_universal`, `emitProgram_parse_check_compile_vm_sound`) |
| 12e | `SelfHostCompiler.lean` | 10,471 | 2,537 | 0 | Formalized 10-record, 40-choice, 86-function self-hosted compiler AST `selfHostCompiler`, `selfHostSource`, WF & check proofs |
| 12f | `SelfHostCore.lean` | 1,522 | 220 | 0 | Monotonic evaluation algebra (`EvCall`/`EvPureCall`), UTF-8 `textSliceOneBased_utf8`, `textJoinList_eq_foldr`, wildcard-free AST helpers |
| 12g | `SelfHostBackend.lean` | 1,578 | 142 | 0 | Stage 4 equivalence proof: `ev_escape_text`, `ev_emit_expr`, `ev_emit_stmt`, `ev_emit_program_bc` |
| 12h | `SelfHostChecker.lean` | 2,762 | 287 | 0 | Stage 3 equivalence proof: `ev_norm_expr`, `ev_normalize_program`, `ev_check_expr`, `ev_check_program` |
| 12i | `SelfHostParser.lean` | 3,745 | 275 | 0 | Stage 2 equivalence proof: `parseTokens_preserves_noNul`, `ev_parse_program` |
| 12j | `SelfHostSoundness.lean` | 2,204 | 180 | 0 | Stage 1 Lexer (`ev_lex_source`), driver (`ev_main`), `selfHost_eval_sound`, `selfHost_stage1_vm_sound`, **`selfHost_fixpoint_theorem`**, **`selfHost_fixpoint_iterated`** |
| 13 | `Admission.lean` | 1,357 | 226 | 0 | 5-Gate `SFT.Engine` admission (`SFT-COMP-FOLDPROSE-001`), 7 real `COVERAGE.json` deps, 256-candidate forcing (`FP-CAND-00`), 520 real SHA-256 digests |
| 15 | `AutonomousTape.lean` | 1,222 | 336 | 0 | Single-fraction & reversible two-fraction Turing tape (`tapeEncode_exact`, `tapeReversible_bothDirections`), total 2-adic halting decider (`decideAutonomousTape_sound_complete`), certified multi-state TM loop perpetuity (`tmRunCertified_sound`), and `sft_halting_reconciliation` |
| 16 | `AutonomousTapeAdmission.lean` | 1,303 | 104 | 0 | 5-Gate `SFT.Engine` admission (`SFT-COMP-FOLDPROSE-TAPE-001`), 7 real `COVERAGE.json` deps (incl. `SFT-COMP-CBL-HALTING-001` & `SFT-QUANTUM-REVX-TAPE-MACHINE-006`), 256-candidate forcing (`TP-CAND-00`), 520 real SHA-256 digests |
| **Pure Total** | **24 Pure Audited Modules** | **46,035** | **8,300** | **0** | **100% Zero-Axiom Kernel-Verified Core** |
| Host Bridge | `Main.lean` | 456 | *(host bridge)* | *(outside pure core)* | One-way host OS / ARM64 `boot0` CLI (`compile`, `run`, `play`, `eval`, `check`, `emit-prose`, `sha256`, `self-test` live-verifying all 1,040 SHA-256 digests) |

FoldProse imports **147 core SFT v4 Lean modules** (1,019.3 KiB total across `SFT.Foundation`, `SFT.Mathematics`, `SFT.Computation`, `SFT.InformationScience`, `SFT.Engine`, and `SFT.Host`), making a self-contained closure of exactly **172 Lean modules** with zero external packages.

---

## 3. Theorem-by-Theorem Reference Catalog

### 3.1 SFT Value & Carrier Laws (`Values.lean`)
- `mkCount_zero_rejected` (L60): `mkCount? 0 = none` — zero cannot inhabit `Count`.
- `mkCount_pos_accepted` (L62): `0 < n → mkCount? n = some ⟨n, h⟩` — every positive natural inhabits `Count`.
- `countSubGuarded_self_rejected` (L79): `countSubGuarded c c = .error "SFT forbids subtraction yielding zero or negative"`.
- `countSubGuarded_strict_ok` (L84): `b.val < a.val → ∃ d, countSubGuarded a b = .ok d ∧ d.val + b.val = a.val`.
- `countHeldRem_le` (L103): `(countHeldRem a b).val ≤ b.val` — SFT held remainder always lies in $\{1, \dots, b\}$.
- `partFoldPreimagesExact` (L212): `∀ p : Part, partFold (partLowerPreimage p) = p ∧ partFold (partUpperPreimage p) = p`.
- `scalarCancelSelf` (L216): `∀ r : PositiveFraction, scalarAdd (FoldScalar.forward r) (FoldScalar.counter r) = FoldScalar.emptyOne`.
- `charFromCountGuarded_surrogate_rejected` (L555), `charFromCountGuarded_beyond_max_rejected` (L559), `charFromCountGuarded_never_nul` (L563): universally rules out `Char.ofNat` NUL fallback.

### 3.2 Universal Lexical Exclusions (`Lexer.lean`)
- Witness checks: `zeroLiteralRejected` (L191), `negativeLiteralRejected` (L194), `floatLiteralRejected` (L197), `positiveCountAccepted` (L200), `possessiveLexed` (L203).
- `lex_ok_no_nul` (L608) & **`lex_rejects_any_nul` (L622)**: No source containing a NUL character anywhere (even inside string literals or `#` comments) can ever be accepted by `Lexer.lex`.
- **`lex_rejects_leading_zero` (L628)** & `lex_rejects_zero_prefix` (L632): Every `'0'`-prefixed token stream is universally rejected.
- **`lex_rejects_minus_prefix` (L641)** & `lex_rejects_minus_prefix_str` (L645): Every `'-'`-prefixed token stream is universally rejected.
- **`lex_rejects_float_literal` (L688)**: Every `<posDigits>.<digit>...` floating-point numeral is universally rejected.

### 3.3 Prefix-Free Bytecode Codebook (`Bytecode.lean`)
- `opcodeCodebookPrefixFree` (L88): `prefixFree opcodeCodebook = true` over all 34 instruction and delimiter words.
- `opcodeStreamUniqueParse` (L90): Directly instantiates `SFT.InformationScience.CompressionPrefix.uniqueParse`, proving `concatenate left = concatenate right → left = right`.
- `unOpTag_roundtrip` (L151): all 24 unary ops; `binOpTag_roundtrip` (L209): all 25 binary ops.

### 3.4 Universal Compiler Soundness (`Soundness.lean`)
- `compileExpr_sound` (L232), `compileStmt_sound` (L492), `compileStmts_sound` (L600), `fuel_sound` (L655).
- **`compileProgram_sound` (L726)**:
  ```lean
  theorem compileProgram_sound (p : Program) (fuel : Nat) (io : IOState) :
      runVM (compileProgram p) fuel io = evalProgram p fuel io
  ```

### 3.5 Full Multi-Byte UTF-8 Single-String `.sftbc` Codec Round-Trip (`CodecSoundness.lean`)
- Constructive full Unicode UTF-8 round-trip: `charOfNat_eq_any` (L189), `strApp_ofList` (L326), `decode_utf8Encode` (L532), `chars_ofList_any` (L543), `string_ofList_chars` (L551).
- Exact numeral & fraction recovery: `parsePosCountText_natToText` (L918), `partFromCounts_exact` (L957), `ratioFromCounts_exact` (L970), `splitSpaces_join` (L1351).
- Arbitrary Unicode escaped text: `parsePTLine_encodeEscapedText` (L1800).
- Line-level & single-string `.sftbc` inversion: `decodeLines_encodeLines_universal` (L3464), `compile_encode_decode_run_sound` (L3480), `splitLines_encodeProgram_universal` (L4005).
- **`decodeProgram_encodeProgram_universal` (L4043)**:
  ```lean
  theorem decodeProgram_encodeProgram_universal (p : VMProgram) (hwf : WellFormedVMProgram p) :
      decodeProgram (encodeProgram p) = .ok p
  ```
- **`compile_encodeProgram_decodeProgram_run_sound` (L4053)**: Composes `decodeProgram_encodeProgram_universal` with `compileProgram_sound` for end-to-end single-string `.sftbc` execution soundness over full multi-byte UTF-8.

### 3.6 Universal Static Type, Scope, Exhaustiveness & Return-Path Soundness (`CheckerSoundness.lean`)
- Decidability bridges: `strEq_eq` (L168), `ftypeBeq_eq` (L197), `expectTy_ok_eq` (L218).
- Expression & statement preservation: `checkExpr_sound` (L1496), `checkStmt_sound` (L1903), `checkStmts_sound` (L2125).
- **`checkProgram_sound` (L2622)**: For every `p`, `p'` with `checkProgram p = .ok p'`, every `fuel`, and every `io`, `evalProgram p' fuel io` either returns `.ok out` with `HasType p'.records p'.choices out.value mainSig.retType`, or fails strictly with `IsSFTDomainOrFuelError err`—never any type error, unbound variable, unknown function, arity mismatch, missing field, non-exhaustive `Check`, or missing `Give back`.
- **`checked_compiled_vm_sound` (L2702)**: Combines `checkProgram_sound` with `compile_encodeProgram_decodeProgram_run_sound` directly on decoded `.sftbc` bytecode running on `SFT-VM`.

### 3.7 Universal Plain-English Fluid Prose Round-Trip (`ProseSoundness.lean`)
- `lex_emitProgram_eq` (L2055) & `parseTokens_emitProgramToks` (L4803).
- **`parseSource_emitProgram_universal` (L4879)**: For every `WellFormedProseProgram p` (full multi-byte UTF-8, NUL-free), `parseSource (emitProgram p) = .ok p`.
- `emitProgram_unresolveProgram` (L4992), `normalizeProgram_unresolve_idempotent` (L5775), `checkProgram_unresolve_idempotent` (L5838).
- **`parseSource_checkProgram_emitProgram_universal` (L5869)**: Emitting any checked program `p'`, re-parsing, and re-checking recovers `p'` identically.
- **`emitProgram_parse_check_compile_vm_sound` (L5881)**: Full end-to-end chain from emitted plain-English Fluid Prose through `parseSource`, `checkProgram`, `compileProgram`, `encodeProgram`, `decodeProgram`, and `runVM` matching `evalProgram p' fuel io`.

### 3.8 Machine-Checked Zero-Axiom Self-Hosted Compiler Equivalence & Fixpoint (`SelfHostCompiler`–`SelfHostSoundness`)
- `SelfHostCompiler.lean`: `selfHostCompiler_wfProse` (L10258), `selfHostCompiler_normalize` (L10450), `selfHostCompiler_checks` (L10455), `selfHostCompiler_wfVM` (L10459), `selfHostSource_parse_check` (L10463).
- `SelfHostCore.lean`: `evalCallFuel_mono` (L579), `evalWhileFuel_mono` (L583), `valBeq_encFType` (L1147), `textSliceOneBased_utf8` (L1394), `textJoinList_eq_foldr` (L1462).
- `SelfHostBackend.lean` (Stage 4): `ev_escape_text` (L591), `ev_encode_arity_of_exprs` (L709), `ev_emit_expr` (L849), `ev_emit_stmt` (L1229), `ev_emit_stmts` (L1399), `ev_join_lines_nl` (L1427), **`ev_emit_program_bc` (L1537)**.
- `SelfHostChecker.lean` (Stage 3): `ev_norm_expr` (L1346), `ev_norm_stmt` (L1604), `ev_normalize_program` (L1800), `ev_check_expr` (L2118), `ev_check_stmt` (L2526), `ev_check_stmts` (L2679), **`ev_check_program` (L2730)**.
- `SelfHostParser.lean` (Stage 2): `parseTokens_preserves_noNul` (L1192), **`ev_parse_program` (L3733)**.
- `SelfHostSoundness.lean` (Stage 1, Stage 5, Fixpoint):
  - `lex_ok_toks_noNul` (L356), `checkProgram_preserves_noNul` (L512), **`ev_lex_source` (L2009)**, **`ev_main` (L2026)**.
  - **`selfHost_eval_sound` (L2056)**: For every valid FoldProse source `src` (full multi-byte UTF-8) with `parseSource src = .ok ast` and `checkProgram ast = .ok checked`, evaluating `selfHostCompilerNorm` outputs `[encodeProgram (compileProgram checked)]`.
  - `stage1BC_decode` (L2077) & **`selfHost_stage1_vm_sound` (L2092)**: Decoding `stage1BC` and running it on `SFT-VM` with any valid FoldProse source `src` outputs the exact same `.sftbc` bytecode as Lean's reference compiler.
  - **`selfHost_fixpoint_theorem` (L2132)**: Compiling `selfHostSource` via Lean yields `stage1BC`, and running decoded `stage1BC` on `SFT-VM` with `selfHostSource` reproduces `[stage1BC]` identically.
  - **`selfHost_fixpoint_iterated` (L2199)**: For sufficient fuel `f0` and **every generation $k : \mathbb{N}$**, `iteratedStageBC f k = Except.ok stage1BC`.

### 3.9 Autonomous SFT Turing Tape & Integrated Halting Problem Resolution (`AutonomousTape.lean` & `AutonomousTapeAdmission.lean`)
- **Single-Fraction Autonomous Fold Tape**: `fold_tapeUndo` (L169), `tapeUndo_fold` (L175), `tapeBit_tapeUndo` (L195), `tapeRecovery` (L211), `tapeEncode_exact` (L233), `tapeShift_exact` (L240), `historicalTape_exact` (L244, `[1,1,0,1,1,1,0] -> 111/128`).
- **Bidirectional Reversible Two-Fraction Tape (`TapeReg := Part × Part`)**: `stepLeft_stepRight` (L308), `stepRight_stepLeft` (L318), `tapeReversible_bothDirections` (L344), `readHead_writeHead` (L351), `writeHead_preserves_rest` (L358), `writeHead_idempotent` (L363), `writeHead_readHead` (L369).
- **Total Zero-Axiom Autonomous-Tape Halting Resolution**: `tapeWalk_eq_normalizePart` (L445), `decomposeTwo_spec` (L518), `dyadic_halts_at_one` (L528), `nonDyadic_never_halts_at_one` (L551), `nonDyadic_exact_periodic_orbit` (L575), **`decideAutonomousTape_sound_complete` (L691)**, plus concrete witnesses `verdict_5_8`..`verdict_5_7` (L735–L750).
- **Multi-State Reversible SFT Turing Machines & Perpetual-Loop Certification**: `tmStepN_add` (L860), `tm_repeat_never_halts` (L917), **`tmRunCertified_sound` (L1092)**, `tmIncrementer_halts_verified` (L1139), `tmParity2_accept_verified` (L1145), `tmParity2_reject_verified` (L1150), `tmOscillator_loop_certified` (L1157), **`tmOscillator_never_halts` (L1161)**.
- **Unified Halting Reconciliation**: **`sft_halting_reconciliation` (L1181)** unifies total autonomous-tape halting decidability, certified multi-state perpetual-loop non-halting, and `SFT.Computation.HaltingBoundary.totalInternalPredictionExcluded` (`SFT-COMP-CBL-HALTING-001`).
- **5-Gate Tape Admission (`AutonomousTapeAdmission.lean`, Claim ID `SFT-COMP-FOLDPROSE-TAPE-001`)**: `tape_gate1_registration_pass` (L1209), `tape_gate2_census_pass` (L1213), `tape_gate3_decision_pass` (L1240), `tape_gate4_closure_pass` (L1264), `tape_gate5_controls_pass` (L1268), `tape_unique_survivor_is_tp00` (L1271), `tapeAllFiveGatesPass_true` (L1282), and `verifyAll520TapeCanonicalHashes` (520 live-verified canonical SHA-256 digests).

---

## 4. Five-Gate `SFT.Engine` Admission (`Admission.lean`)

Claim ID: `SFT-COMP-FOLDPROSE-001`

### Gate 1 — Registration (`gate1_registration_pass`, L1262)
- `root = [SFT-ROOT-THERE-IS-NO-NOTHING]`, `axioms = []`, `freeParameters = []`.
- Bound to **7 real `model_admitted: True` SFT-V4 claims** from `COVERAGE.json`:

| Claim ID | Verified `COVERAGE.json` Receipt Hash |
|---|---|
| `SFT-ROOT-THERE-IS-NO-NOTHING` | `sha256:711864171e4d3a2f2734f0c2890965bcd81a0228349538751a3c80699c27d669` |
| `SFT-FOUNDATION-ONE-001` | `sha256:68332624c276dc5d0ddfd568a26b95e20d7d5665fcdb7e825ff1b7b19bf1d51c` |
| `SFT-INFO-COMPRESSION-REDUNDANCY-001` | `sha256:4d46ed451a5cd3c3a19fcb9d8b8cc3c32ffc8f92a9cc1d55cfb93f331023ee07` |
| `SFT-COMP-FORM-LANGUAGE-GRAMMAR-001` | `sha256:9247a863bf580966b3db1091ef6024a0f4562506076136dce33acda2a6039d14` |
| `SFT-COMP-FORM-ABSTRACT-MACHINE-001` | `sha256:2b2471771a06a549143d109bd88b40339b476c36ab65b278fd86a7b54adbdd1b` |
| `SFT-COMP-SEM-TYPE-001` | `sha256:f62ebd67f072c2e126b16d47d16cf1982426bc5c333be0c79d9148e43a505620` |
| `SFT-COMP-SEM-COMPILATION-001` | `sha256:1d1314650abf2f20bb952ce22c2d83de00e3bb90fa515fb5f25560c3e3bb96ae` |

### Gate 2 & Gate 3 — 256-Candidate Census & Forcing (`gate2_census_pass` L1266, `gate3_decision_pass` L1293, `unique_survivor_is_foldprose` L1324)
The candidate grammar is the exact $2^8 = 256$ Cartesian product over 8 orthogonal binary design axes:

| Bit | Surviving Choice (`bit = 0`) | Eliminated Choice (`bit = 1`) | SFT Violation Cited on Elimination |
|---:|---|---|---|
| 0 | `positive_count` | `allows_zero` | Violates `SFT-ROOT-THERE-IS-NO-NOTHING` |
| 1 | `exact_part_ratio` | `ieee_float` | Violates exact SFT `Part`/`Ratio` carrier |
| 2 | `oriented_scalar` | `signed_negative` | Violates `FoldScalar` orientation ontology |
| 3 | `fluid_prose_dot_done` | `colon_indent` | Violates unambiguous Fluid Prose round-trip |
| 4 | `exhaustive_check` | `partial_match` | Violates exhaustive sum elimination |
| 5 | `one_based_index` | `zero_based_index` | Reintroduces forbidden semantic zero |
| 6 | `prefix_free_sft_vm` | `unverified_c_target` | Breaks prefix-free SFT-VM proof closure |
| 7 | `zero_axiom_proof` | `axiomatic_unproved` | Violates zero-axiom constructive derivation |

All 255 non-zero coordinates are explicitly eliminated with non-blank reasons and real canonical SHA-256 proof hashes; **`FP-CAND-00`** is proved to be the **unique survivor**.

### Gate 4 & Gate 5 — Closure Evidence & Required Controls (`gate4_closure_pass` L1317, `gate5_controls_pass` L1321, `allFiveGatesPass_true` L1335)
- **Closure**: `depthIndependent`, with `minimality = true`, `uniqueness = true`, and real canonical SHA-256 proof (`f1109b65...`) and generality (`02f2cf40...`) certificate hashes.
- **Controls**: All 4 required controls (`boundary`, `false_premise`, `tampered_artifact`, `tampered_source`) execute inside Lean and pass—explicitly including `charFromCountGuarded 55296` rejection inside the boundary control.
- **Live 520 SHA-256 Check**: `verifyAll520CanonicalHashes` (L1343) recomputes `SFT.Host.Canonical.identity` on all **520** certificate/control/trace/proof payloads at runtime inside `boot0 self-test` and checks byte-exact equality with zero placeholder hashes.
