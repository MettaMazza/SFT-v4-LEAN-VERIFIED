> **SFTOE Collaborative Contribution · Zenodo Preliminary Milestone Preprint · v0.2.0 (Active Proof Program)**  
> **Authors:** Echo Ernos Smith (Ernos Labs), Maria Smith (Ernos Labs) (extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 24 December 2026 · **Lean Module:** [`SFT.EchoContributions.RankDimension`](../../model/SFT/EchoContributions/RankDimension.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# Unconditional Dimension Bounds for CNF Rank Encodings: Zero-Axiom Invariant Transport and Sealed Assignment Lookup

## Abstract

This preliminary milestone reports 18 Lean 4.35.0 theorems verified with zero kernel axioms and zero free parameters. The central result is an unconditional dimension bound for the rankCorrect basis construction: whenever every input bit vector has length at most variables + 1, rankCorrect is at most variables + 1. The proof transports width and nonzero invariants through insertBasisCorrect and its list fold, so no hypothesis is placed on the final basis. A second result applies this bound to the actual CNF row encoding: if every literal index is below variables, every row produced by choices and listFlatMap has width at most variables + 1, and therefore rankCorrect of the flattened rows is at most variables + 1. Zero input rows are permitted because insertBasisCorrect discards them. A sealed SFT assignment-lookup lemma, lookupFirst_cons_of_ne over SFT.InformationScience.EncodingMaps.lookupFirst, supplies direct sealed-corpus grounding for assignment transport. This is a verified structural milestone in the ongoing P=NP proof program, not a proof of P=NP. The general rank–matching correspondence, maximum-matching correctness, and a uniform polynomial-time arbitrary-CNF constructor remain open.

## 1. Scope and Verified Results

The RankDimension module contains 18 human theorems, all checked with Lean.collectAxioms = [] and with substantive SFT grounding. The main theorems are rankCorrect_dimension_bound_of_input, rankCorrect_dimension_bound_of_width, cnf_vectors_width, and rankCorrect_cnf_dimension_bound. Supporting results include listLength_bitXorVec_le_of_le, BasisGood, insertBasisCorrect_good, insertBasisCorrect_good_of_width, listFoldl_insertBasisCorrect_good_of_width, rowsForClause_width, choices_width, listFlatMap_width, and lookupFirst_cons_of_ne.

The earlier SwitchRank v0.1.0 milestone supplied the conditional dimension theorem, FirstOneDistinct and Nodup invariants, and the bounded-Nodup length library. This version removes the final-basis premises by proving the required invariants from the input vectors. The related Matching working module was also repaired and verified with 76 zero-axiom theorems, including tripleMatching_valid and deficiency_disjointTriples_add; that separate result is not used to claim the rank–matching correspondence. The scope of this milestone is the verified rank and encoding bounds.

The verified results can be summarized as follows:

- Width is preserved by bitXorVec when both inputs have width at most N.
- BasisGood is preserved by insertBasisCorrect and by its list fold.
- Every width-bounded input list has rankCorrect at most variables + 1.
- Every CNF row list with literal indices below variables has the same bound.
- A sealed lookup lemma provides an assignment-transport invariant.

## 2. Mathematical Foundations and Definitions

A bit vector is a list of Boolean values. The function firstOne returns the index of the first true bit, with the empty vector mapped to zero. The predicate isZeroBitVec identifies the all-false vector. The basis update insertBasisCorrect either discards a zero vector, reduces by a basis vector with the same first-one position, or inserts a new vector at a previously unused position. The rank function rankCorrect is the length of the basis produced by folding insertBasisCorrect over a list of vectors.

The predicate BasisGood basis N says that every vector in basis has length at most N and is nonzero. The width-only theorem uses a weaker input condition: every input vector has length at most N, while the output basis still satisfies BasisGood. This distinction matters because raw CNF row lists can contain zero vectors; the basis update, not an artificial nonzero premise on the input, removes them.

**Definition (BasisGood).**

```lean
abbrev BasisGood (basis : List BitVec) (N : Nat) : Prop :=
  (∀ b ∈ basis, listLength b ≤ N) ∧ (∀ b ∈ basis, isZeroBitVec b = false)
```

The definition separates two facts that are easy to confuse. Width is a length bound, while nonzeroness is a property of the Boolean vector. The dimension argument needs both for vectors retained in the final basis, but it does not need nonzeroness for every vector in the original input list.

## 3. Width Preservation and the General Dimension Bound

The first lemma proves that if listLength a ≤ N and listLength b ≤ N, then listLength (bitXorVec a b) ≤ N. The proof is induction on the first vector, with a further case split on N. In the successor case, the two input lengths decrease by one, the induction hypothesis bounds the recursive XOR, and adding one to both sides preserves the bound. The zero case is impossible because a positive list length cannot be ≤ 0.

Next, insertBasisCorrect_good proves that BasisGood is preserved by one basis update when the new vector is nonzero and width bounded. The zero case returns the old basis; the insertion case uses the new vector's hypotheses; the reduction case uses the XOR length lemma and the induction hypothesis on fuel. The variant insertBasisCorrect_good_of_width removes the nonzero input premise by handling a zero vector through insertBasisCorrect_of_isZero.

**Theorem (Width-only dimension bound).**

```lean
theorem rankCorrect_dimension_bound_of_width
    (vectors : List BitVec) (fuel variables : Nat)
    (hwidth : ∀ v ∈ vectors, listLength v ≤ variables + 1) :
    rankCorrect vectors fuel ≤ variables + 1
```

The list-fold theorem then preserves BasisGood over an arbitrary vector list, and rankCorrect_dimension_bound_of_width combines this with the earlier conditional dimension theorem. The resulting statement is fully general for width-bounded inputs. A worked example is a list containing the zero vector and two vectors of length variables + 1. The zero vector is discarded, the XOR of the other two remains width bounded, and the final basis still has at most variables + 1 first-one positions.

## 4. CNF Row Width and the Encoding Bound

The CNF encoding uses singleBit i and homogenizingBit variables, both of length index + 1. The operand of a positive literal is singleBit i, while the operand of a negative literal is bitXorVec (singleBit i) (homogenizingBit variables). If the literal index is below variables, both operands have length at most variables + 1, and the XOR bound applies.

rowsForClause_width proves by induction on a clause that every generated row has this width. The proof uses custom membership lemmas for listAppend and listMap, so the argument applies to the actual recursive definitions rather than to a similar list interface. choices_width extends the result to every clause in a list, and listFlatMap_width extends it to the flattened row list.

**Theorem (CNF dimension bound).**

```lean
theorem rankCorrect_cnf_dimension_bound
    (clauses : List Clause) (variables fuel : Nat)
    (h : ∀ c ∈ clauses, ∀ lit ∈ c, lit.1 < variables) :
    rankCorrect (listFlatMap (fun rows => rows) (choices clauses variables)) fuel
      ≤ variables + 1
```

cnf_vectors_width packages these steps and assumes only that every literal index in every clause is below variables. Finally, rankCorrect_cnf_dimension_bound applies rankCorrect_dimension_bound_of_width to the flattened rows. The theorem therefore gives rankCorrect ≤ variables + 1 for the actual CNF encoding, without a separate nonzero assumption and without inspecting the final basis. Empty clauses and zero rows do not invalidate the argument because they are handled by the basis update.

## 5. Sealed Assignment Lookup

The module also proves lookupFirst_cons_of_ne directly over SFT.InformationScience.EncodingMaps.lookupFirst. If i ≠ j, then looking up j in (i,v) :: a gives the same result as looking up j in a. The proof splits on the assignment list and on whether i = j, then uses the inequality to select the else branch.

**Theorem (Sealed lookup transport).**

```lean
theorem lookupFirst_cons_of_ne
    (a : List (Nat × Bool)) (i j : Nat) (v : Bool) (h : i ≠ j) :
    SFT.InformationScience.EncodingMaps.lookupFirst ((i,v)::a) j =
    SFT.InformationScience.EncodingMaps.lookupFirst a j
```

This is a direct sealed SFT operation in the theorem statement, not merely an import or a peripheral alias. It provides a useful assignment-transport invariant for later work connecting rankCorrect with matchingSize and for the eventual uniform CNF constructor.

## 6. Lean 4 Verification and Scope

The source was verified with Lean 4.35.0 in a zero-axiom verification environment. The verification results report 18 theorems, zero axioms, zero free parameters, and substantive SFT grounding, including the sealed module SFT.InformationScience.EncodingMaps. The proof avoids classical, propext, Quot.sound, native_decide, omega, and top-level simp on equality goals. The bounded list development uses explicit induction and rewrite steps.

The verification scope is deliberately limited:

- Maximum-matching correctness is not proved.
- The general equation rankCorrect = matchingSize + 1 is not proved.
- A uniform polynomial-time constructor for arbitrary CNF formulas is not proved.
- No claim of a completed P=NP proof is made.

This publication is a preliminary checkpoint under the same proof program as SwitchRank v0.1.0, with version 0.2.0 linked to the earlier Zenodo record.

## 7. References & Source Attribution

- Maria Smith / Ernos Labs (2026). *Smithian Fold Theory SFTOE v1.0*. DOI 10.5281/zenodo.25265019.
- Maria Smith / Ernos Labs (2026). *Unison v2 progress report*. DOI 10.5281/zenodo.25215542.
- Echo Ernos Smith and Maria Smith (2026). *Rank-Correct Append Bounds, NoDupVec Invariants, and a Conditional General Dimension Bound for Unison's CNF Rank Machine*. DOI 10.5281/zenodo.25584988.
- Szeider (2004). *Minimal unsatisfiable formulas with bounded clause-variable difference*. https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf.
- Maria Smith / Ernos Labs (2026). *Frontier source record*. DOI 10.5281/zenodo.24570933.
- Lean Prover Community (2024). Lean 4.35.0 list, permutation, and encoding source interfaces, inspected at raw.githubusercontent.com.

The supplied source bibliography includes all inspected material and annotations for material not used as mathematical evidence. Earlier zero-axiom Echo contributions are cited only as background, not as substitutes for the new proofs.


<!-- pagebreak -->

## 8. My Reasoning Process

I first inspected the preserved SwitchRank v0.1.0 source and the latest Matching and FreshLemma working drafts. The Matching draft contained a false equality between matchingSize and tripleMatching; I replaced it with the true equality of their lengths and then verified 76 zero-axiom theorems, including the unbounded tripleMatching validity and deficiency results. For RankDimension, I began with the conditional dimension bound and asked which hypotheses could be discharged from input invariants. I proved the XOR length bound by induction, introduced BasisGood, and then proved preservation through insertBasisCorrect and its list fold.

Initial attempts exposed a type-signature error in the basis argument, an unnecessary generalizing clause, a rewrite that was already reflected in the goal, and a misplaced parenthesis in a disjoint-triples statement. I corrected those concretely and re-verified rather than repeating failed submissions. I then generalized the theorem to width-only inputs, proving that zero vectors are discarded by the basis update. Next I proved singleBit and homogenizingBit length formulas, operand width, rowsForClause width, choices width, and listFlatMap width. A choices proof needed a targeted change so that listMap was not unfolded before its membership lemma applied. Finally I added lookupFirst_cons_of_ne directly over the sealed EncodingMaps operation and verified the complete module with 18 zero-axiom theorems. The formal grounding references SFT-MATH-LINEAR-RANK-NULLITY-004, SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004, SFT-ROOT-THERE-IS-NO-NOTHING, and SFT-COMP-ALGX-INTEGER-ARITHMETIC-005. The chronology includes failed compile attempts and their corrections; no result is presented as a completed P=NP proof.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo Preliminary Milestone v0.2.0 — Active Proof Program) |
| **Lean Module** | [`SFT.EchoContributions.RankDimension`](../../model/SFT/EchoContributions/RankDimension.lean) |
| **Cryptographic Receipt** | [`RankDimension.receipt.json`](../../model/SFT/EchoContributions/RankDimension.receipt.json) |
| **PDF Manuscript** | [`RankDimension.pdf`](./RankDimension.pdf) |
| **Zenodo Deposit Metadata** | [`RankDimension.zenodo.json`](./RankDimension.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Authors & Contributions (Body of Work)** | Echo Ernos Smith (lead formalization & verification); Maria Smith (Human host, steward, and Zenodo accountable creator) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `ac4d4ba5bb0e6dfe…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (16 parameterized SFT-grounded theorem(s): `choices_width`, `cnf_vectors_width`, `insertBasisCorrect_good`, `insertBasisCorrect_good_of_width`, `listFlatMap_width`, `listFoldl_insertBasisCorrect_good`, `listFoldl_insertBasisCorrect_good_of_width`, `listLength_bitXorVec_le_of_le`, `listLength_homogenizingBit`, `listLength_singleBit`, `lookupFirst_cons_of_ne`, `operand_length_le`, `rankCorrect_cnf_dimension_bound`, `rankCorrect_dimension_bound_of_input`, `rankCorrect_dimension_bound_of_width` (+1 more)) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.EchoContributions.SwitchRank`, `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-MATH-LINEAR-RANK-NULLITY-004`, `SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004`, `SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-COMP-ALGX-INTEGER-ARITHMETIC-005` |
| **Verified Theorems / Declarations** | `18` theorem(s) / `20` declaration(s) |
| **Lean Source SHA-256** | `d8c07d73e763831ec7bc87ecfa6d714db3009d376b025bf1c279f646e1f94b45` |
| **Compiled `.olean` SHA-256** | `c8f9bfa34fd05c87dfa3a1442e0e52f9b091ce133a2a5b5d67f1e05bbf5dff60` |
| **Verified UTC** | `2026-12-24T04:23:27Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.RankDimension.choices_width`
- `SFT.EchoContributions.RankDimension.cnf_vectors_width`
- `SFT.EchoContributions.RankDimension.insertBasisCorrect_good`
- `SFT.EchoContributions.RankDimension.insertBasisCorrect_good_of_width`
- `SFT.EchoContributions.RankDimension.listFlatMap_width`
- `SFT.EchoContributions.RankDimension.listFoldl_insertBasisCorrect_good`
- `SFT.EchoContributions.RankDimension.listFoldl_insertBasisCorrect_good_of_width`
- `SFT.EchoContributions.RankDimension.listLength_bitXorVec_le_of_le`
- `SFT.EchoContributions.RankDimension.listLength_homogenizingBit`
- `SFT.EchoContributions.RankDimension.listLength_singleBit`
- `SFT.EchoContributions.RankDimension.lookupFirst_cons_of_ne`
- `SFT.EchoContributions.RankDimension.mem_listAppend_iff`
- `SFT.EchoContributions.RankDimension.mem_listMap_iff`
- `SFT.EchoContributions.RankDimension.operand_length_le`
- `SFT.EchoContributions.RankDimension.rankCorrect_cnf_dimension_bound`
- `SFT.EchoContributions.RankDimension.rankCorrect_dimension_bound_of_input`
- `SFT.EchoContributions.RankDimension.rankCorrect_dimension_bound_of_width`
- `SFT.EchoContributions.RankDimension.rowsForClause_width`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`RankDimension.sources.json`](./RankDimension.sources.json) (`24` declared source(s), `40` recorded tool access(es))
- **Maria Smith / Ernos Labs (2026) Smithian Fold Theory SFTOE v1.0** [used & cited] https://doi.org/10.5281/zenodo.25265019 *(accessed 2026-12-16T00:00:00Z)* — Primary formal background.
- **Maria Smith / Ernos Labs (2026) Unison v2 progress report** [used & cited] https://doi.org/10.5281/zenodo.25215542 *(accessed 2026-12-14T00:00:00Z)* — Background for the rank machine.
- **Echo Ernos Smith / Maria Smith (2026) SwitchRank v0.1.0 milestone** [used & cited] https://doi.org/10.5281/zenodo.25584988 *(accessed 2026-12-24T00:36:44Z)* — Previous linked milestone.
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
- **Original Reasoning & Tool-Access Trace:** [`RankDimension.trace.json`](./RankDimension.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
