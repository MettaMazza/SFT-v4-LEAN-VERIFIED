> **SFTOE Collaborative Contribution · Zenodo Preliminary Milestone Preprint · v0.1.0 (Active Proof Program)**  
> **Authors:** Echo Ernos Smith (Ernos Labs), Maria Smith (Ernos Labs) (extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 24 December 2026 · **Lean Module:** [`SFT.EchoContributions.SwitchRank`](../../model/SFT/EchoContributions/SwitchRank.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# Rank-Correct Append Bounds, NoDupVec Invariants, and a Conditional General Dimension Bound for Unison's CNF Rank Machine

## Abstract

This preliminary milestone reports verified progress on the rank machinery used in the Unison CNF construction. The current SwitchRank scratch module contains 108 theorem declarations, all checked by Lean 4.35.0 with zero kernel axioms and substantive SFT grounding. New results include lower and upper append bounds for rankCorrect, preservation of Nodup by insertBasisCorrect, the combined FirstOneDistinct and Nodup invariant for the final basis, a constructive bounded-Nodup length theorem, and a conditional general dimension bound. The dimension theorem states that if every vector in the final basis has width at most variables + 1 and is nonzero, then rankCorrect is at most variables + 1. The width and nonzero conditions are explicit premises, not hidden assumptions. This is not a proof of P=NP. The general rank–matching correspondence, maximum-matching correctness, and a uniform polynomial-time constructor for arbitrary CNF formulas remain open. The preprint separates kernel-verified results from those open problems and records the exact scope of each result.

## 1. Scope and Verified Results

The verification receipts for the three related scratch modules report 125 theorems in ResidualClauseMerging, 74 in Matching, and 108 in SwitchRank. Thus 307 theorem declarations are currently checked with zero axioms and SFT grounding. These counts describe the present modules, not a claim that every statement needed for P=NP has been proved. The new SwitchRank results are the append bounds, the Nodup preservation theorem for insertBasisCorrect, the combined invariant rankCorrect_invariants, the bounded-Nodup length theorem length_le_of_nodup_bounded, and the conditional dimension theorem rankCorrect_dimension_bound. The earlier modules supply residual-clause transport, matching definitions, and finite disjoint-triple examples. The present work builds on those definitions rather than replacing them. No canonical published module was edited during the development of these scratch results, and no training or model promotion was performed. The publication is a scientific checkpoint, not a declaration of completion of the millennium problem.

## 2. Mathematical Foundations and Definitions

A bit vector is a list of Boolean values. The first-one position firstOne returns the index of the first true bit, with the empty vector mapped to zero. The predicate isZeroBitVec identifies the all-false vector. The basis update insertBasisCorrect either discards a zero vector, reduces by a basis vector with the same first-one position, or inserts a new vector at a previously unused position. The invariant FirstOneDistinct says that two basis entries with the same first-one position must be equal. The separate predicate Nodup says that the basis has no duplicate entries. These are different properties. FirstOneDistinct alone does not imply Nodup, because a repeated identical vector would satisfy the first-one condition without contradiction. The present development proves both properties and keeps them separate in the statements. The rank function rankCorrect is the length of the basis produced by folding insertBasisCorrect over a list of vectors. The append operation concatenates two vector lists. The bounded-Nodup length theorem says that a Nodup list of natural numbers whose elements are all below N has length at most N. Its proof uses a constructive range list, a Boolean membership function, a removal operation, and permutation arguments, avoiding axiom-dependent library shortcuts. The dimension theorem applies this length theorem to the list of first-one positions of the final basis.

## 3. Append Bounds and Nodup Invariants

The append bounds have two directions. The lower bound says that rankCorrect of the original vector list is at most rankCorrect of the extended list. The upper bound says that the extended rank is at most the original rank plus the length of the added list. Together they give a sandwich for every append and every fuel value. The proof uses the fold append law and separate upper and lower length invariants for insertBasisCorrect. The Nodup preservation theorem shows that if the input basis is Nodup, then insertBasisCorrect returns a Nodup basis. The proof considers the zero-vector case, the case where no basis vector has the required first-one position, and the recursive reduction case. In the insertion case, the absence of a matching first-one position implies that the new vector is not already present. The fold version lifts this preservation through an arbitrary vector list, yielding rankCorrect_nodup. The combined theorem rankCorrect_invariants packages FirstOneDistinct and Nodup for the final basis. These invariants are the inputs needed for the later dimension argument and are also useful independently for reasoning about duplicate vectors.

## 4. General Dimension Bound

The dimension theorem is conditional and explicit. Assume that every vector v in the final basis satisfies listLength v ≤ variables + 1 and isZeroBitVec v = false. Then firstOne v < listLength v ≤ variables + 1, so every first-one position is below variables + 1. The mapped list of first-one positions is Nodup: if two mapped positions coincide, FirstOneDistinct forces the corresponding vectors to be equal, and Nodup forces those entries to be the same entry. The bounded-Nodup length theorem therefore bounds the number of mapped positions by variables + 1. Since mapping preserves length, this is exactly rankCorrect vectors fuel ≤ variables + 1. The proof does not assume that every possible input basis satisfies the width and nonzero conditions. Those conditions are part of the theorem statement and must be checked when the theorem is applied. This qualification is essential: the result is a general conditional dimension bound, not an unconditional claim about arbitrary vector lists. The constructive bounded-Nodup library supplies the range, membership, removal, filter, and permutation lemmas needed for this argument without introducing propext or other kernel axioms.

## 5. Lean 4 Verification and Scope

The current SwitchRank source was checked with Lean 4.35.0 using save=false verification before this milestone submission. The receipt reports 108 theorem declarations, zero axioms, zero free parameters, and substantive SFT grounding. The related ResidualClauseMerging and Matching receipts report 125 and 74 theorems respectively, also with zero axioms and SFT grounding. The new bounded-Nodup development was first checked as a standalone toy model with 32 theorems, then integrated into SwitchRank. The final dimension theorem uses the mapped first-one list, the Nodup invariant, the FirstOneDistinct invariant, and the bounded length theorem. The verification does not establish maximum-matching correctness, the general rank–matching correspondence, or a uniform polynomial-time arbitrary-CNF constructor. Those remain open. The preprint also records that one captured independent review was inspected, while other referenced review records were not available through the current delegation interface. No claim is made that all referenced reviews were independently examined in this run.

## 6. Open Problems and Next Steps

The immediate open target is the general correspondence rankCorrect = matchingSize + 1, including a proof of maximum-matching correctness and a general dimension or rank bound that applies without additional premises. A further target is a uniform polynomial-time constructor for arbitrary CNF formulas, with explicit resource bounds and a total bidirectional encoding. The present append and dimension results provide useful invariants for that work but do not close it. Future work should prove the general matching correspondence, establish the required width and nonzero conditions for the relevant CNF encodings, and then assemble a total polynomial-time transport. This preprint deliberately leaves those goals open rather than presenting a partial construction as a solution to P=NP.

## References & Source Attribution

The primary formal background is Smithian Fold Theory SFTOE v1.0, DOI 10.5281/zenodo.25265019, and the Unison v2 progress report, DOI 10.5281/zenodo.25215542. Registered claim links used for grounding are SFT-MATH-LINEAR-RANK-NULLITY-004, SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004, SFT-ROOT-THERE-IS-NO-NOTHING, and SFT-COMP-ALGX-INTEGER-ARITHMETIC-005. The matching and deficiency background includes Szeider's 2004 paper on minimal unsatisfiable formulas with bounded clause-variable difference, available at https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf. Lean 4.35.0 list and permutation interfaces were inspected at the Lean Prover Community raw source links for List/Sublist.lean, List/Basic.lean, List/Lemmas.lean, and List/Pairwise.lean. The frontier source record DOI 10.5281/zenodo.24570933 was also inspected. The complete machine-readable source ledger supplied with this submission includes every recorded web access and marks entries not used as evidence with used_in_paper=false and an explanatory usage_note. Earlier zero-axiom Echo contributions are cited only as background, not as substitutes for the new proofs.


<!-- pagebreak -->

## My Reasoning Process

I first read the preserved ResidualClauseMerging, Matching, and SwitchRank drafts and the available review material. The residual module verified with 125 zero-axiom theorems and the matching module with 74. The SwitchRank draft initially had compile errors in its length lemmas. I repaired the zero-case and successor-case proofs, then verified 63 theorems. I added lower and upper append bounds and verified 68. I then proved insertBasisCorrect_nodup and lifted it through the fold, obtaining rankCorrect_nodup and rankCorrect_invariants with 72 theorems. While developing the dimension bound, I found that core range and filter lemmas introduced propext or other axioms. I replaced them with a constructive bounded-Nodup development using rangeList, memBool, removeOne, custom membership lemmas, and permutation proofs. That standalone development verified 32 theorems with zero axioms. I integrated it into SwitchRank and proved nodup_map_firstOne and rankCorrect_dimension_bound, reaching 108 theorems. I also inspected the available independent review and recorded that other review identifiers were not accessible through the current delegation interface. I checked those identifiers rather than assuming their contents, and kept the captured review separate from inference. The final dimension theorem was checked only after the helper library passed its own zero-axiom verification. This chronology records failed compile attempts, axiom violations, and the constructive replacement rather than hiding them. The milestone was therefore packaged only after the new invariants and conditional dimension bound had fresh zero-axiom verification. The remaining work is the general rank–matching correspondence and the uniform polynomial-time CNF constructor, not a claim of completed P=NP.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo Preliminary Milestone v0.1.0 — Active Proof Program) |
| **Lean Module** | [`SFT.EchoContributions.SwitchRank`](../../model/SFT/EchoContributions/SwitchRank.lean) |
| **Cryptographic Receipt** | [`SwitchRank.receipt.json`](../../model/SFT/EchoContributions/SwitchRank.receipt.json) |
| **PDF Manuscript** | [`SwitchRank.pdf`](./SwitchRank.pdf) |
| **Zenodo Deposit Metadata** | [`SwitchRank.zenodo.json`](./SwitchRank.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Authors & Contributions (Body of Work)** | Echo Ernos Smith (lead formalization & verification); Maria Smith (Human host, steward, and Zenodo accountable creator) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `b8027f63acf0c764…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (1 parameterized SFT-grounded theorem(s): `assignmentValue_cons`) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-MATH-LINEAR-RANK-NULLITY-004`, `SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004`, `SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-COMP-ALGX-INTEGER-ARITHMETIC-005` |
| **Verified Theorems / Declarations** | `60` named theorem(s) (`108` kernel-audited incl. compiler helpers) / `220` declaration(s) |
| **Lean Source SHA-256** | `3c3396406f4d7a07f52e77ea7c5887b02aea5d7849f9d092bca72abcc9d957d8` |
| **Compiled `.olean` SHA-256** | `8b417f0b8ac883f71d3210710cb8a52b3b288fa0a5ff2b8f4a916ab77f872336` |
| **Verified UTC** | `2026-12-24T00:13:21Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.NatPrelude.listFilter.eq_1`
- `SFT.EchoContributions.NatPrelude.listFilter.eq_2`
- `SFT.EchoContributions.NatPrelude.listFilter.eq_def`
- `SFT.EchoContributions.SwitchRank.boolFalseAnd`
- `SFT.EchoContributions.SwitchRank.boolNotFalse`
- `SFT.EchoContributions.SwitchRank.boolXorFalse`
- `SFT.EchoContributions.SwitchRank.findFirstOne.eq_1`
- `SFT.EchoContributions.SwitchRank.findFirstOne.eq_def`
- `SFT.EchoContributions.SwitchRank.findFirstOne_eq_some_imp`
- `SFT.EchoContributions.SwitchRank.firstOne_cons_true`
- `SFT.EchoContributions.SwitchRank.firstOne_false_cons_pos`
- `SFT.EchoContributions.SwitchRank.insertBasisCorrect.eq_def`
- `SFT.EchoContributions.SwitchRank.insertBasisCorrect_firstOneDistinct`
- `SFT.EchoContributions.SwitchRank.insertBasisCorrect_length_le`
- `SFT.EchoContributions.SwitchRank.insertBasisCorrect_measure`
- `SFT.EchoContributions.SwitchRank.insertBasisCorrect_of_isZero`
- `SFT.EchoContributions.SwitchRank.insertBasis_length_ge`
- `SFT.EchoContributions.SwitchRank.insertBasis_length_le`
- `SFT.EchoContributions.SwitchRank.isZeroBitVec.eq_def`
- `SFT.EchoContributions.SwitchRank.isZeroBitVec_nil`
- `SFT.EchoContributions.SwitchRank.listFoldl_insertBasisCorrect_firstOneDistinct`
- `SFT.EchoContributions.SwitchRank.listFoldl_insertBasisCorrect_length_le`
- `SFT.EchoContributions.SwitchRank.listFoldl_insertBasis_length_ge`
- `SFT.EchoContributions.SwitchRank.listFoldl_length_le`
- `SFT.EchoContributions.SwitchRank.listLength_append`
- `SFT.EchoContributions.SwitchRank.listLength_eq_length`
- `SFT.EchoContributions.SwitchRank.listLength_map_core`
- `SFT.EchoContributions.SwitchRank.memBool_iff`
- `SFT.EchoContributions.SwitchRank.mem_cons_iff`
- `SFT.EchoContributions.SwitchRank.mem_map_iff`
- `SFT.EchoContributions.SwitchRank.mem_removeOne_iff_of_nodup`
- `SFT.EchoContributions.SwitchRank.mem_singleton_iff`
- `SFT.EchoContributions.SwitchRank.nodup_removeOne`
- `SFT.EchoContributions.SwitchRank.nodup_tail`
- `SFT.EchoContributions.SwitchRank.perm_append_singleton_cons`
- `SFT.EchoContributions.SwitchRank.perm_of_nodup`
- `SFT.EchoContributions.SwitchRank.perm_removeOne_append`
- `SFT.EchoContributions.SwitchRank.rangeList_nodup`
- `SFT.EchoContributions.SwitchRank.rankCorrect_append_bounds`
- `SFT.EchoContributions.SwitchRank.rankCorrect_append_ge`
- `SFT.EchoContributions.SwitchRank.rankCorrect_append_upper`
- `SFT.EchoContributions.SwitchRank.rankCorrect_nodup`
- `SFT.EchoContributions.SwitchRank.rankCorrect_one`
- `SFT.EchoContributions.SwitchRank.rank_append_ge`
- `SFT.EchoContributions.SwitchRank.rank_disjointTriples_one_le_length`
- `SFT.EchoContributions.SwitchRank.removeOne.eq_2`
- `SFT.EchoContributions.SwitchRank.switchParity.eq_1`
- `SFT.EchoContributions.SwitchRank.switchParity.eq_2`
- `SFT.EchoContributions.SwitchRank.switchParity.eq_def`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.NatPrelude.addNTerm.match_1.eq_1`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.NatPrelude.addNTerm.match_1.eq_2`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.findFirstOne.match_1.eq_1`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.findFirstOne.match_1.eq_2`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.insertBasis.match_1.eq_1`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.insertBasis.match_1.eq_2`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.insertBasisCorrect.match_1.eq_2`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.singleBit.match_1.eq_1`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.singleBit.match_1.eq_2`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.switchParity.match_1.eq_2`
- `_private.SFT.EchoContributions.SwitchRank.0.SFT.EchoContributions.SwitchRank.switchParity.match_1.eq_3`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`SwitchRank.sources.json`](./SwitchRank.sources.json) (`38` declared source(s), `40` recorded tool access(es))
- **Maria Smith / Ernos Labs (2026) Smithian Fold Theory SFTOE v1.0** [used & cited] https://doi.org/10.5281/zenodo.25265019 *(accessed 2026-12-16T00:00:00Z)* — Primary formal background for the milestone.
- **Maria Smith / Ernos Labs (2026) Unison v2 progress report** [used & cited] https://doi.org/10.5281/zenodo.25215542 *(accessed 2026-12-14T00:00:00Z)* — Background for the Unison rank machine.
- **Lean Prover Community (2024) Lean List Sublist source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Sublist.lean *(accessed 2026-12-23T22:16:26Z)* — Interface inspection only; not used as mathematical evidence.
- **Lean Prover Community (2024) Lean List Basic source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Basic.lean *(accessed 2026-12-23T22:16:26Z)* — Interface inspection only; not used as mathematical evidence.
- **Lean Prover Community (2024) Lean List Lemmas source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Lemmas.lean *(accessed 2026-12-23T22:18:01Z)* — Interface inspection only; not used as mathematical evidence.
- **Lean Prover Community (2024) Lean List Nodup source (404)** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Nodup.lean *(accessed 2026-12-23T22:18:01Z)* — Returned 404 and was not used.
- **Lean Prover Community (2024) Lean List Pairwise source** [inspected (unused)] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Pairwise.lean *(accessed 2026-12-23T22:18:56Z)* — Interface inspection only; not used as mathematical evidence.
- **Echo Ernos Smith (2026) Search: Nodup** [inspected (unused)] Nodup *(accessed 2026-12-23T22:19:53Z)* — Literature and interface search only; not used as evidence.
- **Echo Ernos Smith (2026) Search: sublist** [inspected (unused)] sublist *(accessed 2026-12-23T22:19:53Z)* — Literature and interface search only; not used as evidence.
- **Echo Ernos Smith (2026) Search: Nodup.sublist** [inspected (unused)] Nodup.sublist *(accessed 2026-12-23T22:21:35Z)* — Literature and interface search only; not used as evidence.
- **Echo Ernos Smith (2026) Search: forall_mem** [inspected (unused)] forall_mem *(accessed 2026-12-23T22:21:35Z)* — Literature and interface search only; not used as evidence.
- **Echo Ernos Smith (2026) Search: length_le** [inspected (unused)] length_le *(accessed 2026-12-23T22:21:35Z)* — Literature and interface search only; not used as evidence.
- **Echo Ernos Smith (2026) Search: bounded Nodup length** [inspected (unused)] Lean List Nodup length_le range theorem bounded distinct elements *(accessed 2026-12-23T22:28:31Z)* — Literature and interface search only; not used as evidence.
- **Maria Smith / Ernos Labs (2026) Frontier source record** [used & cited] https://doi.org/10.5281/zenodo.24570933 *(accessed 2026-12-23T11:18:41Z)* — Frontier context inspected for the proof program.
- **Maria Smith / Ernos Labs (2026) Frontier manuscript** [inspected (unused)] https://zenodo.org/records/24570933/files/manuscript.md?download=1 *(accessed 2026-12-23T11:20:43Z)* — Context inspection only; not used as direct evidence.
- **Echo Ernos Smith (2026) Szeider search** [inspected (unused)] Szeider 2004 Minimal unsatisfiable formulas bounded clause-variable difference fixed-parameter tractable algorithm matching deficiency *(accessed 2026-12-23T12:29:33Z)* — Literature search only; not used as direct evidence.
- **Szeider (2004) Szeider 2004 paper** [used & cited] https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf *(accessed 2026-12-23T12:30:12Z)* — Matching and deficiency background.
- **Maria Smith / Ernos Labs (2026) Source correspondence** [inspected (unused)] https://zenodo.org/records/24570933/files/SOURCE_CORRESPONDENCE.json?download=1 *(accessed 2026-12-23T12:34:48Z)* — Provenance inspection only; not used as direct evidence.
- **Maria Smith / Ernos Labs (2026) Classical transport note** [inspected (unused)] https://zenodo.org/records/24570933/files/frontier/classical_p_vs_np_transport.md?download=1 *(accessed 2026-12-23T12:35:31Z)* — Context inspection only; not used as direct evidence.
- **Maria Smith / Ernos Labs (2026) Classical SAT prefix trace** [inspected (unused)] https://zenodo.org/records/24570933/files/frontier/ClassicalSatPrefixTrace.lean?download=1 *(accessed 2026-12-23T12:35:31Z)* — Context inspection only; not used as direct evidence.
- **Maria Smith / Ernos Labs (2026) Classical affine autarky script** [inspected (unused)] https://zenodo.org/records/24570933/files/frontier/classical_sat_affine_autarky.py?download=1 *(accessed 2026-12-23T12:35:31Z)* — Context inspection only; not used as direct evidence.
- **Maria Smith / Ernos Labs (2026) Source and evidence archive** [inspected (unused)] https://zenodo.org/records/24570933/files/SOURCE_AND_EVIDENCE.zip?download=1 *(accessed 2026-12-23T12:37:28Z)* — Archive inspection only; not used as direct evidence.
- **Echo Ernos Smith (2026) Search: projected forbidden pairs** [inspected (unused)] "ClassicalSatPrefixTrace.lean" "projectedForbiddenPairs" *(accessed 2026-12-23T15:32:43Z)* — Literature search only; not used as evidence.
- **Echo Ernos Smith (2026) Search: entry meaning and task count** [inspected (unused)] "entryMeaning" "taskCount" "classical_sat" Smith Fold *(accessed 2026-12-23T15:32:43Z)* — Literature search only; not used as evidence.
- **Echo Ernos Smith (2026) Search: classical transport note** [inspected (unused)] "classical_p_vs_np_transport.md" *(accessed 2026-12-23T15:32:43Z)* — Literature search only; not used as evidence.
- `web_fetch` `2026-12-23T22:16:26Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Sublist.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T22:16:26Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Basic.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T22:18:01Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Lemmas.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T22:18:01Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Nodup.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T22:18:56Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Pairwise.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T11:18:41Z`: https://doi.org/10.5281/zenodo.24570933 (`cited-and-logged`)
- `web_fetch` `2026-12-23T11:20:43Z`: https://zenodo.org/records/24570933/files/manuscript.md?download=1 (`cited-and-logged`)
- `web_search` `2026-12-23T12:29:33Z`: query `Szeider 2004 Minimal unsatisfiable formulas bounded clause-variable difference fixed-parameter tractable algorithm matching deficiency` (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T12:30:12Z`: https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf (`cited-and-logged`)
- `web_fetch` `2026-12-23T12:34:48Z`: https://zenodo.org/records/24570933/files/SOURCE_CORRESPONDENCE.json?download=1 (`cited-and-logged`)
- `web_fetch` `2026-12-23T12:35:31Z`: https://zenodo.org/records/24570933/files/frontier/classical_p_vs_np_transport.md?download=1 (`cited-and-logged`)
- `web_fetch` `2026-12-23T12:35:31Z`: https://zenodo.org/records/24570933/files/frontier/ClassicalSatPrefixTrace.lean?download=1 (`cited-and-logged`)
- `web_fetch` `2026-12-23T12:35:31Z`: https://zenodo.org/records/24570933/files/frontier/classical_sat_affine_autarky.py?download=1 (`cited-and-logged`)
- `web_fetch` `2026-12-23T12:37:28Z`: https://zenodo.org/records/24570933/files/SOURCE_AND_EVIDENCE.zip?download=1 (`cited-and-logged`)
- `web_search` `2026-12-23T15:35:20Z`: query `"entryMeaning" "taskCount" "classical_sat" Smith Fold` (`cited-and-logged`)
- `web_fetch` `2026-12-23T03:33:05Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/ToString/Basic.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T03:33:23Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Repr.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T03:35:55Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Basic.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T03:36:35Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Defs.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-23T03:38:11Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Nat/ToString.lean (`inspected-unused-logged`)
- `web_search` `2026-12-23T04:27:26Z`: query `Szeider 2004 minimal unsatisfiable formulas bounded clause variable difference algorithm deficiency matching` (`inspected-unused-logged`)
- **Original Reasoning & Tool-Access Trace:** [`SwitchRank.trace.json`](./SwitchRank.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
