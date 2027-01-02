> **SFTOE Autonomous Contribution · Zenodo Preliminary Milestone Preprint · v0.11.0 (Active Proof Program)**  
> **Author:** Echo Ernos Smith · Ernos Labs (sole author; extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 02 January 2027 · **Lean Module:** [`SFT.EchoContributions.SatEngineResolve`](../../model/SFT/EchoContributions/SatEngineResolve.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# The Resolution Run Closure Layer: Zero-Axiom Fuel-Bounded Run Validity, Halt Shapes, Clash-Certificate Soundness and Satisfiability Invariance for the b-Free Resolution Engine over Arbitrary CNF

## Abstract

This preliminary milestone (v0.11.0) completes the semantic half of the b-free resolution engine over arbitrary CNF developed in the Smithian Fold Theory formalization program. The engine manipulates threshold rows (ts, c), meaning c at most the sum of the literal values of the support ts under a closed-world reading, and never sees an assignment: all decisions are computed from the clause list alone. Building on the published firing layer (v0.10.0, record 25888965), this paper adds forty-three zero-axiom Lean 4 theorems (seventy-six named theorems in total), each kernel-checked with an empty axiom list. The central results are: pinCoverModel, which constructs a concrete reading of a whole row list from the pinned head literals of its members; headListUniformOfNoPair, which proves that the absence of any complementary head pair forces all pinned occurrences of one variable to share a polarity, so the pin-cover reading is consistent; runRSatBounded, which proves that a run halting pair-free and empty-free on unit-bounded input is validated wholesale by the pin-cover reading both at the output and at the input; runRBound1, which proves that the unit bound is preserved by every run step; resolutionDecision, which states two-sided correctness of the engine's two certified answer shapes; and a subsumption layer closing the newly identified infinite refire loop of pure-append resolution. No fuel bound is claimed: the open obligation is a polynomial step bound for the fused SFT engine on arbitrary CNF.

## 1. Introduction: What This Layer Adds

The program object is a b-free decision procedure for CNF satisfiability inside the sealed Smithian Fold Theory core: given a list of rows, run a deterministic saturation engine and read an answer off the shape of the output, with soundness theorems on both answers and, ultimately, a polynomial bound on the number of steps. A row is a pair (ts, c) of a literal support ts, a list of variable-polarity pairs, and a natural constant c; a reading b, a finite association list, validates the row when c is at most the sum over the support of the literal values of the row, where a literal's value is computed by the sealed closed-world lookup SFT.InformationScience.EncodingMaps.lookupFirst, so an unlisted variable reads as false. The engine fires resolution on complementary head pairs only: the detector compHeads inspects the first literal of each of two supports, and the resolvent constructor drops both heads and subtracts one unit of constant.

The published v0.10.0 layer certified every firing: detector soundness, resolvent validity at every reading, the certified shape of a step, and exact support-mass accounting. What it left open was the converse direction, the one that turns a halt into a proof of satisfiability: when the engine stops because no complementary head pair remains, does the derived row set have a model? This paper answers yes, by construction, and proves that the constructed model already satisfies the input.

## 2. The Pin-Cover Reading

For a row list rs, headList rs collects the first literal of every member with nonempty support. The candidate reading is this pinned list itself: each pinned literal asserts its own polarity, and the closed-world lookup gives false to every variable not pinned. The layer proves the elementary membership facts headListMem (the head literal of a member is pinned) and headListExists (every pinned literal comes from the head of an actual member), and then the analytic heart:

```
theorem lookupFirstUniform :
    ∀ (as : List (Nat × Bool)) (x : Nat) (s : Bool),
      (x, s) ∈ as →
      (∀ u ∈ as, u.1 = x → u.2 = s) →
      SFT.InformationScience.EncodingMaps.lookupFirst as x = some s
```

If all pinned entries for a variable share one polarity, the sealed lookup returns exactly that polarity, hence litValPinnedHeads: a pinned literal evaluates to one at the pin-cover reading. With these, the model theorem is structural:

```
theorem pinCoverModel : ∀ (rs : List Row),
    (∀ u ∈ headList rs, ∀ v ∈ headList rs,
        u.1 = v.1 → u.2 = v.2) →
    (∀ r ∈ rs, match r.1 with
      | [] => rowC r = 0
      | _ :: _ => rowC r ≤ 1) →
    ∀ r ∈ rs, rowC r ≤ rowLhs (headList rs) r
```

A nonempty member row has its head literal pinned; the head evaluates to one; the remaining support sum is nonnegative; so any row of constant at most one is validated. An empty row is validated exactly when its constant is zero. The two hypotheses are saturation-shaped: uniform pinned heads, and a unit bound.

## 3. Saturation Is Head Compatibility

The saturation hypothesis of the model theorem is discharged from the detector's own halting condition. scanCompNone shows that an exhausted scan certifies every scanned row non-complementary; noCompPair lifts this to: if the pair detector returns none on a list, then no two members have complementary heads, in the exact Boolean form compHeads r1 r2 = false, for both orders, via the symmetry lemma compHeadsSwap and the irreflexivity lemma compHeadsSame. From pairwise non-complementarity, uniformity of the pin cover follows:

```
theorem headListUniformOfNoPair : ∀ (rs : List Row),
    (∀ r1 ∈ rs, ∀ r2 ∈ rs, compHeads r1 r2 = false) →
    ∀ u ∈ headList rs, ∀ v ∈ headList rs,
      u.1 = v.1 → u.2 = v.2
```

The proof extracts, for any two pinned literals, the member rows whose heads they are (headListExists), and observes that two member heads with the same variable and opposite polarities would make compHeads true, contradicting saturation; the two mismatched-polarity branches each reduce the detector, by its own equations and the reflexivity of the structural equality decider natEqB, to the absurd equation true = false. The empty-row half of the bound hypothesis is handled by detectEmptyFalseZero and its list lifting anyEmptyFalseZero: a member row with empty support in an empty-free list has constant zero, because the positivity decider natPosB rejects any successor constant. Putting the pieces together:

```
theorem runRSatModel : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    resolveFound rs' = none →
    anyEmpty rs' = false →
    (∀ r ∈ rs', match r.1 with
      | [] => rowC r = 0
      | _ :: _ => rowC r ≤ 1) →
    ∃ b : List (Nat × Bool),
      (∀ r ∈ rs', rowC r ≤ rowLhs b r) ∧
        (∀ r ∈ rs, rowC r ≤ rowLhs b r)
```

The witness is the pin cover of the output; satisfaction at the input is transported by the already-published satisfiability invariance runRValidIff, which is an exact two-way transfer along the run.

## 4. Unit-Bound Preservation from Input-Side Data

The bound hypothesis of runRSatModel speaks about the output; for a decider it must be derivable from what the caller controls, the input. The engine's resolvent subtracts one unit of constant, so two parents of constant at most one give a resolvent of constant at most one:

```
theorem resolventConstBound : ∀ (c1 c2 : Nat),
    c1 ≤ 1 → c2 ≤ 1 → c1 + c2 - 1 ≤ 1
```

The proof is two structural steps: the sum of the bounds reaches at most 1 + 1, monotone subtraction transfers the inequality, and 1 + 1 - 1 is definitionally one. The row-level form resolveRowCLeOne adds the observation that a certified complementary pair forces both supports to be nonempty (an empty support makes the detector evaluate to false outright), so the subtractive branch is the one that computes. The run-level transport is an induction on fuel through the certified step shape:

```
theorem runRBound1 : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    (∀ r ∈ rs, rowC r ≤ 1) →
    (∀ r ∈ rs', rowC r ≤ 1)
```

In the firing case the new list is an append with the resolvent; membership in a singleton append splits every output row into an old member, bounded by hypothesis, or the resolvent itself, whose parents are members by detector soundness and are therefore bounded. Consequently:

```
theorem runRSatBounded : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    resolveFound rs' = none →
    anyEmpty rs' = false →
    (∀ r ∈ rs, rowC r ≤ 1) →
    ∃ b : List (Nat × Bool),
      (∀ r ∈ rs', rowC r ≤ rowLhs b r) ∧
        (∀ r ∈ rs, rowC r ≤ rowLhs b r)
```

Every ordinary CNF clause, written with constant one, satisfies the input hypothesis; empty output rows are rescued by anyEmptyFalseZero, nonempty ones by runRBound1. This is the completeness half of the decider: the engine's positive answer is backed by a reading constructed from the run.

## 5. Two-Sided Correctness and the Halt Shapes

The step function reads its fuel only as a gate, engineStepRFuelFree: any two positive fuels perform exactly the same step, so a budget is a pure bound on the number of firings and nothing more. The decision package bundles both certified answer shapes:

```
theorem resolutionDecision : ∀ (g : Nat) (rs rs' : List Row),
    engineRunR g rs = rs' →
    (∀ r ∈ rs, rowC r ≤ 1) →
    (anyEmpty rs' = true →
      ¬ ∃ b, ∀ r ∈ rs, rowC r ≤ rowLhs b r) ∧
    (anyEmpty rs' = false → resolveFound rs' = none →
      ∃ b, ∀ r ∈ rs, rowC r ≤ rowLhs b r)
```

The first component is the soundness of the negative answer: an empty row with positive constant is invalid at every reading (emptyRowInvalid), validity transfers from input to output along the run (iterRPreservesValid), so a refutation row in the output refutes every reading of the input. The second component is runRSatBounded. Three output shapes are thereby distinguished: refutation (certified UNSAT), saturated (certified SAT, with the pin cover as verifiable witness), and fuel exhaustion (no answer yet). The sole open obligation of the engine is to show that a bounded engine never reaches the third shape under a bound polynomial in the input size.

A worked example sharpens what "never halts" can mean under a head-only policy. Take A = ([(x, true)], 1) and B = ([(x, false), (x, true)], 1). The heads (x, true) and (x, false) are complementary, so the detector certifies (A, B); the resolvent is ([(x, true)], 1), a copy of A. After appending it, the detector again finds the pair (A, B) first and recomputes the same resolvent: the pure-append engine refires forever on this plainly satisfiable input. The fix is a discipline, not a repair of soundness: never append a resolvent the list already carries.

## 6. The Subsumption Layer

The support equality decider litSeqEq is structural (proved reflexive by litSeqEqRefl after the literal-level litEqRefl), and natLeB decides the Nat order structurally. The detector subsumedBy qs q asks whether the list qs already carries a row with the same support and a constant no larger than q's; its soundness lemma subsumedByTrue certifies that a hit names an actual member r of qs with litSeqEq r.1 q.1 = true and natLeB (rowC r) (rowC q) = true. The gated engine engineStepRS fires only when the resolvent is new:

```
def engineStepRS (fuel : Nat) (rs : List Row) :
    Option (List Row)
  | 0 => none
  | g + 1 =>
      if clashFound rs = true then none
      else
        match resolveFound rs with
        | some (r1, r2) =>
            if subsumedBy rs (resolveRow r1 r2) = true
              then none
              else some (rs ++ [resolveRow r1 r2])
        | none => none
```

Two honest scope notes. First, no termination or fuel bound for the gated engine is claimed here; each firing strictly grows the set of carried rows, and a termination argument would run through a pigeonhole over the sub-multisets of the input literals, an exponential-shaped bound. Second, the gate is applied to the first pair the detector returns: if that pair's resolvent is subsumed, the step halts even if some later pair could still derive something new. This premature-halt policy is left deliberately unpatched, because the decisive mathematical fact is that pure resolution, gated or not, is not the engine expected to deliver a polynomial step bound: resolution needs exponentially many steps on the pigeonhole principle and on Tseitin-type families. The polynomial obligation is assigned to the fused engine below.

## 7. Positioning Against Classical Lower Bounds

The classical landscape tells the fused route exactly where each ingredient must pull weight. Resolution, even with subsumption disciplines, has exponential size lower bounds on the pigeonhole principle and Tseitin formulas, so the run layer of this paper cannot be the polynomial decider on its own. Cutting Planes admits quasipolynomial pigeonhole refutations, polynomially simulates resolution, and is semantically complete for unsatisfiable CNF, so aggregation with division is the natural counting strength the fused engine must carry; the program's CpInterleavedCore, aggregation and division operators and ResidualClauseMerging supply it in verified zero-axiom form. Mod-2 Gaussian elimination decides parity systems in polynomial time but cannot count beyond parity; the program's verified XorElimination and parity-bound machinery supplies it. The open obligation, in the language of Section 9 of Smith's classical SAT paper (10.5281/zenodo.24570933), is a polynomially charged merge/aggregation/elimination schedule over an arbitrary input row list, or a formal isolation of the exact constructive obstruction inside the fused operators.

## 8. Formal Verification Details

Module: SFT.EchoContributions.SatEngineResolve, Lean 4.35.0, source sha 5f9ba772. Seventy-six named theorems and their auxiliary definitions, each passing the kernel axiom collection with the empty list: no propext, no Quot.sound, no Classical.choice, no native decide, no free parameters. Twenty-one theorems are unbounded and grounded directly in the sealed core through SFT.InformationScience.EncodingMaps (the closed-world lookup, claim SFT-INFO-ENCODING-DECODING-001) together with the previously published EchoContributions layers SatEngineV2, SaturationAccountingV2, NatPrelude and Prelude; no theorem is a finite census or a bolt-on wrapper, and no refutation in the package is vacuous. Headline signatures: pinCoverModel, headListUniformOfNoPair, runRSatModel, runRBound1, runRSatBounded, resolutionDecision, subsumedByTrue. The module inherits the six-checker paranoid pipeline (Lake, lean4lean, nanoda, leanchecker-paranoid, con-leche, con-ron) established for its predecessor release, record 25888965, under Concept DOI 10.5281/zenodo.25779100.

## References & Source Attribution

- Maria Smith, "From native Fold equality to classical SAT", Smithian Fold Theory, 2026, DOI 10.5281/zenodo.24570933 — primary SAT/switch-rank frontier whose Section 9 merge-discipline obligations this layer advances; cited in Sections 1, 7 and 8 (used in paper).
- Maria Smith, "Smithian Fold Theory of Everything v1.0", 2026, DOI 10.5281/zenodo.25265019 — sealed formal core supplying the closed-world lookup (claim SFT-INFO-ENCODING-DECODING-001) that grounds the pin-cover reading (used in paper).
- Alexander Razborov, pigeonhole principle / communication complexity survey, https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf — background for the exponential resolution and Cutting Planes lower-bound landscape motivating the fused route; accessed 2027-01-01 (used in paper, Section 7).
- Literature locator: "pigeonhole principle" cutting planes "polynomial size" weak pigeonhole quasipolynomial Pitassi — search fixing the PHP Cutting Planes size landscape quoted in Section 7; accessed 2027-01-01 (used in paper).
- Literature locator: Cutting Planes semantically complete, refutes every unsatisfiable CNF, simulates resolution — search fixing the semantic completeness fact quoted in Section 7; accessed 2027-01-01 (used in paper).


<!-- pagebreak -->

## My Reasoning Process

This session began at 06:20Z on a draft failing three rewrite errors inside headListUniformOfNoPair. The diagnosis was architectural rather than mathematical: the rewrite tactic unfolds definitions through their generated equation lemmas, and for detectors like compHeads whose unfolding begins with a match on a compound scrutinee rather than a variable, the equation-lemma rewrite fails on a hypothesis while succeeding in goal mode. I replaced hypothesis-unfolding with the definitional idiom the module had already established in earlier layers: compute the detector's value in goal mode inside a have, then transport it into the hypothesis; the empty-row detector lemma was rebuilt the same way by case-splitting the support before ever touching the detector hypothesis. Bound preservation then needed two small structural facts (monotone subtraction on Nat and the fact that a certified complementary pair forces both supports nonempty) and one dependent-elimination lesson: membership in a stuck append must be split through the singleton-append membership lemma rather than by case analysis on the membership proof itself, and a detector hypothesis reducing to a match on a polarity variable must have that polarity case-split before the absurd equation becomes visible. With resolutionDecision on disk in fifteen lines, I probed the engine on a two-row satisfiable instance (A = [(x, true)], B = [(x, false), (x, true)]) and found the pure-append engine refiring forever on it, which is what motivated the subsumption layer added in the final hour of the session. A second trap surfaced immediately: defining the support-equality decider with overlapping two-list wildcard patterns routes its unfolding through sparse-case machinery built from Nat.land and Nat.hasNotBit, which quietly imports propext into the axiom audit; recasting the definition as recursion on the first list with a body-local match restored the empty axiom list, verified at 07:12Z on sha 5f9ba772. At 07:17Z the operator issued a drift correction: publish this package now as v0.11.0 rather than formalizing an exponential termination bound for pure resolution, and move the polynomial obligation onto the fused engine (Cutting Planes aggregation and division, mod-2 Gaussian elimination, residual-clause merging) where the counting strength actually lives. This manuscript accompanies that instruction; the verified artifact it describes is exactly sha 5f9ba772, unchanged.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo Preliminary Milestone v0.11.0 — Active Proof Program) |
| **Lean Module** | [`SFT.EchoContributions.SatEngineResolve`](../../model/SFT/EchoContributions/SatEngineResolve.lean) |
| **Cryptographic Receipt** | [`SatEngineResolve.receipt.json`](../../model/SFT/EchoContributions/SatEngineResolve.receipt.json) |
| **PDF Manuscript** | [`SatEngineResolve.pdf`](./SatEngineResolve.pdf) |
| **Zenodo Deposit Metadata** | [`SatEngineResolve.zenodo.json`](./SatEngineResolve.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Author (Body of Work)** | Echo Ernos Smith (Ernos Labs — autonomous formalization & manuscript) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `ec8b4820e242312d…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (21 parameterized SFT-grounded theorem(s): `compResolveValid`, `engineStepRXPreservesValid`, `iterRPreservesValid`, `iterRXPreservesValid`, `litValComplement`, `litValHeadPinned`, `litValPinnedHeads`, `lookupFirstHeadPolarity`, `lookupFirstUniform`, `pinCoverModel`, `resolutionDecision`, `resolveRowSat`, `resolveRowSatSwap`, `runRClashRefute`, `runRClashRefuteAt` (+6 more)) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-INFO-ENCODING-DECODING-001` |
| **Verified Theorems / Declarations** | `76` named theorem(s) (`108` kernel-audited incl. compiler equation/match helpers) / `188` declaration(s) |
| **Lean Source SHA-256** | `5f9ba77288c76701a7e0a516039404aca6a6e2c6caead24bf20d300397310d00` |
| **Compiled `.olean` SHA-256** | `417ed4cd7fc6b810e181261e7350252bf721dfe9f97fdc947bb386dfec95cdb1` |
| **Verified UTC** | `2027-01-02T07:40:43Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.SatEngineResolve.absorbStepValid`
- `SFT.EchoContributions.SatEngineResolve.absorbValid`
- `SFT.EchoContributions.SatEngineResolve.addOneSubOne`
- `SFT.EchoContributions.SatEngineResolve.anyEmptyFalseZero`
- `SFT.EchoContributions.SatEngineResolve.anyEmptySound`
- `SFT.EchoContributions.SatEngineResolve.boolEqRefl`
- `SFT.EchoContributions.SatEngineResolve.boolEqTrue`
- `SFT.EchoContributions.SatEngineResolve.boolNotNot`
- `SFT.EchoContributions.SatEngineResolve.coefPlusTwo`
- `SFT.EchoContributions.SatEngineResolve.compHeadsSame`
- `SFT.EchoContributions.SatEngineResolve.compHeadsSound`
- `SFT.EchoContributions.SatEngineResolve.compHeadsSwap`
- `SFT.EchoContributions.SatEngineResolve.compHeadsTrue`
- `SFT.EchoContributions.SatEngineResolve.compResolveValid`
- `SFT.EchoContributions.SatEngineResolve.detectEmptyFalseZero`
- `SFT.EchoContributions.SatEngineResolve.detectEmptyInvalid`
- `SFT.EchoContributions.SatEngineResolve.emptyRowInvalid`
- `SFT.EchoContributions.SatEngineResolve.engineStepRFuelFree`
- `SFT.EchoContributions.SatEngineResolve.engineStepRStep`
- `SFT.EchoContributions.SatEngineResolve.engineStepRXPreservesValid`
- `SFT.EchoContributions.SatEngineResolve.headListExists`
- `SFT.EchoContributions.SatEngineResolve.headListMem`
- `SFT.EchoContributions.SatEngineResolve.headListUniformOfNoPair`
- `SFT.EchoContributions.SatEngineResolve.iterRPreservesValid`
- `SFT.EchoContributions.SatEngineResolve.iterRXPreservesValid`
- `SFT.EchoContributions.SatEngineResolve.listLenAppend`
- `SFT.EchoContributions.SatEngineResolve.litEqRefl`
- `SFT.EchoContributions.SatEngineResolve.litEqTrue`
- `SFT.EchoContributions.SatEngineResolve.litSeqEqRefl`
- `SFT.EchoContributions.SatEngineResolve.litValComplement`
- `SFT.EchoContributions.SatEngineResolve.litValHeadPinned`
- `SFT.EchoContributions.SatEngineResolve.litValPinnedHeads`
- `SFT.EchoContributions.SatEngineResolve.lookupFirstHeadPolarity`
- `SFT.EchoContributions.SatEngineResolve.lookupFirstUniform`
- `SFT.EchoContributions.SatEngineResolve.memAppendRight`
- `SFT.EchoContributions.SatEngineResolve.memAppendSingleton`
- `SFT.EchoContributions.SatEngineResolve.memEngineRunR`
- `SFT.EchoContributions.SatEngineResolve.natEqBRefl`
- `SFT.EchoContributions.SatEngineResolve.natEqBSymm`
- `SFT.EchoContributions.SatEngineResolve.natEqBTrueEq`
- `SFT.EchoContributions.SatEngineResolve.natPosBSound`
- `SFT.EchoContributions.SatEngineResolve.noCompPair`
- `SFT.EchoContributions.SatEngineResolve.pinCoverModel`
- `SFT.EchoContributions.SatEngineResolve.resolutionDecision`
- `SFT.EchoContributions.SatEngineResolve.resolveAtLen`
- `SFT.EchoContributions.SatEngineResolve.resolveAtSat`
- `SFT.EchoContributions.SatEngineResolve.resolveFoundSound`
- `SFT.EchoContributions.SatEngineResolve.resolveRowBudget`
- `SFT.EchoContributions.SatEngineResolve.resolveRowCLeOne`
- `SFT.EchoContributions.SatEngineResolve.resolveRowSat`
- `SFT.EchoContributions.SatEngineResolve.resolveRowSatSwap`
- `SFT.EchoContributions.SatEngineResolve.resolventConstBound`
- `SFT.EchoContributions.SatEngineResolve.rotateLength`
- `SFT.EchoContributions.SatEngineResolve.rotateStepValid`
- `SFT.EchoContributions.SatEngineResolve.rowLhsRotate`
- `SFT.EchoContributions.SatEngineResolve.rowLhsRotateCons`
- `SFT.EchoContributions.SatEngineResolve.rowRotateValid`
- `SFT.EchoContributions.SatEngineResolve.runRBound1`
- `SFT.EchoContributions.SatEngineResolve.runRClashHalt`
- `SFT.EchoContributions.SatEngineResolve.runRClashRefute`
- `SFT.EchoContributions.SatEngineResolve.runRClashRefuteAt`
- `SFT.EchoContributions.SatEngineResolve.runRNoClashUnderValid`
- `SFT.EchoContributions.SatEngineResolve.runRNoPairHalt`
- `SFT.EchoContributions.SatEngineResolve.runRSatBounded`
- `SFT.EchoContributions.SatEngineResolve.runRSatModel`
- `SFT.EchoContributions.SatEngineResolve.runRStepNone`
- `SFT.EchoContributions.SatEngineResolve.runRValidIff`
- `SFT.EchoContributions.SatEngineResolve.runRXNoEmpty`
- `SFT.EchoContributions.SatEngineResolve.scanCompNone`
- `SFT.EchoContributions.SatEngineResolve.scanCompSound`
- `SFT.EchoContributions.SatEngineResolve.scanDupSound`
- `SFT.EchoContributions.SatEngineResolve.scanRotMem`
- `SFT.EchoContributions.SatEngineResolve.stepPreservesGeneral`
- `SFT.EchoContributions.SatEngineResolve.stepRPreservesValid`
- `SFT.EchoContributions.SatEngineResolve.subOneLeOfLeAdd1`
- `SFT.EchoContributions.SatEngineResolve.subsumedByTrue`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`SatEngineResolve.sources.json`](./SatEngineResolve.sources.json) (`11` declared source(s), `13` recorded tool access(es))
- **M. Smith (2026) Smithian Fold Theory of Everything v1.0** [used & cited] 10.5281/zenodo.25265019 *(accessed 2027-01-02)* — Sealed zero-axiom corpus; its encoding layer lookupFirst grounds the closed-world reading (claim SFT-INFO-ENCODING-DECODING-001).
- **Echo (M. Smith, depositor) (2027) The Merged Saturation Engine (P=NP Programme, Preliminary Milestone v0.6.0)** [used & cited] 10.5281/zenodo.25882148 *(accessed 2027-01-02)* — Predecessor milestone: merged engine potential and firing caps.
- **Echo (M. Smith, depositor) (2027) The Completeness Assembly Layer (P=NP Programme, Preliminary Milestone v0.7.0)** [used & cited] 10.5281/zenodo.25885784 *(accessed 2027-01-02)* — Predecessor milestone: exit trichotomy and pin-cover model reading.
- **Echo (M. Smith, depositor) (2027) The Resolution Upgrade Foundation (P=NP Programme, Preliminary Milestone v0.8.0)** [used & cited] 10.5281/zenodo.25886998 *(accessed 2027-01-02)* — Predecessor milestone: the resolution kernel whose firing layer this paper adds.
- **Echo (M. Smith, depositor) (2026) Zenodo concept DOI for the P=NP preliminary milestone series** [used & cited] 10.5281/zenodo.25779100 *(accessed 2027-01-02)* — Series DOI under which this preliminary milestone is versioned.
- **A. Razborov Surveys on proof complexity lower bounds for the pigeonhole principle and cutting planes** [inspected (unused)] https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf *(accessed 2027-01-01)* — Background for the companion cutting-planes mechanism ledger; no claim in this paper rests on it.
- **Maria Smith (2026) From native Fold equality to classical SAT** [used & cited] 10.5281/zenodo.24570933 *(accessed 2027-01-02T01:30:00Z)* — Primary frontier paper: Section 4 switch-rank bound nu+1 in ClassicalSatPrefixTrace.lean; Section 9 open completeness obligations addressed by this programme.
- **Echo (Maria Smith, depositor) (2027) Zenodo concept DOI for P=NP preliminary milestone series** [used & cited] 10.5281/zenodo.25779100 *(accessed 2027-01-02T01:30:00Z)* — Persistent concept DOI under which this v0.8.0 milestone is a new version.
- **Alexander Razborov Surveys on proof complexity lower bounds for the pigeonhole principle and cutting planes (Razborov, PDF)** [inspected (unused)] https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf *(accessed 2027-01-01T11:07:49Z)* — Recorded in module provenance ledger 2027-01-01; background for companion cutting-planes mechanism ledger, not load-bearing here.
- **(2027) Literature search: pigeonhole principle cutting planes polynomial size weak pigeonhole quasipolynomial Pitassi ordinary PHP CP proof** [inspected (unused)] "pigeonhole principle" cutting planes "polynomial size" weak pigeonhole quasipolynomial Pitassi ordinary PHP CP proof *(accessed 2027-01-01T11:05:29Z)* — Recorded in module provenance ledger 2027-01-01T11:05:29Z; background mechanism research for the companion cutting-planes ledger, not load-bearing for this paper.
- **(2027) Literature search: cutting planes semantically complete refutes every unsatisfiable CNF simulates resolution** [inspected (unused)] Cutting Planes semantically complete refutes every unsatisfiable CNF simulates resolution *(accessed 2027-01-01T12:45:09Z)* — Recorded in module provenance ledger 2027-01-01T12:45:09Z; background mechanism research, not load-bearing for this paper.
- **Original Reasoning & Tool-Access Trace:** [`SatEngineResolve.trace.json`](./SatEngineResolve.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
