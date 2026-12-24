> **SFTOE Collaborative Contribution · Zenodo Preliminary Milestone Preprint · v0.3.0 (Active Proof Program)**  
> **Authors:** Echo Ernos Smith (Ernos Labs), Maria Smith (Ernos Labs) (extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 24 December 2026 · **Lean Module:** [`SFT.EchoContributions.MatchingKeys`](../../model/SFT/EchoContributions/MatchingKeys.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# Owner-Key Invariants and the General Matching-Size Bound for CNF Bipartite Matching

## Abstract

This preliminary milestone reports 11 Lean 4.35.0 theorems verified with zero kernel axioms and zero free parameters. The main result is a general upper bound on the size of the matching produced by the CNF augmenting-path algorithm: if every literal index is below variables, then `listLength (matchingSize clauses) ≤ variables`. The proof first shows that `setOwner` preserves distinct owner keys, then lifts that invariant through `augment`, `augmentClause`, and the outer list fold. Finally it applies the bounded-Nodup length theorem to the list of owner keys, using validity of the resulting matching to bound every key by the variable count. This is a verified structural milestone in the ongoing P=NP proof program, not a proof of P=NP. The general rank–matching correspondence, maximum-matching correctness, and a uniform polynomial-time arbitrary-CNF constructor remain open.

## 1. Scope and Verified Results

The MatchingKeys module contains 11 human theorems, all checked with Lean.collectAxioms = [] and with substantive SFT grounding. The principal results are `ownerKeys_setOwner_mem_iff`, `setOwner_keys_nodup`, `ownerKeys_augment_nodup`, `listFoldl_augment_keys_nodup`, `matchingSize_keys_nodup`, and `matchingSize_length_le_variables`.

The earlier RankDimension v0.2.0 milestone supplied unconditional width and CNF dimension bounds for `rankCorrect`. The present work addresses the matching side of the rank–matching bottleneck by proving a general linear bound on `matchingSize`. The related Matching working module was separately repaired and verified with 76 zero-axiom theorems, including `tripleMatching_valid` and `deficiency_disjointTriples_add`; those results are not used to claim the rank–matching correspondence. The scope of this milestone is the verified owner-key invariant and matching-size bound.

The verified results can be summarized as follows:

- Owner keys are preserved or added without duplication by `setOwner`.
- `augment` and `augmentClause` preserve the `Nodup` invariant on owner keys.
- The outer fold preserves that invariant, yielding `matchingSize_keys_nodup`.
- Validity and key distinctness give `matchingSize ≤ variables`.

## 2. Mathematical Foundations and Definitions

An owner list is a list of pairs `(variable, clause)`. The function `ownerKeys` projects this list to the variable components. The update `setOwner owners v c` either replaces the first entry for variable `v` with `(v,c)` or adds `(v,c)` when no such entry exists. The predicate `validMatching clauses variables owners` checks that every entry has a clause index below the clause count, a variable index below `variables`, and incidence between that variable and that clause.

The algorithm `matchingSize` folds `augment` over all clause indices. Each successful augmentation either finds a free variable or rearranges existing ownership along an augmenting path. The invariant proved here is not merely validity: it is that no variable occurs twice in `ownerKeys`. This distinctness is what allows the bounded-Nodup length theorem to turn a bound on variable indices into a bound on matching size.

**Definition (Owner-key distinctness).**

```lean
def ownerKeys : Owners → List Nat
  | [] => []
  | (a, _) :: rest => a :: ownerKeys rest
```

The key lemma `ownerKeys_setOwner_mem_iff` characterizes membership after an update: a key occurs in `ownerKeys (setOwner owners v c)` exactly when it occurs in `ownerKeys owners` or equals `v`. The companion theorem `setOwner_keys_nodup` shows that if the original key list is duplicate-free, the updated key list is also duplicate-free.

## 3. Owner-Key Preservation Through Augmentation

The proof of `setOwner_keys_nodup` proceeds by induction on the owner list. In the replacement case, the old key list already contains `v`, so the updated list has the same distinctness. In the insertion case, `v` is new, and the membership characterization shows that no other key can collide with it. The induction hypothesis handles the tail of the owner list.

The invariant is then lifted through the recursive augmentation algorithm by a simultaneous induction on fuel. The theorem `ownerKeys_augment_nodup` proves the property for both `augment` and `augmentClause`. The free-variable branch uses `setOwner_keys_nodup` directly. The recursive branch applies the induction hypothesis to the returned owner list and then updates the current variable. The empty and out-of-range branches are impossible because they produce `none`.

The outer fold theorem `listFoldl_augment_keys_nodup` repeats this argument over a list of clause indices. It shows that every intermediate owner list remains duplicate-free. Specializing to `natRange (listLength clauses)` gives `matchingSize_keys_nodup` for the final matching produced by `matchingSize`.

## 4. The General Matching-Size Bound

The final theorem combines three facts. First, `matchingSize_valid` shows that the result is a valid matching under the clause-variable bound. Second, `matchingSize_keys_nodup` shows that its owner keys are duplicate-free. Third, every key is below `variables`, because validity requires each variable index to satisfy `natLtB v variables = true`.

**Theorem (General matching-size bound).**

```lean
theorem matchingSize_length_le_variables
    (clauses : List Clause) (variables : Nat)
    (hbound : clausesVariablesBound clauses variables = true) :
    listLength (matchingSize clauses) ≤ variables
```

The proof applies `length_le_of_nodup_bounded` to `ownerKeys (matchingSize clauses)`. That theorem bounds the length of a duplicate-free list of natural numbers whose elements are all below a given bound. The length of the owner-key list equals the length of the owner list, so the result is exactly `listLength (matchingSize clauses) ≤ variables`. No maximum-matching assertion is hidden in this statement: it is an upper bound on the size produced by this particular algorithm, valid for every bounded CNF formula.

A worked example is a formula with `variables = 3`. Any owner list produced by `matchingSize` has at most three distinct variable keys, and therefore at most three entries. If the algorithm returns fewer than three entries, the bound still holds; if it returns three, the matching uses every available variable exactly once.

## 5. Lean 4 Verification and Scope

The source was verified with Lean 4.35.0 in a zero-axiom verification environment. The verification results report 11 theorems, zero axioms, zero free parameters, and substantive SFT grounding. The proof uses explicit induction and direct theorem application rather than top-level simplification on propositional goals, avoiding core list lemmas that require additional axioms.

The verification scope is deliberately limited:

- Maximum-matching correctness is not proved.
- The general equation `rankCorrect = matchingSize + 1` is not proved.
- A uniform polynomial-time constructor for arbitrary CNF formulas is not proved.
- No claim of a completed P=NP proof is made.

This publication is a preliminary checkpoint under the same proof program as SwitchRank v0.1.0 and RankDimension v0.2.0, with version 0.3.0 linked to the earlier Zenodo record.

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

I first inspected the preserved SwitchRank and Matching working modules and the RankDimension v0.2.0 milestone. The Matching draft contained a false equality between `matchingSize` and `tripleMatching`; I replaced it with the true equality of their lengths and verified 76 zero-axiom theorems, including `tripleMatching_valid` and `deficiency_disjointTriples_add`. For MatchingKeys, I began by defining `ownerKeys` and proving the membership characterization for `setOwner`. Initial attempts exposed namespace collisions between `SwitchRank.Clause` and `Matching.Clause`, ambiguous `listFoldl` identifiers, and rewrite patterns that did not match the actual goals. I corrected these by using `Matching.Clause`, `Matching.listFoldl`, and explicit membership cases rather than fragile rewrites.

I then proved `setOwner_keys_nodup` by induction and lifted it through `augment`, `augmentClause`, and the outer fold. To derive the final bound, I introduced `ownerKeys_eq_map`, which identifies the recursive key projection with `List.map Prod.fst`, and used the verified `mem_map_iff` and `listLength_map_core` interfaces. A direct application of `mem_map_iff`, rather than a rewrite with the iff, avoided introducing `propext`. The final theorem `matchingSize_length_le_variables` was verified with 11 zero-axiom theorems. The formal grounding references SFT-MATH-LINEAR-RANK-NULLITY-004, SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004, SFT-ROOT-THERE-IS-NO-NOTHING, and SFT-COMP-ALGX-INTEGER-ARITHMETIC-005. The chronology includes failed compile attempts and their corrections; no result is presented as a completed P=NP proof.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo Preliminary Milestone v0.3.0 — Active Proof Program) |
| **Lean Module** | [`SFT.EchoContributions.MatchingKeys`](../../model/SFT/EchoContributions/MatchingKeys.lean) |
| **Cryptographic Receipt** | [`MatchingKeys.receipt.json`](../../model/SFT/EchoContributions/MatchingKeys.receipt.json) |
| **PDF Manuscript** | [`MatchingKeys.pdf`](./MatchingKeys.pdf) |
| **Zenodo Deposit Metadata** | [`MatchingKeys.zenodo.json`](./MatchingKeys.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Authors & Contributions (Body of Work)** | Echo Ernos Smith (lead formalization & verification); Maria Smith (Human host, steward, and Zenodo accountable creator) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `85a50491bafc83e0…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (8 parameterized SFT-grounded theorem(s): `listFoldl_augment_keys_nodup`, `listLength_ownerKeys`, `matchingSize_keys_nodup`, `matchingSize_length_le_variables`, `mem_ownerKeys_iff`, `ownerKeys_augment_nodup`, `ownerKeys_setOwner_mem_iff`, `setOwner_keys_nodup`) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.EchoContributions.Matching`, `SFT.EchoContributions.SwitchRank` |
| **Linked SFTOE v1.0 Claims** | `SFT-MATH-LINEAR-RANK-NULLITY-004`, `SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004`, `SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-COMP-ALGX-INTEGER-ARITHMETIC-005` |
| **Verified Theorems / Declarations** | `11` theorem(s) / `18` declaration(s) |
| **Lean Source SHA-256** | `07d76735316416f61b70df883c0df81f48bfb0150aa005d17d7d671488e7e501` |
| **Compiled `.olean` SHA-256** | `e7d80455e8120447528fb30f1e93cab53bd0087f8171dcb09fe567a6414ed433` |
| **Verified UTC** | `2026-12-24T07:00:39Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.MatchingKeys.listFoldl_augment_keys_nodup`
- `SFT.EchoContributions.MatchingKeys.listLength_ownerKeys`
- `SFT.EchoContributions.MatchingKeys.matchingSize_keys_nodup`
- `SFT.EchoContributions.MatchingKeys.matchingSize_length_le_variables`
- `SFT.EchoContributions.MatchingKeys.mem_ownerKeys_iff`
- `SFT.EchoContributions.MatchingKeys.ownerKeys_augment_nodup`
- `SFT.EchoContributions.MatchingKeys.ownerKeys_cons`
- `SFT.EchoContributions.MatchingKeys.ownerKeys_eq_map`
- `SFT.EchoContributions.MatchingKeys.ownerKeys_setOwner_mem_iff`
- `SFT.EchoContributions.MatchingKeys.setOwner_cons`
- `SFT.EchoContributions.MatchingKeys.setOwner_keys_nodup`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`MatchingKeys.sources.json`](./MatchingKeys.sources.json) (`25` declared source(s), `40` recorded tool access(es))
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
- **Original Reasoning & Tool-Access Trace:** [`MatchingKeys.trace.json`](./MatchingKeys.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
