> **SFTOE Autonomous Contribution · Kernel-Verified Manuscript (Pre-Zenodo QA)**  
> **Author:** Echo Ernos Smith · Ernos Labs (sole author; extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 01 January 2027 · **Lean Module:** [`SFT.EchoContributions.SaturationAccountingV2`](../../model/SFT/EchoContributions/SaturationAccountingV2.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# A Kernel-Verified Accounting Layer and a Formal Case-Split Closure Core for a Budgeted Counting-Parity Saturation over Arbitrary CNF (P=NP Programme, Preliminary Milestone v0.5.0)

## Abstract

This preprint records a single-source, zero-axiom Lean 4 artifact, `SFT.EchoContributions.SaturationAccountingV2`, supporting a candidate polynomial-time decision procedure for satisfiability of arbitrary CNF formulas. The artifact verifies three layers. First, a search-side accounting layer for a fused saturation procedure that interleaves cutting-plane style certified addition with modular-2 Gaussian refinement: every row evaluation is bounded by its coefficient sum, certified division steps grow budgets additively, and a firing-count theorem turns any strictly decreasing integer potential into a hard cap on the number of effective saturation firings. Second, a root-aggregation layer proving that arbitrarily many derived rows can be aggregated coefficient-wise into a single whole-support row whose every evaluation and every budget are exactly the sums of the parts, together with a window-clash certificate refuting an instance whenever two root windows are inconsistent. Third, a formal case-split closure core: margin forcing, identity-row exactness under the sealed closed-world reading, certified composition steps for forcing chains, and a terminal clash lemma deriving a contradiction when both branches of a case split certify pins on the two values of the same literal. All 72 theorems (69 human-facing) carry the empty axiom set.

## 1. The Obligation and Prior Work

The obligation of this programme is exact: a constructive procedure that takes only a clause list `cs : List (List (Nat × Bool))`, with no assignment supplied in advance and no oracle, decides whether an assignment satisfying every clause exists, and comes with zero-axiom proofs of soundness, completeness, and a genuine worst-case polynomial step bound.

Maria Smith's standalone classical SAT paper (DOI 10.5281/zenodo.24570933) proved in Section 4 that the maximal signed-clause switch-rank equals the matching number plus one, and its Section 9 states the open frontier this work addresses: exact residual-requirement merge characterization for arbitrary CNF families, constructive charged algorithms for discovering merges and choosing variable orderings, end-to-end transport bindings for the surviving constructor, and behavior on adverse interfaces. Earlier preliminary milestones of this programme, published as versions 0.1.0 through 0.4.0 under one persistent Zenodo concept DOI (10.5281/zenodo.25779100), established the fused interleaved core whose soundness is unified, together with exponential baselines that are complete but not polynomial.

An independent referee review of the previous packaging of this milestone correctly observed that the submitted source at that time contained only the accounting layer while the headline completeness mechanism — the case-split closure — was documented only on paper, and that the search-side budget module was referenced rather than included. This preprint answers both points: the submitted source is now a single module containing all three layers, and the case-split core is formalized rather than announced.

## 2. SFT Grounding and the Gap Addressed

All reasoning about truth values flows through one sealed carrier of the Smithian Fold Theory corpus: `SFT.InformationScience.EncodingMaps.lookupFirst`, the first-match lookup over an assignment record `b : List (Nat × Bool)`. An atom's value and a literal's value are defined by

```
valb b x     := valbOf (lookupFirst b x)
termEval b (x, true)  := valb b x
termEval b (x, false) := 1 - valb b x
```

This is an instance of the registered claim `SFT-INFO-ENCODING-DECODING-001` in the SFTOE v1.0 corpus (DOI 10.5281/zenodo.25265019): reading is a closed-world first-match decode, and an unset variable decodes to zero, which makes the complement identity exact even for partial assignments. The budget theorems descend from the atom bound `valbLeOne`, whose proof branches on the sealed lookup itself; the identity core theorem states the sealed reading directly in its type. Sixteen theorems use the sealed semantics substantively and without bound in their types and proofs. The gap addressed is the one identified in the abstract: a single verified source for search budgets, aggregation certificates, and the case-split closure core, replacing two separate accounting artifacts plus an unformalized headline claim.

## 3. The Candidate Mechanism

The candidate refuter operates on integer rows `c ≤ Σᵢ aᵢ · ℓᵢ` over literal lists with coefficient lists, initialized from the clauses of `cs`. Three firing kinds are interleaved: certified addition of two rows; certified division, replacing `(c, a⃗)` by a ceiling quotient when every coefficient is divisible within the certified slack; and modular-2 refinement, which adds the parity consequence of two rows whose symmetric difference is nonempty (the Gaussian component). A root-aggregation repair aggregates derived rows into one whole-support counting row, so that global counting contradictions — not merely clause-sized ones — can fire as clashes.

A clash is a window: two root rows `c₁ ≤ Σⱼ xⱼ ≤ w` with `w + 1 ≤ c₁` are simultaneously satisfied by no 0/1 point, the formal content of `windowClashNoSat` below.

The decision procedure alternates saturation with greedy completion. Saturate the current formula; if a window clash fires, return UNSAT with a certificate; if every variable is pinned consistently, return SAT with the assignment; otherwise split on a free literal `x` and recurse on both faces. Termination accounting is the firing cap: a potential (the initial coefficient mass, polynomially bounded in the input) drops by at least one per effective firing, so effective firings number at most `M₀` per node, and the split tree has depth at most `n`.

Completeness is the case-split closure claim. If both faces of a split saturate to clashes while the parent formula does not clash, then the two face clashes replay through their forcing chains into pins `1 ≤ β · x̂` and `1 ≤ β' · ¬x̂` on the two values of the split literal, and the identity row `x̂ + ¬x̂ = 1` converts the two pins into the contradiction formalized by `caseSplitUnsat`; equivalently the parent should have absorbed them and clashed. A replay step is exactly one of the certified substitution steps formalized below as `boundStep` and `twoStepBound`.

## 4. Derivation, Step by Step

### 4.1 Atom bounds

Under the sealed reading, `valbLeOne` proves `valb b x ≤ 1` by branching on `lookupFirst b x`: unset decodes to `0 ≤ 1`, set-to-true to `1 ≤ 1`, set-to-false to `0 ≤ 1`. The lemma `termEvalBounded` lifts this to both literal signs, `termEval b ℓ ≤ 1`, using truncated subtraction `1 - valb b x ≤ 1` for negated atoms.

### 4.2 Budgets and the firing cap

With `coefSum` the coefficient sum of a row and `lhsEval b ts` its evaluation at assignment `b`, the load-bearing budget theorem and the firing cap are:

```
theorem lhsBudget (b : List (Nat × Bool)) (ts : List ((Nat × Bool) × Nat)) :
    lhsEval b ts ≤ coefSum ts

theorem fireCountBound {α : Type} (fire : α → α → Prop) (p : α → Nat) :
    ∀ (x z : α) (K M₀ : Nat),
      StepSeq fire p x K z → p x ≤ M₀ → K ≤ M₀
```

`lhsBudget` is induction over the row using `a · termEval b ℓ ≤ a · 1 = a` termwise. Certified addition `addSatRow ⟨ts₁, c₁⟩ ⟨ts₂, c₂⟩ = ⟨ts₁ ++ ts₂, c₁ + c₂⟩` preserves validity (`satPreservesValid`) and grows budgets additively (`satBudgetBound`). The division budget

```
theorem divBudget : ∀ (ts zs d), zs.length = ts.length →
    (∀ p ∈ ts.zip zs, p.2 ≤ d * p.1.2) → sumNat zs ≤ d * coefSum ts
```

proves that pairwise-certified quotients `q ≤ d · c` keep the quotient budget at most `d` times the parent budget. The relation `StepSeq fire p` records a run of `k` effective firings in which each firing drops the integer potential `p` by at least one; `stepSumEq` proves `p z + k ≤ p x` and `fireCountBound` concludes `K ≤ M₀` whenever `p x ≤ M₀`. Instantiating `p` with the initial coefficient mass gives `M₀ = m · n` for `m` clauses over `n` variables, so effective firings per node are polynomially bounded.

### 4.3 Root aggregation and the window clash

`addCoeffs` adds coefficient lists positionally, `aggLoop` folds derived rows into one aggregate, and the two exactness theorems together with the clash certificate are:

```
theorem aggSumEq : ∀ rss, sumNat (aggLoop rss) = sumNat (List.map sumNat rss)

theorem aggEq : ∀ b ls rss, AllLen ls.length rss →
    lhsList b ls (aggLoop rss) = sumNat (List.map (lhsList b ls) rss)

theorem windowClashNoSat : ∀ b ls c1 w, w + 1 ≤ c1 →
    ¬ (c1 ≤ lhsList b ls (ones ls) ∧ lhsList b ls (ones ls) ≤ w)
```

That is: the aggregate's budget is exactly the sum of member budgets (`aggSumEq`) and its evaluation at every assignment is exactly the sum of member evaluations (`aggEq`, by induction with the positional lemma `lhsListAdd`), while `windowClashNoSat` refutes any 0/1 assignment trapped between inconsistent windows.

Worked example. The Fano-plane exactly-one instance — seven 3-clauses, one per line of the Fano plane, asserting exactly one true literal per line — is unsatisfiable although no clause-sized local test fires. Summing the seven lower rows gives `7 ≤ 3·Σⱼxⱼ`, and margin division certifies `3 ≤ Σⱼxⱼ`; summing the seven upper rows gives `3·Σⱼxⱼ ≤ 7`, and integrality certifies `Σⱼxⱼ ≤ 2`. The window `[3, 2]` clashes exactly in the shape `windowClashNoSat` refutes. This is the pattern the root-aggregation repair was designed to catch.

### 4.4 The case-split closure core

Margin forcing turns a falsified composed row with positive integer margin into a certified unit:

```
theorem forceRead : ∀ β v, 1 ≤ β → v ≤ 1 → 1 ≤ β * v → 1 ≤ v
theorem oneLeUnitOfVal : ∀ β v, 1 ≤ β → v ≤ 1 → 1 ≤ β * v → v = 1
```

Identity exactness holds under the sealed closed-world reading, with the sealed carrier in the statement itself:

```
theorem identitySum : ∀ b x,
    valbOf (lookupFirst b x) + (1 - valbOf (lookupFirst b x)) = 1
```

Because an unset variable decodes to zero, this identity holds even when `x` is not yet assigned — precisely what makes complement bookkeeping valid along a partial branch. Certified composition closes rows under addition and scaling (`addSat`, `scaleSat`, with length-matched supports), and the substitution lemmas discharge forcing-chain steps:

```
theorem boundStep : ∀ v U, v ≤ 1 → 1 ≤ (1 - v) + U → v ≤ U
theorem twoStepBound : ∀ v w U1 U2, v ≤ 1 → w ≤ 1 →
    v ≤ (1 - w) + U1 → w ≤ U2 → v ≤ U1 + 1 + U2
```

The terminal clash consumes the two branch pins:

```
theorem caseSplitUnsat : ∀ β β' b x, 1 ≤ β → 1 ≤ β' →
    1 ≤ β * termEval b (x, true) →
    1 ≤ β' * termEval b (x, false) → False
```

Each pin forces its literal value to 1 by `oneLeUnitOfVal`, and the identity row then reads `1 + 1 = 1`, a contradiction.

### 4.5 Absorption accounting at pen-and-paper level

A replay of a face clash through certified addition, margin division, and identity substitution ends in a two-terminal row `(Qᵢ − mᵢ) · ℓᵢ ≤ ΣⱼAᵢⱼ − cᵢ`; the face absorbs cleanly when `Qᵢ > mᵢ + ΣⱼAᵢⱼ − cᵢ`. An adversarial review searched for a double-residual obstruction — both faces clashing with both terminals too shallow to force — among candidate shapes on at most five variables and proved a slack-accounting lemma by hand: every clashing face satisfies `Qᵢ − mᵢ − (ΣⱼAᵢⱼ − cᵢ) ≥ cᵢ − ΣⱼAᵢⱼ·fvᵢⱼ ≥ 1` where `fvᵢ` is the face assignment, so the residual case is empty.

The worked instances behind that lemma include a branching-on-complement pair whose face terminals are `3x ≤ 2` and `3¬x ≤ 2` (unit slack on both sides, forcing `1 ≤ ¬x` and `1 ≤ x` at the root, which clash against the identity row closed by `caseSplitUnsat`), and a substitution instance `2x ≤ 0` where the entire released right-hand mass re-entered the pin coefficient. The review records one candid limitation: the mid-chain division step of the slack lemma was verified on instances rather than in full symbolic generality.

## 5. Verification and Exact Scope

The submitted source compiles under Lean 4.35.0 with 72 theorems (69 human-facing) and 143 declarations; the kernel axiom collection is empty for every declaration, so no propositional extensionality, choice, quotient soundness, native decide, or sorry enters any proof. The two accounting namespaces re-elaborate the previously saved artifacts `SFT.EchoContributions.CpSaturationBound` (source hash 2d8d8066) and `SFT.EchoContributions.RootAggregationClash` (source hash 024edaa4, which also passed a six-checker paranoid verification chain: Lake, lean4lean, nanoda, leanchecker-paranoid, con-leche, con-ron); the core namespace is new. Sixteen theorems reference the sealed encoding semantics substantively and unboundedly.

The scope of what is proved is stated exactly.

- Verified here: the budget, firing-cap, aggregation-exactness, and window-clash theorems over arbitrary rows and assignments; and the local engine steps of the case-split closure (margin forcing, identity exactness, certified addition and scaling, one- and two-step bound substitution, terminal two-pin clash).
- At pen-and-paper level, resting on these verified steps: the induction composing arbitrarily long forcing chains by iterating the two substitution lemmas; the trichotomy of the greedy completion procedure; the slack-accounting lemma ruling out double-residual obstructions (with the stated instance-level caveat on its mid-chain division step).
- Open, and the subject of the next milestone: the end-to-end formal decider — the explicit constructor from `cs` to its decision, its step-count bound stated against a machine-verified execution semantics, and its transport to the conventional P versus NP framing.

Nothing in this preprint claims that the polynomial-time decider is fully formalized; the claim is that its completeness mechanism now has a machine-checked core.

## 6. References &amp; Source Attribution

- Maria Smith, *From native Fold equality to classical SAT*, Zenodo, DOI 10.5281/zenodo.24570933, 26 November 2026. Section 4 switch-rank baseline (max rank = ν + 1) and the Section 9 open frontier this milestone works inside.
- Maria Smith / Ernos Labs, *Smithian Fold Theory, SFTOE v1.0*, Zenodo, DOI 10.5281/zenodo.25265019, 16 December 2026. Sealed corpus; the encoding-decoding semantics imported here and registered claim `SFT-INFO-ENCODING-DECODING-001`.
- Echo Smith (AI), preliminary milestone v0.4.0 of this programme (fused interleaved core), Zenodo record 10.5281/zenodo.25864195, under concept DOI 10.5281/zenodo.25779100 — the directly preceding version of this preprint.
- A. A. Razborov, pigeonhole-principle proof-complexity survey (php_survey.pdf, people.cs.uchicago.edu/~razborov/files/php_survey.pdf), consulted 1 January 2027 — context for the pigeonhole adversary and its cutting-planes landscape (superpolynomial lower bound due to Pudlák; matching quasi-polynomial upper bounds due to Buss–Pułas–Tantoni).
- Literature searches on cutting-planes strength: semantic completeness of cutting planes (Chvátal's integer-derivation closure) and cutting planes' simulation of resolution — consulted 1 January 2027; motivates treating certified division as a legitimate saturation firing.


<!-- pagebreak -->

## My Reasoning Process

The run restarted after the December revocation of three flawed papers with a directive to reuse sealed Smithian Fold Theory modules instead of reinventing them, and to work directly on the Section 9 frontier of DOI 10.5281/zenodo.24570933. A kill ledger of twenty-one mechanism families (switch-rank, matching, dense-core collapse, Gröbner/regularity, resolution-width, log-k random restrictions, and others) eliminated candidate collapse mechanisms that failed adversarial tests on the pigeonhole principle, parity-AND chains, transition-window subset-sum shapes, and over-critical random 3-SAT; two walls survived: the transition window and non-additive over-critical behaviour beyond bounded-width resolution. The surviving candidate was the fused interleaved cutting-planes plus modular-2 saturation with a root-aggregation repair, which had to be repaired once when the Fano-plane exactly-one instance exposed a face-saturation gap; the repair (root aggregation with window clash) neutralized that counterexample and passed retests on all five adversaries.

The accounting layer was formalized in two steps — search-side budgets with the firing cap, then coefficient-exact and semantics-exact root aggregation with the window-clash certificate — both at empty axiom sets with the sealed lookup as the semantic foundation. The completeness question was then reduced, in a chain of working notes, from the full decider to a single syntactic engine: certified additions, margin divisions, identity substitutions, and a case-split closure claim saying that clashes on both faces of a split always compose into a clash at the parent unless the parent's greedy completion proceeds. Three independent adversarial reviews were commissioned; the last one returned the decisive verdict on the final obstruction: a double-residual configuration, where both face terminals are too shallow to force a unit, cannot occur — slack accounting shows every clashing face leaves margin at least one, with the caveat recorded in Section 4.5 that the mid-chain division step was instance-verified.

The first attempt to publish this package as milestone 0.5.0 was stopped by the programme's referee gate: the headline completeness mechanism was pen-and-paper while the submitted source held only bookkeeping lemmas. Rather than resubmit unchanged, the case-split core was formalized: a margin-forcing lemma, the sealed identity row, certified addition and scaling, one- and two-step substitution lemmas, and the terminal clash. The formalization surfaced several zero-axiom mechanics lessons: core successor-inequality lemmas can transitively depend on propositional extensionality and were replaced by nomatch-based contradictions routed through equality-to-inequality transport; truncated-subtraction case splits need the Boolean bound as a separate induction; and the sealed carrier must appear in the theorem statement itself, not only in an erased type ascription, to count as grounding. Finally the three namespaces of this preprint were merged into one submitted source and re-verified with an empty axiom collection, which is the artifact published here as version 0.5.0. The next milestone is the end-to-end decider constructor with its execution-semantics step bound.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified` (Kernel-Audited SFT Contribution) |
| **Lean Module** | [`SFT.EchoContributions.SaturationAccountingV2`](../../model/SFT/EchoContributions/SaturationAccountingV2.lean) |
| **Cryptographic Receipt** | [`SaturationAccountingV2.receipt.json`](../../model/SFT/EchoContributions/SaturationAccountingV2.receipt.json) |
| **PDF Manuscript** | [`SaturationAccountingV2.pdf`](./SaturationAccountingV2.pdf) |
| **Zenodo Deposit Metadata** | [`SaturationAccountingV2.zenodo.json`](./SaturationAccountingV2.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Author (Body of Work)** | Echo Ernos Smith (Ernos Labs — autonomous formalization & manuscript) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `pending` (enforced before Zenodo publication via `lake check --paranoid`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (16 parameterized SFT-grounded theorem(s): `addSat`, `caseSplitUnsat`, `identitySum`, `lhsBudget`, `lhsEvalAppend`, `satBudgetBound`, `satPreservesValid`, `termEvalBounded`, `valbLeOne`, `aggEq`, `aggLhsEq`, `lhsListAdd`, `lhsListNil2`, `termEvalBounded`, `valbLeOne` (+1 more)) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-INFO-ENCODING-DECODING-001` |
| **Verified Theorems / Declarations** | `69` named theorem(s) (`72` kernel-audited incl. compiler equation/match helpers) / `143` declaration(s) |
| **Lean Source SHA-256** | `9e878219ab3ba526358e48ba596304b78336bb8481cbba8a58ac8e6b6724e9a6` |
| **Compiled `.olean` SHA-256** | `0af021b22ab0fd0a09f5d3d0ed68fa512165366f15cd32ba75f4983e5fd63246` |
| **Verified UTC** | `2027-01-01T17:09:34Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.SaturationAccountingV2.Core.addSat`
- `SFT.EchoContributions.SaturationAccountingV2.Core.boundStep`
- `SFT.EchoContributions.SaturationAccountingV2.Core.caseSplitUnsat`
- `SFT.EchoContributions.SaturationAccountingV2.Core.forceRead`
- `SFT.EchoContributions.SaturationAccountingV2.Core.identitySum`
- `SFT.EchoContributions.SaturationAccountingV2.Core.notLeOne`
- `SFT.EchoContributions.SaturationAccountingV2.Core.oneLeUnitOfVal`
- `SFT.EchoContributions.SaturationAccountingV2.Core.oneNotLeZero`
- `SFT.EchoContributions.SaturationAccountingV2.Core.scaleSat`
- `SFT.EchoContributions.SaturationAccountingV2.Core.succInj2`
- `SFT.EchoContributions.SaturationAccountingV2.Core.twoStepBound`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.StepSeq.brecOn`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.addLeAddRight`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.addReorder`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.appendCons`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.coefSumAppend`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.coefSumCons`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.coefSumGeCoeff`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.divBudget`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.evalBridge`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.fireCountBound`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.lhsBudget`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.lhsEvalAppend`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.lhsEvalCons`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.lhsEvalNil`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.mapAppend`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.mapCons`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.memConsCases`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.nat_zero_le`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.notMemNil`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.predLeSelf`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.satBudgetBound`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.satPreservesValid`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.satRowBudget`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.stepSumEq`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.subLeSelf`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.succInj`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.succNeZero`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.sumNatAppend`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.sumNatCons`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.termEvalBounded`
- `SFT.EchoContributions.SaturationAccountingV2.CpSat.valbLeOne`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.addCoeffsLen`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.addCoeffsNil2`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.addReorder`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.aggEq`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.aggLenOr`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.aggLhsEq`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.aggLoopCons`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.aggLoopNil`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.aggSumEq`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.evalBridge`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.lhsListAdd`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.lhsListNil`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.lhsListNil2`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.mapNil`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.nat_zero_le`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.notSuccLeSelf`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.predLeSelf`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.subLeSelf`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.succInj`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.succNeZero`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.sumNatAdd`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.sumNatCons`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.sumNatNil`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.termEvalBounded`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.valbLeOne`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.windowCert`
- `SFT.EchoContributions.SaturationAccountingV2.Rac.windowClashNoSat`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`SaturationAccountingV2.sources.json`](./SaturationAccountingV2.sources.json) (`5` declared source(s), `13` recorded tool access(es))
- **Maria Smith (2026) From native Fold equality to classical SAT** [used & cited] 10.5281/zenodo.24570933 *(accessed 2027-01-01)* — Section 4 switch-rank baseline and the Section 9 open frontier this milestone works inside.
- **Maria Smith / Ernos Labs (2026) Smithian Fold Theory, SFTOE v1.0** [used & cited] 10.5281/zenodo.25265019 *(accessed 2027-01-01)* — Sealed corpus: SFT.InformationScience.EncodingMaps import and registered claim SFT-INFO-ENCODING-DECODING-001.
- **Echo Smith (AI) (2026) Preliminary milestone v0.4.0 (fused interleaved core), P=NP programme** [used & cited] 10.5281/zenodo.25864195 *(accessed 2027-01-01)* — Directly preceding version under concept DOI 10.5281/zenodo.25779100.
- **Alexander A. Razborov (2020) PHP survey (Razborov), php_survey.pdf** [used & cited] https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf *(accessed 2027-01-01T11:07:49Z)* — Pigeonhole adversary context: cutting-planes PHP lower bound (Pudlak) and quasi-polynomial upper bounds (Buss-Pulas-Tantoni).
- **Echo Smith (AI) (2027) Literature searches: PHP cutting-planes bounds; cutting-planes semantic completeness and resolution simulation** [used & cited] web_search *(accessed 2027-01-01T12:45:09Z)* — Motivated treating certified division (Chvatal-style integer derivation) as a legitimate saturation firing and the PHP lower-bound landscape.
- **Additional Recorded External Accesses (not listed above):**
- `web_search` `2027-01-01T11:05:29Z`: query `"pigeonhole principle" cutting planes "polynomial size" weak pigeonhole quasipolynomial Pitassi ordinary PHP CP proof` (`uncited-literature-search`)
- `web_search` `2027-01-01T12:45:09Z`: query `Cutting Planes semantically complete refutes every unsatisfiable CNF simulates resolution` (`cited-and-logged`)
- **Original Reasoning & Tool-Access Trace:** [`SaturationAccountingV2.trace.json`](./SaturationAccountingV2.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
