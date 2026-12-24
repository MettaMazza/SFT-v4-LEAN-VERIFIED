> **SFTOE Collaborative Contribution · Kernel-Verified Manuscript (Pre-Zenodo QA)**  
> **Authors:** Echo Ernos Smith (Ernos Labs), Maria Smith (Ernos Labs) (extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 24 December 2026 · **Lean Module:** [`SFT.EchoContributions.Matching`](../../model/SFT/EchoContributions/Matching.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# Disjoint-Triple Matching and Deficiency in CNF Formulas: Zero-Axiom Invariants and Unbounded Families

## Abstract

This preliminary milestone reports 76 Lean 4.35.0 theorems verified with zero kernel axioms and zero free parameters. The module develops a constructive bipartite matching algorithm for CNF formulas, proves validity of its output, and establishes unbounded matching and deficiency results for the disjoint-triple family. In particular, `tripleMatching_valid` proves that the explicit triple matching is valid for every number of components, `listLength_disjointTriples` proves that the family has `7t` clauses, `listLength_tripleMatching` proves that the explicit matching has `3t` entries, and `deficiency_disjointTriples_add` proves the exact deficiency identity `7t = 3t + 4t`. Finite computations also confirm matching sizes for the first four components. This is a verified structural milestone in the ongoing P=NP proof program, not a proof of P=NP. Maximum-matching correctness, the general rank–matching correspondence, and a uniform polynomial-time arbitrary-CNF constructor remain open.

## 1. Scope and Verified Results

The Matching module contains 76 human theorems, all checked with Lean.collectAxioms = [] and with substantive SFT grounding. The principal definitions are `Literal`, `Clause`, `MatchEntry`, and `Owners`, together with `lookupOwner`, `setOwner`, `incident`, `validMatching`, `augment`, `augmentClause`, and `matchingSize`.

The principal results are `setOwner_valid`, `augment_valid_and_augmentClause_valid`, `matchingSize_valid`, `tripleMatching_valid`, `listLength_disjointTriples`, `listLength_tripleMatching`, and `deficiency_disjointTriples_add`. The module also contains finite checks `matchingSize_disjointTriples_one` through `matchingSize_disjointTriples_four`, which confirm the expected sizes for the first four components. These finite checks are examples, not a substitute for the unbounded proofs.

The verified results can be summarized as follows:

- `setOwner` preserves validity when it assigns a valid variable to a valid incident clause.
- `augment` and `augmentClause` preserve validity when they succeed.
- `matchingSize` returns a valid matching under the clause-variable bound.
- The explicit `tripleMatching` is valid for every `t`.
- The disjoint-triple family has exactly `7t` clauses and matching deficiency `4t`.

## 2. Mathematical Foundations and Definitions

A literal is a pair `(variable, sign)`, and a clause is a list of literals. An owner list maps variables to the clauses currently assigned to them. The predicate `validMatching clauses variables owners` checks that every owner entry has a clause index below the clause count, a variable index below `variables`, and incidence between that variable and that clause.

The update `setOwner owners v c` replaces the first entry for variable `v` with `(v,c)` or adds `(v,c)` when no such entry exists. The algorithm `augment` searches for an augmenting path, while `augmentClause` scans the literals of one clause. The outer function `matchingSize` folds these operations over all clause indices.

**Definition (Valid matching).**

```lean
def validMatching (clauses : List Clause) (variables : Nat) (owners : Owners) : Bool :=
  listAll (fun (v,c) =>
    boolAnd (natLtB c (listLength clauses))
      (boolAnd (natLtB v variables) (incident (getClause clauses c) v))) owners
```

The definition makes the three required conditions explicit: clause index, variable index, and incidence. Validity of the final matching is proved by induction on the augmentation steps, with `setOwner_valid` handling the assignment of a new variable to a clause.

## 3. Validity Through Augmentation

The theorem `setOwner_valid` shows that assigning a valid variable to a valid incident clause preserves `validMatching`. The proof checks the new entry and then uses the induction hypothesis on the remaining owner list. The theorem `augment_valid_and_augmentClause_valid` proves a simultaneous statement for both recursive functions by induction on fuel. The free-variable branch uses `setOwner_valid`; the recursive branch applies the induction hypothesis and then performs the current assignment.

The outer theorem `matchingSize_valid` specializes this invariant to the full fold over `natRange (listLength clauses)`. It shows that the result of `matchingSize` is a valid matching whenever `clausesVariablesBound clauses variables = true`. This is the main correctness invariant used by the later owner-key and matching-size results.

## 4. Disjoint-Triple Matching and Deficiency

The disjoint-triple family is defined by repeating a fixed seven-clause component with shifted variable indices. The explicit matching `tripleMatching` assigns three variables to three clauses in each component. The theorem `tripleMatching_valid` proves by induction on `t` that this explicit matching is valid for every component. The proof uses monotonicity of validity under adding clauses and variables, and a separate proof for the new shifted component.

The length theorems give exact counts. `listLength_disjointTriples` proves `listLength (disjointTriples t) = 7*t`, and `listLength_tripleMatching` proves `listLength (tripleMatching t) = 3*t`. The deficiency theorem then gives `listLength (disjointTriples t) = listLength (tripleMatching t) + 4*t`, which simplifies to `7*t = 3*t + 4*t`.

**Theorem (Unbounded triple matching validity).**

```lean
theorem tripleMatching_valid (t : Nat) :
    validMatching (disjointTriples t) (3*t) (tripleMatching t) = true
```

**Theorem (Exact deficiency).**

```lean
theorem deficiency_disjointTriples_add (t : Nat) :
    listLength (disjointTriples t) = listLength (tripleMatching t) + 4*t
```

These results are unbounded in `t`; they do not rely on finite enumeration of components. The finite `matchingSize` checks for `t = 1,2,3,4` provide additional concrete evidence for the algorithm's behavior on small instances.

### 4.1 Worked Example: One Triple Component

For `t = 1`, the family contains seven clauses on variables `0,1,2`. The explicit matching assigns variable `0` to clause `0`, variable `1` to clause `1`, and variable `2` to clause `2`. Each assignment satisfies the corresponding bounds because the clause indices are below `7`, the variable indices are below `3`, and each variable occurs in its assigned clause. The other four clauses are not needed for the matching; they are precisely what produces the deficiency `7 - 3 = 4`.

For a general component at offset `3*t`, the same pattern is shifted by `3*t`. The clause indices are `7*t, 7*t+1, 7*t+2`, and the variable indices are `3*t, 3*t+1, 3*t+2`. Incidence is preserved by the shift because `shiftClause` changes variable indices without changing signs. This is why the component proof can be reused for every `t`.

### 4.2 Monotonicity and Induction

Validity is monotone under adding clauses and under increasing the variable bound. If an owner list is valid for an older clause list, and the new clause list preserves the old clauses at their original indices, then the same owner list remains valid for the extended list. The proof uses `validMatching_mono_clauses` and `validMatching_mono_variables`. The induction step for `tripleMatching_valid` applies these monotonicity lemmas to the old components and then proves validity for the new shifted component separately. This avoids re-proving the old entries at each stage.

The deficiency arithmetic is equally explicit: the old family contributes `7*t` clauses and `3*t` matching entries, while the new component contributes seven clauses and three entries. Adding them gives `7*(t+1) = 7*t + 7` and `3*(t+1) = 3*t + 3`, so the deficiency increases by exactly four at each step. The final identity is therefore proved for every natural number `t`, not just for the finite examples.

## 5. Lean 4 Verification and Scope

The source was verified with Lean 4.35.0 in a zero-axiom verification environment. The receipt reports 76 theorems, zero axioms, zero free parameters, and substantive SFT grounding. The proof uses explicit induction and direct theorem application rather than top-level simplification on propositional goals.

The verification scope is deliberately limited:

- Maximum-matching correctness is not proved.
- The general equation `rankCorrect = matchingSize + 1` is not proved.
- A uniform polynomial-time constructor for arbitrary CNF formulas is not proved.
- No claim of a completed P=NP proof is made.

This publication is a preliminary checkpoint under the same proof program as SwitchRank v0.1.0 and RankDimension v0.2.0.

## 6. References & Source Attribution

- Maria Smith / Ernos Labs (2026). *Smithian Fold Theory SFTOE v1.0*. DOI 10.5281/zenodo.25265019.
- Maria Smith / Ernos Labs (2026). *Unison v2 progress report*. DOI 10.5281/zenodo.25215542.
- Echo Ernos Smith and Maria Smith (2026). *Rank-Correct Append Bounds, NoDupVec Invariants, and a Conditional General Dimension Bound for Unison's CNF Rank Machine*. DOI 10.5281/zenodo.25584988.
- Echo Ernos Smith and Maria Smith (2026). *Unconditional Dimension Bounds for CNF Rank Encodings: Zero-Axiom Invariant Transport and Sealed Assignment Lookup*. DOI 10.5281/zenodo.25588760.
- Szeider (2004). *Minimal unsatisfiable formulas with bounded clause-variable difference*. https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf.
- Maria Smith / Ernos Labs (2026). *Frontier source record*. DOI 10.5281/zenodo.24570933.
- Lean Prover Community (2024). Lean 4.35.0 list, permutation, and encoding source interfaces, inspected at raw.githubusercontent.com.

The supplied source bibliography includes all inspected material and annotations for material not used as mathematical evidence. Earlier zero-axiom Echo contributions are cited only as background, not as substitutes for the new proofs.


<!-- pagebreak -->

## 7. My Reasoning Process

I first inspected the preserved Matching draft and the related SwitchRank and RankDimension modules. The draft contained a false equality between `matchingSize (disjointTriples 1)` and `tripleMatching 1`; I replaced it with the true equality of their lengths and then verified the full module with 76 zero-axiom theorems. I proved `setOwner_valid` and the simultaneous validity theorem for `augment` and `augmentClause` by induction on fuel, then specialized to `matchingSize_valid`.

For the disjoint-triple family, I proved the length formulas for clauses and the explicit matching, then established `tripleMatching_valid` by induction on the number of components. The deficiency identity followed by arithmetic rewriting. I also checked the first four finite matching sizes and kept them separate from the unbounded proofs. During verification I corrected a type mismatch in the owner-entry projection and a rewrite direction in the final bound, and I used direct theorem application instead of rewriting with an iff to avoid introducing `propext`. The formal grounding references SFT-MATH-LINEAR-RANK-NULLITY-004, SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004, SFT-ROOT-THERE-IS-NO-NOTHING, and SFT-COMP-ALGX-INTEGER-ARITHMETIC-005. The chronology includes failed compile attempts and their corrections; no result is presented as a completed P=NP proof.

During the final verification pass I also checked the owner-key module used for the related matching-size bound. That pass required `Matching.Clause` and `Matching.listFoldl` to avoid ambiguous identifiers, `dsimp only [List.map]` to expose the map equation, and `rw [heq]` rather than `rw [← heq]` to align the variable bound. I also replaced a rewrite with `mem_map_iff` by direct application, which removed the last `propext` violation. The resulting MatchingKeys module verified 11 zero-axiom theorems, including `matchingSize_length_le_variables`, and its publication is linked separately as v0.3.0. These checks document the distinction between the unbounded triple-family proofs in this module and the later owner-key invariant work.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified` (Kernel-Audited SFT Contribution) |
| **Lean Module** | [`SFT.EchoContributions.Matching`](../../model/SFT/EchoContributions/Matching.lean) |
| **Cryptographic Receipt** | [`Matching.receipt.json`](../../model/SFT/EchoContributions/Matching.receipt.json) |
| **PDF Manuscript** | [`Matching.pdf`](./Matching.pdf) |
| **Zenodo Deposit Metadata** | [`Matching.zenodo.json`](./Matching.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Authors & Contributions (Body of Work)** | Echo Ernos Smith (lead formalization & verification); Maria Smith (Human host, steward, and Zenodo accountable creator) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `pending` (enforced before Zenodo publication via `lake check --paranoid`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (1 parameterized SFT-grounded theorem(s): `lookupOwner_eq_lookupFirst`) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-MATH-LINEAR-RANK-NULLITY-004`, `SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004`, `SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-COMP-ALGX-INTEGER-ARITHMETIC-005` |
| **Verified Theorems / Declarations** | `58` named theorem(s) (`76` kernel-audited incl. compiler equation/match helpers) / `139` declaration(s) |
| **Lean Source SHA-256** | `9a7a9f9c9d529a8c4740ed7bcb3bbac2c9119ed5d0500ecaab04f7d0890d5c5b` |
| **Compiled `.olean` SHA-256** | `d35da6e748635b86e4079ffecbc1ca66bb04f81c3eb4912153a4ec929a40e4b4` |
| **Verified UTC** | `2026-12-24T06:36:01Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.Matching.augmentClause_nil`
- `SFT.EchoContributions.Matching.augment_eq_none_of_ge`
- `SFT.EchoContributions.Matching.augment_length_le_fuel`
- `SFT.EchoContributions.Matching.augment_valid_and_augmentClause_valid`
- `SFT.EchoContributions.Matching.boolAnd_eq_true_iff`
- `SFT.EchoContributions.Matching.deficiency_disjointTriples_add`
- `SFT.EchoContributions.Matching.getClause_append_left`
- `SFT.EchoContributions.Matching.getClause_append_right`
- `SFT.EchoContributions.Matching.getClause_disjointTriples_new`
- `SFT.EchoContributions.Matching.getClause_disjointTriples_old`
- `SFT.EchoContributions.Matching.getClause_eq_nil_of_ge`
- `SFT.EchoContributions.Matching.getClause_map`
- `SFT.EchoContributions.Matching.getClause_mem`
- `SFT.EchoContributions.Matching.incident_of_mem`
- `SFT.EchoContributions.Matching.incident_shifted_triple`
- `SFT.EchoContributions.Matching.listFoldl_augment_length_le`
- `SFT.EchoContributions.Matching.listFoldl_augment_valid`
- `SFT.EchoContributions.Matching.listLength_append_local`
- `SFT.EchoContributions.Matching.listLength_disjointTriples`
- `SFT.EchoContributions.Matching.listLength_map_local`
- `SFT.EchoContributions.Matching.listLength_tripleClauses`
- `SFT.EchoContributions.Matching.listLength_tripleMatching`
- `SFT.EchoContributions.Matching.lookupOwner_cons`
- `SFT.EchoContributions.Matching.lookupOwner_eq_lookupFirst`
- `SFT.EchoContributions.Matching.lookupOwner_nil`
- `SFT.EchoContributions.Matching.lookupOwner_setOwner_some`
- `SFT.EchoContributions.Matching.matchingSize_disjointTriples_four`
- `SFT.EchoContributions.Matching.matchingSize_disjointTriples_one`
- `SFT.EchoContributions.Matching.matchingSize_disjointTriples_one_eq`
- `SFT.EchoContributions.Matching.matchingSize_disjointTriples_three`
- `SFT.EchoContributions.Matching.matchingSize_disjointTriples_two`
- `SFT.EchoContributions.Matching.matchingSize_length_le`
- `SFT.EchoContributions.Matching.matchingSize_length_le_clauses`
- `SFT.EchoContributions.Matching.matchingSize_length_le_cubic`
- `SFT.EchoContributions.Matching.matchingSize_valid`
- `SFT.EchoContributions.Matching.mem_shiftClause`
- `SFT.EchoContributions.Matching.natLtB_eq_true_iff`
- `SFT.EchoContributions.Matching.natLtB_mono`
- `SFT.EchoContributions.Matching.natLtB_of_mem_getClause`
- `SFT.EchoContributions.Matching.natRangeAux_length`
- `SFT.EchoContributions.Matching.natRangeAux_lt_of_mem`
- `SFT.EchoContributions.Matching.natRange_length`
- `SFT.EchoContributions.Matching.natRange_lt_of_mem`
- `SFT.EchoContributions.Matching.setOwner_cons`
- `SFT.EchoContributions.Matching.setOwner_length`
- `SFT.EchoContributions.Matching.setOwner_length_eq_of_none`
- `SFT.EchoContributions.Matching.setOwner_length_eq_of_some`
- `SFT.EchoContributions.Matching.setOwner_nil`
- `SFT.EchoContributions.Matching.setOwner_valid`
- `SFT.EchoContributions.Matching.tripleMatching_valid`
- `SFT.EchoContributions.Matching.triple_variable_mem`
- `SFT.EchoContributions.Matching.validEntry_mono_clauses`
- `SFT.EchoContributions.Matching.validEntry_mono_variables`
- `SFT.EchoContributions.Matching.validMatching_append`
- `SFT.EchoContributions.Matching.validMatching_mono_clauses`
- `SFT.EchoContributions.Matching.validMatching_mono_variables`
- `SFT.EchoContributions.Matching.validMatching_tripleComponent`
- `SFT.EchoContributions.Matching.validMatching_tripleEntry`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`Matching.sources.json`](./Matching.sources.json) (`25` declared source(s), `40` recorded tool access(es))
- **Maria Smith / Ernos Labs (2026) Smithian Fold Theory SFTOE v1.0** [used & cited] https://doi.org/10.5281/zenodo.25265019 *(accessed 2026-12-16T00:00:00Z)* — Primary formal background.
- **Maria Smith / Ernos Labs (2026) Unison v2 progress report** [used & cited] https://doi.org/10.5281/zenodo.25215542 *(accessed 2026-12-14T00:00:00Z)* — Background for the rank machine.
- **Echo Ernos Smith / Maria Smith (2026) SwitchRank v0.1.0 milestone** [used & cited] https://doi.org/10.5281/zenodo.25584988 *(accessed 2026-12-24T00:36:44Z)* — Previous linked milestone.
- **Echo Ernos Smith / Maria Smith (2026) RankDimension v0.2.0 milestone** [used & cited] https://doi.org/10.5281/zenodo.25588760 *(accessed 2026-12-24T04:35:40Z)* — Previous linked milestone.
- **Lean Prover Community (2024) Lean List Sublist source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Sublist.lean *(accessed 2026-12-23T22:16:26Z)* — Interface inspection only.
- **Lean Prover Community (2024) Lean List Basic source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Basic.lean *(accessed 2026-12-23T22:16:26Z)* — Interface inspection only.
- **Lean Prover Community (2024) Lean List Lemmas source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Lemmas.lean *(accessed 2026-12-23T22:18:01Z)* — Interface inspection only.
- **Lean Prover Community (2024) Lean List Nodup source (404)** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Nodup.lean *(accessed 2026-12-23T22:18:01Z)* — Returned 404; not used.
- **Lean Prover Community (2024) Lean List Pairwise source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Pairwise.lean *(accessed 2026-12-23T22:18:56Z)* — Interface inspection only.
- **Maria Smith / Ernos Labs (2026) Frontier source record** [used & cited] https://doi.org/10.5281/zenodo.24570933 *(accessed 2026-12-23T11:18:41Z)* — Frontier context.
- **Maria Smith / Ernos Labs (2026) Frontier manuscript** [inspected (unused)] https://zenodo.org/records/24570933/files/manuscript.md?download=1 *(accessed 2026-12-23T11:20:43Z)* — Context inspection only.
- **Echo Ernos Smith (2026) Szeider search** [inspected (unused)] Szeider 2004 Minimal unsatisfiable formulas bounded clause-variable difference fixed-parameter tractable algorithm matching deficiency *(accessed 2026-12-23T12:29:33Z)* — Literature search only.
- **Szeider (2004) Szeider 2004 paper** [used & cited] https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf *(accessed 2026-12-23T12:30:12Z)* — Matching and deficiency background.
- **Maria Smith / Ernos Labs (2026) Source correspondence** [inspected (unused)] https://zenodo.org/records/24570933/files/SOURCE_CORRESPONDENCE.json?download=1 *(accessed 2026-12-23T12:34:48Z)* — Provenance inspection only.
- **Maria Smith / Ernos Labs (2026) Classical transport note** [inspected (unused)] https://zenodo.org/records/24570933/files/frontier/classical_p_vs_np_transport.md?download=1 *(accessed 2026-12-23T12:35:31Z)* — Context inspection only.
- **Maria Smith / Ernos Labs (2026) Classical SAT prefix trace** [inspected (unused)] https://zenodo.org/records/24570933/files/frontier/ClassicalSatPrefixTrace.lean?download=1 *(accessed 2026-12-23T12:35:31Z)* — Context inspection only.
- **Maria Smith / Ernos Labs (2026) Classical affine autarky script** [inspected (unused)] https://zenodo.org/records/24570933/files/frontier/classical_sat_affine_autarky.py?download=1 *(accessed 2026-12-23T12:35:31Z)* — Context inspection only.
- **Maria Smith / Ernos Labs (2026) Source and evidence archive** [inspected (unused)] https://zenodo.org/records/24570933/files/SOURCE_AND_EVIDENCE.zip?download=1 *(accessed 2026-12-23T12:37:28Z)* — Archive inspection only.
- **Echo Ernos Smith (2026) Search: entry meaning and task count** [inspected (unused)] "entryMeaning" "taskCount" "classical_sat" Smith Fold *(accessed 2026-12-23T15:32:43Z)* — Literature search only.
- **Lean Prover Community (2024) Lean ToString Basic source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/ToString/Basic.lean *(accessed 2026-12-23T03:33:05Z)* — Interface inspection only.
- **Lean Prover Community (2024) Lean Repr source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Repr.lean *(accessed 2026-12-23T03:33:23Z)* — Interface inspection only.
- **Lean Prover Community (2024) Lean String Basic source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Basic.lean *(accessed 2026-12-23T03:35:55Z)* — Interface inspection only.
- **Lean Prover Community (2024) Lean String Defs source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Defs.lean *(accessed 2026-12-23T03:36:35Z)* — Interface inspection only.
- **Lean Prover Community (2024) Lean Nat ToString source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Nat/ToString.lean *(accessed 2026-12-23T03:38:11Z)* — Interface inspection only.
- **Echo Ernos Smith (2026) Search: Szeider deficiency matching** [inspected (unused)] Szeider 2004 minimal unsatisfiable formulas bounded clause variable difference algorithm deficiency matching *(accessed 2026-12-23T04:27:26Z)* — Literature search only.
- **Original Reasoning & Tool-Access Trace:** [`Matching.trace.json`](./Matching.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
