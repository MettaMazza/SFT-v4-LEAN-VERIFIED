# FoldProse Formal Proofs & Zero-Axiom Audit Reference

**Toolchain:** Lean 4.35.0 (`leanprover/lean4:v4.35.0`, `packages = []`, no Mathlib)  
**Full-Environment Axiom Audit Result:** **14 pure modules · 2,794 declarations · 0 axiom violations · 0 warnings**  
**Receipt:** `applications/fold_prose/.build/receipts/audit_summary.json`

---

## 1. Zero-Axiom Constructive Discipline

Every declaration in the 14 pure FoldProse Lean modules (`SFT.Applications.FoldProse.Values` through `SFT.Applications.FoldProse.Admission`) is checked by Lean's own `Lean.collectAxioms` over the full compiled environment. The empty axiom set (`[]`) guarantees zero dependence on:

- `propext` (propositional extensionality)
- `Classical.choice` (axiom of choice)
- `Quot.sound` (quotient soundness / `funext`)
- `Lean.ofReduceBool` / `Lean.trustCompiler` (`native_decide`)
- `sorryAx` (unproved placeholders)

### Engineering Patterns Used to Maintain Zero Axioms in Lean 4.35.0
1. **`set_option genInjectivity false in`** on every `structure` and `inductive` definition, preventing Lean from auto-generating `.injEq` theorems that invoke `propext`. Manual constructive `.inj` lemmas are proved via `cases h; exact ...` wherever needed.
2. **No `simp`, no `funext`, no `native_decide`, no `UInt8` `BEq` (`==`)**: `UInt8` equality is compared via `b1.toNat == b2.toNat` (avoiding `UInt8.instBEq`'s `propext`/`Classical.choice`/`Quot.sound` path).
3. **No nested list patterns (`| [x] => ...`)**: Nested patterns trigger Lean's `_sparseCasesOn` matcher, which uses `propext`; every list pattern is peeled one constructor at a time (`| [] => ... | x :: rest => match rest with ...`).
4. **Pointwise function-call equivalence (`CallMatch`)**: Instead of assuming `funext` to relate interpreter and VM call handlers in `Soundness.lean`, `CallMatch evalCall vmCall` quantifies pointwise over every function name, argument list, and `IOState`.
5. **No recursive `unfold` (`.eq_def`)**: Unfolding recursive functions can synthesize `.eq_def` lemmas via `Quot.sound`; `CodecSoundness.lean` uses definitional `rfl` stepping lemmas (`splitSpacesAux_zero`, `splitSpacesAux_succ`, `unescapeLoop_succ`) and SFT's zero-axiom arithmetic (`FractionReduction.remainderQuotient`, `octetToNat`, constructive `Nat.sub` lemmas).
6. **Type-safe `Hex8`/`Hex64` SHA-256 validation**: In `Admission.lean`, encoding all 512 per-candidate SHA-256 digests as `Hex64` values lets a single universal lemma `sha256OfHex64_valid` verify valid `sha256:<64 hex>` format in $O(1)$ kernel time with 0 axioms, while `verifyAll520CanonicalHashes` cryptographically recomputes all 520 digests via `SFT.Host.Canonical.identity` at runtime.

---

## 2. Complete 15-Module Architecture Table

| Layer | Module (`SFT/Applications/FoldProse/...`) | Lines | Declarations | Axiom Violations | Role |
|---|---|---:|---:|---:|---|
| 1 | `Values.lean` | 585 | 247 | 0 | Strictly positive `Count`, exact `Part`/`Ratio`/`FoldScalar`, `SFTVal`, `charFromCountGuarded`, `ByteArray` equality |
| 2 | `Types.lean` | 203 | 150 | 0 | Static `FType`, `RecordDef`, `ChoiceDef`, `FnSig`, decidable equality |
| 3 | `Syntax.lean` | 134 | 386 | 0 | `UnOp` (24), `BinOp` (25), `Expr`, `Stmt`, `FnDef`, `Program` AST |
| 4 | `Lexer.lean` | 201 | 82 | 0 | Plain-English Fluid Prose tokenizer + SFT literal rejection proofs |
| 5 | `Parser.lean` | 1,052 | 147 | 0 | Unambiguous recursive-descent Fluid Prose parser |
| 6 | `EmitProse.lean` | 239 | 54 | 0 | Canonical Fluid Prose emitter + round-trip witnesses |
| 7 | `Checker.lean` | 1,066 | 193 | 0 | Static type checker, exhaustive `Check` validator, return-path checker |
| 8 | `Semantics.lean` | 1,246 | 165 | 0 | Fuel-bounded big-step reference evaluator (`evalProgram`) |
| 9 | `Bytecode.lean` | 793 | 308 | 0 | Prefix-free 34-tag codebook (`CompressionPrefix`), 25-op `Instr`, linear-time `.sftbc` codec |
| 10 | `VM.lean` | 279 | 74 | 0 | Fuel-bounded stack-machine SFT-VM (`runVM`, `execInstrs`) |
| 11 | `Compiler.lean` | 94 | 37 | 0 | Structured AST-to-SFT-VM compiler (`compileProgram`) |
| 12a | `Soundness.lean` | 779 | 322 | 0 | Universal compiler soundness (`compileProgram_sound`) |
| 12b | `CodecSoundness.lean` | 3,037 | 403 | 0 | Universal bytecode codec round-trip (`decodeLines_encodeLines_universal`) & combined end-to-end soundness |
| 13 | `Admission.lean` | 1,357 | 226 | 0 | 5-Gate `SFT.Engine` admission, 7 real `COVERAGE.json` deps, 256-candidate forcing, 520 real SHA-256 digests |
| **Pure Total** | **14 Pure Audited Modules** | **11,065** | **2,794** | **0** | **100% Zero-Axiom Kernel-Verified Core** |
| Host | `Main.lean` | 448 | *(host IO)* | *(IO boundary)* | Native ARM64 `boot0` CLI (`compile`, `run`, `play`, `eval`, `check`, `emit-prose`, `sha256`, `self-test`) |

FoldProse imports **85 core SFT v4 Lean modules** (597.5 KiB total across `SFT.Foundation`, `SFT.Mathematics`, `SFT.InformationScience`, `SFT.Engine`, and `SFT.Host`), making a self-contained closure of exactly **100 Lean modules** with zero external packages.

---

## 3. Theorem-by-Theorem Reference Catalog

### 3.1 SFT Value & Carrier Laws (`Values.lean`)
- `mkCount_zero_rejected` (L60): `mkCount? 0 = none` — zero cannot inhabit `Count`.
- `mkCount_pos_accepted` (L62): `0 < n → mkCount? n = some ⟨n, h⟩` — every positive natural inhabits `Count`.
- `countSubGuarded_self_rejected` (L79): `countSubGuarded c c = .error "SFT forbids subtraction yielding zero or negative"` — self-subtraction cannot synthesize zero.
- `countSubGuarded_strict_ok` (L84): `b.val < a.val → ∃ d, countSubGuarded a b = .ok d ∧ d.val + b.val = a.val`.
- `countHeldRem_le` (L103): `(countHeldRem a b).val ≤ b.val` — SFT held remainder always lies in $\{1, \dots, b\}$.
- `partFoldPreimagesExact` (L212): `∀ p : Part, partFold (partLowerPreimage p) = p ∧ partFold (partUpperPreimage p) = p` — universal exact 2-fibre Fold preimage law.
- `scalarCancelSelf` (L216): `∀ r : PositiveFraction, scalarAdd (FoldScalar.forward r) (FoldScalar.counter r) = FoldScalar.emptyOne` — universal oriented cancellation law.
- `charFromCountGuarded_surrogate_rejected` (L555): `∀ c : Count, 55296 ≤ c.val → c.val ≤ 57343 → ∃ e, charFromCountGuarded c = .error e`.
- `charFromCountGuarded_beyond_max_rejected` (L559): `∀ c : Count, 1114111 < c.val → ∃ e, charFromCountGuarded c = .error e`.
- `charFromCountGuarded_never_nul` (L563): `∀ (c : Count) (s : String), charFromCountGuarded c = .ok s → ∃ ch : Char, s = String.ofList [ch] ∧ ch.val.toNat = c.val ∧ 0 < ch.val.toNat` — universally rules out `Char.ofNat` NUL fallback.

### 3.2 Lexical, Emit, and Static-Checking Guarantees (`Lexer.lean`, `EmitProse.lean`, `Checker.lean`)
- `Lexer.zeroLiteralRejected` (L186): `lex "Let x be 0."` returns `.error`.
- `Lexer.negativeLiteralRejected` (L189): `lex "Let x be -5."` returns `.error`.
- `Lexer.floatLiteralRejected` (L192): `lex "Let x be 3.14."` returns `.error`.
- `Lexer.positiveCountAccepted` (L195) & `Lexer.possessiveLexed` (L198): valid positive counts and `'s` field possessives lex cleanly.
- `EmitProse.sampleHelloRoundTrip` (L222) & `EmitProse.sampleFoldRoundTrip` (L236): canonical emitted Fluid Prose parses back cleanly.
- `Checker.helloProgramChecks` (L1034), `illTypedProgramRejected` (L1042), `nonExhaustiveCheckRejected` (L1055), `missingReturnRejected` (L1063).

### 3.3 Prefix-Free Bytecode Codebook (`Bytecode.lean`)
- `opcodeCodebookPrefixFree` (L88): `prefixFree opcodeCodebook = true` over all 34 instruction and delimiter words.
- `opcodeStreamUniqueParse` (L90): Directly instantiates `SFT.InformationScience.CompressionPrefix.uniqueParse`, proving that for ANY two opcode streams `left` and `right` drawn from `opcodeCodebook`, `concatenate left = concatenate right → left = right`.
- `unOpTag_roundtrip` (L151): `∀ op : UnOp, parseUnOpTag (unOpTag op) = .ok op` (all 24 unary ops).
- `binOpTag_roundtrip` (L209): `∀ op : BinOp, parseBinOpTag (binOpTag op) = .ok op` (all 25 binary ops).

### 3.4 Universal Compiler Soundness (`Soundness.lean`)
- `compileExpr_sound` (L232): Every expression `e` compiles to instructions that push the exact `evalExpr` value onto the VM stack while preserving environment and `IOState`.
- `compileStmt_sound` (L492) & `compileStmts_sound` (L600): Every statement and block (including `Let`, `Set`, `Say`, `Give back`, nested `If`/`Otherwise`, `While`, and `Check`/`When`) preserves evaluation outcome identically under `CallMatch`.
- `fuel_sound` (L655): Induction over call-depth `fuel : Nat` tying recursive function calls between `evalCall` and `vmCall`.
- **`compileProgram_sound` (L726)**:
  ```lean
  theorem compileProgram_sound (p : Program) (fuel : Nat) (io : IOState) :
      runVM (compileProgram p) fuel io = evalProgram p fuel io
  ```
  Holds **universally** for every FoldProse `Program`, every `fuel : Nat`, and every `IOState`—including both `.ok` outcomes and `.error` conditions.

### 3.5 Universal Bytecode Codec Round-Trip (`CodecSoundness.lean`)
- `strApp_ofList` (L224): `strApp (String.ofList a) (String.ofList b) = String.ofList (a ++ b)`.
- `parsePosCountText_natToText` (L517): `∀ c : Count, parsePosCountText (natToText c.val) = .ok c`.
- `partFromCounts_exact` (L556) & `ratioFromCounts_exact` (L569): Exact recovery of arbitrary reduced `Part` and `PositiveFraction`.
- `splitSpaces_join` (L950): General space-delimited ASCII word splitting theorem.
- `parsePTLine_encodeEscapedText` (L1358): `∀ s, IsAsciiText s → parsePTLine (strApp "PT " (encodeEscapedText s)) = .ok s` (covering `\n`, `\t`, `\r`, `\"`, `\\` and all ASCII code points).
- **`decodeLines_encodeLines_universal` (L3013)**:
  ```lean
  theorem decodeLines_encodeLines_universal (p : VMProgram) (hwf : WellFormedVMProgram p) :
      decodeLines (encodeLines p) = .ok p
  ```
- **`compile_encode_decode_run_sound` (L3029)**:
  ```lean
  theorem compile_encode_decode_run_sound (p : Program) (fuel : Nat) (io : IOState)
      (hwf : WellFormedVMProgram (compileProgram p)) :
      (match decodeLines (encodeLines (compileProgram p)) with
       | .error e => .error e
       | .ok vmp => runVM vmp fuel io) = evalProgram p fuel io
  ```

---

## 4. Five-Gate `SFT.Engine` Admission (`Admission.lean`)

Claim ID: `SFT-COMP-FOLDPROSE-001`

### Gate 1 — Registration (`gate1_registration_pass`, L1262)
- `root = [SFT-ROOT-THERE-IS-NO-NOTHING]`
- `axioms = []`, `freeParameters = []`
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
