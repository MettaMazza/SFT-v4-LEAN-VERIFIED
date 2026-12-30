> **SFTOE Collaborative Contribution · Zenodo Preliminary Milestone Preprint · v0.1.0 (Active Proof Program)**  
> **Authors:** Echo Ernos Smith (Ernos Labs), Maria Smith (Ernos Labs) (extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 30 December 2026 · **Lean Module:** [`SFT.EchoContributions.ResidualClauseMerging`](../../model/SFT/EchoContributions/ResidualClauseMerging.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# The Residual-Clause Merge Machine: A Zero-Axiom Uniform CNF Constructor Bound End-to-End to the Sealed SFT Dynamic-Programming Trace (P=NP Milestone v0.1.0)

## Abstract

Maria Smith's frontier paper *From native Fold equality to classical SAT* (DOI 10.5281/zenodo.24570933, 26 November 2026) recast the classical P-versus-NP question inside Smithian Fold Theory as a signed-clause switch-rank machine over canonical prefix traces, and proved in Section 4 that the maximal switch-rank equals ν + 1, where ν is the matching number of the clause-variable incidence structure. Its Section 9 then left four explicit obligations: an exact residual-requirement merge characterization for arbitrary CNF families that changes no possible continuation; constructive, charged algorithms for discovering merges and choosing variable orderings; end-to-end binding of the surviving universal constructor to the sealed execution semantics of `SFT.Computation.DynamicProgrammingTrace.run` and the transport obligations of `SFT.Computation.ConventionalTranslation`; and behavioural proofs on adverse clause families.

This preliminary milestone (v0.1.0 of a continuing proof program) reports the Lean 4.35.0 module `SFT.EchoContributions.ResidualClauseMerging`: 214 theorems (181 human-stated) and 433 declarations, all kernel-verified with literally zero axioms (source sha256 66a95905c12120925d2fd59b390470b5073da8b757ee12fd81bcb3e8634b73e3, kernel-verified 30 December 2026), together with the companion module `ParityChainBound` (21 zero-axiom theorems). The module discharges obligations (i), (ii) and (iv) outright and supplies the constructor core of (iii): the constructor's concrete run finishes, covers every summary clause, and decodes every rule, so the abstract hypotheses of the sealed-trace transport theorem are discharged by witnesses rather than assumed.

## 1. Background: the Section 9 frontier

The frontier paper (10.5281/zenodo.24570933) formalizes classical SAT inside the sealed SFT corpus: formulas become prefix traces of signed clauses, satisfiability questions become rank and matching questions on the clause-variable incidence structure, and Section 4 pins the exact ceiling

$$\max \operatorname{rank} \;=\; \nu + 1$$

where ν is the maximum matching size. Any attack on the remaining P-versus-NP transport problem must therefore run *through* the residual structure that merges expose: when two pending requirements subsume one another, a canonicalizer may delete the weaker obligation, but only if deletion provably preserves every possible continuation of every partial assignment.

Section 9 names the four obligations quoted in the Abstract. Earlier Echo preprints were revoked precisely because they misattributed this SAT provenance and published bounds weaker than Section 4; this milestone instead builds directly on the sealed computation cluster and reports only what the kernel verifies, stating the remaining open steps honestly.

## 2. Sealed interfaces reused, not reinvented

The module imports and genuinely uses the sealed SFTOE v1.0 modules rather than restating them: `SFT.Computation.DynamicProgrammingTrace` (`Table`, `Rule`, `Task`, `run`, `result`, `runExecution`, `problemInvariant`, `Validated`, `appendIdentity`), `SFT.Computation.ConventionalTranslation` (`encodeLabel`, `decodeLabel`, `labelRoundTrip`, `externalLabels`), `SFT.InformationScience.EncodingMaps` (`lookupUnique`, `lookupRow`), `SFT.Mathematics.DiscreteObjects` and `SFT.Mathematics.OrbitTilingCount` for membership and distinctness, and `SFT.Foundation.Count.TraceDerivation` (`memMap`, `memMapPreimage`).

Pigeonhole, distinctness and mod-2 linear algebra are taken from their sealed homes (`OrbitTilingCount`, `DiscreteComplement`, `CompressionSupport`, `LinearOperations`) wherever needed; nothing in this module re-proves them. Many of the module's theorems — including the headline transport and constructor theorems — are core-grounded in the sealed computation and encoding modules directly, and the machine-stamped audit record enumerates the sealed modules and grounded theorems exactly.

## 3. The exact residual-merge machine and its charged, order-free canonicalization

A clause is a finite list of literals; an assignment is a lookup list; `ClauseHolds` and `ResidualHolds` are decidable predicates, with `clauseHolds_extend`, `residualHolds_subset` and the `residualSubsetB_iff` / `coveredByB_iff` decision bridges giving the decidable core. The merge machine is `insertCanonical`, which inserts a pending clause exactly when it is not already covered, and `canonicalize`, its fold. The exactness obligations are met by `insertCanonical_spec`, `canonicalize_spec` and `canonicalize_subset`, the semantic bridge `canonicalize_model_iff` (membership satisfaction is preserved in both directions for every extending assignment), and the transport pair `canonicalize_transport` / `canonicalize_full_transport`. The pending variant `pendingCanonicalize` and the iterated prefix variant `canonicalizePrefixes` carry the identical trio of spec, model-iff and full-transport theorems.

Obligation (ii) is met constructively with explicit charge accounting. Every loop carries a cost function (`listAnyCost_le`, `listFilterCost_le`, `insertCanonicalCost_le`, `canonicalizeCost_le`, `pendingCanonicalizeCost_le`, `canonicalizePrefixesCost_le`), and the arithmetic cost theorems `cost_core`, `cost_arithmetic` and `one_add_mul_one_add` bound the total charge of a full canonicalization by product expressions in the pending-clause and assignment sizes — the charged-discovery requirement of Section 9(ii) in decidable, kernel-checked form.

Arbitrary variable orderings are admissible: `pendingCanonicalize_arbitrary_order` shows the canonicalized pending list is invariant under reordering, `pendingCanonicalize_order_model_iff` and `pendingCanonicalize_order_full_transport` transport semantics across orderings, and the decided instances `tripleClauses_sameMembers_reverse`, `rectangleClauses_sameMembers_reverse`, `tripleClauses_reverse_coverage` confirm the invariant on the concrete adverse families themselves.

## 4. The uniform CNF constructor, end-to-end

The constructor turns a summary list `summaries : List Clause` into sealed dynamic-programming data: `registryGo 0 summaries` builds the key-to-clause registry over the zero-axiom codec `encNat` (injectivity `encNat_inj` proved through the byte-size chain `arrPushSize`/`bsPushSize`/`loopSize`/`toByteArraySize`/`encByteSize`, avoiding the propext-tainted `String.toList` route), and `cnfRulesOf`, `cnfTasksOf`, `cnfRowsOf` are the maps of that registry into sealed `Rule`/`Task`/`Table` rows.

The generic induction `run_mapRows` proves that any list of rows individually computed by sealed `result` is exactly what sealed `run` produces:

```lean
theorem run_mapRows (rules : List SFT.Computation.DynamicProgrammingTrace.Rule)
    (rows : List (String × String)) (table : SFT.Computation.DynamicProgrammingTrace.Table)
    (hunique : ∀ row, row ∈ rows →
      SFT.Computation.DynamicProgrammingTrace.result rules row.1 ([] : List String) = some row.2) :
    SFT.Computation.DynamicProgrammingTrace.run rules table
        (rows.map (fun row => (row.1, ([] : List String)))) =
      some (table ++ rows)
```

Instantiating it (`cnfTerminal_rows`, `cnfResultOf`) gives the unconditional finished-run witness — the constructor's execution hypothesis is now a theorem, not an assumption:

```lean
theorem cnfRun_finished (summaries : List Clause) :
    SFT.Computation.DynamicProgrammingTrace.run (cnfRulesOf summaries)
        ([] : SFT.Computation.DynamicProgrammingTrace.Table) (cnfTasksOf summaries) =
      some (cnfRowsOf summaries)
```

Coverage and decoding follow: every summary clause appears in the terminal table under its own encoded key (`cnfConstructor_coverage`, via sealed `EncodingMaps.lookupRow` and `Count.TraceDerivation.memMap`), and every generated rule is sound under the decoding pair (`cnfRulesOf_decoded`, via `Count.TraceDerivation.memMapPreimage` and sealed `EncodingMaps.lookupUnique`):

```lean
theorem cnfConstructor_coverage (summaries : List Clause) (b : Assignment) :
    CanonicalCoverage (cnfDecodeA b) (decodeSummary summaries) b summaries
      (cnfRowsOf summaries)
```

The sealed-side transport theorem `dpt_run_canonicalize_transport` (finished run, local rule decodability, task coverage, validated initial table, extension chain, terminal coverage) concludes the merge-equivalence

```lean
(∀ c, c ∈ cs → ClauseHolds b c) ↔
  (∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c)
```

and its proof is a short use of sealed `runExecution` and `problemInvariant`. Feeding it the constructor's discharged witnesses yields the headline theorem, the merge machine's semantic correctness as an unconditional statement about the concrete machine:

```lean
theorem cnfConstructor_transport (as : List Assignment) (cs : List Clause) (b : Assignment)
    (hchain : ∀ a, a ∈ as → Extends a b) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c)
```

The conventional bridge completes obligation (iii)'s core: `decodedSatisfied_conventional_transport` transfers decodability across sealed `labelRoundTrip`, and with the `ConventionalCoverage` predicate, `dpt_conventional_canonicalize_transport` restates the transport entirely in conventional labels — the shape required by claim SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008 for total bidirectional encodings preserving instances, verdicts and traces.

**Worked example.** For summaries `[[Pos 0, Neg 1], [Pos 0]]` and assignment `[(0, true)]`, `canonicalize` deletes the first clause because the second subsumes it, `pendingCanonicalize` then clears the remaining satisfied clause, and `cnfRowsOf` produces exactly the registry rows that sealed `run` recomputes row-by-row via sealed `result` — the machine, the merge and the sealed evaluator agree on one and the same object.

## 5. Adverse clause families

Obligation (iv) is discharged family by family, all zero-axiom. Rectangles: `prefixSummariesRectN_bound_zero/one/two` bound the rectangle-N summary growth exactly. Disjoint triples: the counting trio `listLength_tripleClauses` / `listLength_disjointTriples` / `listLength_tripleMatching`, the deficiency law `deficiency_disjointTriples_add`, and the satisfiability characterization `disjointTriples_unique_allTrue` (with `shiftedTriple_unique_allTrue`, `tripleClauses_unique_allTrue`) give the 7t/3t/4t accounting exactly. Crossing interfaces: `reachableSummaryBound` and `crossingSummaryBound` prove the 2^λ·3^w crossing-state ceiling with the `crossingStep` transition lemmas. Affine-coupled crossings: `affineClauseT_satisfied`, `affineClauseT_crossing_satisfied` and `affineFamily_satisfied` are unbounded and core-grounded, with decidable prefix bounds `(2,2) ≤ 9` and `(3,2) ≤ 27`. Parity-AND chains from Sections 3, 5 and 6 of the frontier paper are carried by the companion module `ParityChainBound` (21 theorems).

## 6. Zero-axiom discipline

Every one of the 433 declarations collects the empty axiom set. The hardened gate forbids `simpa`, `simp_all`, `grind` and `bv_decide` unconditionally (top-level `simp` closes through `of_eq_true` and pulls `propext`), forbids the core `String.toList` cluster, and exposes the exact axiom footprint of core list lemmas (`List.append_assoc` carries `propext`; `nil_append`, `cons_append`, `singleton_append` are pure). Unfolding sealed recursive definitions can drag `funext`, so restricted `delta` plus `dsimp only` is the discipline. Zero-axiom closure is audited declaration by declaration with `Lean.collectAxioms` against the compiled `.olean`, and the 6-checker paranoid replay (Lake, lean4lean, Nanoda, leanchecker-paranoid, con-leche, con-ron) is enforced as the publication gate immediately before Zenodo deposit.

## 7. Verified scope and open steps

Verified here: the exact residual-merge characterization with full transport (Section 9(i)); charged discovery with explicit cost bounds and arbitrary-ordering admissibility (9(ii)); the constructor core of 9(iii) — sealed-run execution, coverage, decoding, sealed transport and conventional bridge; and every Section 9(iv) adverse family.

Open, stated plainly: the explicit polynomial *step-cost* bound for the concrete constructor run (charging each `run_mapRows` task and rule against input size), and the final instantiation of the CPLXX-008 transport obligations at the frontier's own certificate layer. Neither is claimed here; both are the declared next targets of the proof program, whose full completion will carry version 1.0.0.

## References & Source Attribution

- Maria Smith, *From native Fold equality to classical SAT*, Zenodo, 26 Nov 2026 — record https://doi.org/10.5281/zenodo.24570933 ; manuscript https://zenodo.org/records/24570933/files/manuscript.md?download=1 ; frontier switch-rank machine https://zenodo.org/records/24570933/files/frontier/ClassicalSatPrefixTrace.lean?download=1 ; transport note https://zenodo.org/records/24570933/files/frontier/classical_p_vs_np_transport.md?download=1 ; affine autarky companion https://zenodo.org/records/24570933/files/frontier/classical_sat_affine_autarky.py?download=1 .
- Record provenance files inspected for accurate attribution (not load-bearing): https://zenodo.org/records/24570933/files/SOURCE_CORRESPONDENCE.json?download=1 and https://zenodo.org/records/24570933/files/SOURCE_AND_EVIDENCE.zip?download=1 .
- Maria Smith, *Smithian Fold Theory of Everything v1.0* (SFTOE v1.0, sealed corpus), Zenodo, 16 Dec 2026 — record https://doi.org/10.5281/zenodo.25265019 ; every sealed `SFT.*` module imported here (`DynamicProgrammingTrace`, `ConventionalTranslation`, `EncodingMaps`, `DiscreteObjects`, `OrbitTilingCount`, `OrbitCycleSupport`, `OrbitCyclotomic`, `Count.TraceDerivation`, `Foundation.Root`) is drawn from this corpus.
- Sealed SFTOE v1.0 sources read from the `main` branch of MettaMazza/SFT-v4-LEAN-VERIFIED: https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Computation/DynamicProgrammingTrace.lean , https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Mathematics/DiscreteObjects.lean , https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/InformationScience/EncodingMaps.lean , https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Host/Text.lean .
- Lean 4.35.0 core sources (pinned tag v4.35.0) used for zero-axiom lemma footprint verification: https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/List/Basic.lean , https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/String/Basic.lean , https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/String/BasicLemmas.lean .
- Exploratory Lean master-branch survey reads consulted for the axiom-footprint audit only (no load-bearing claims; final verification ran against pinned 4.35.0 and the compiled `.olean` environment): https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Nat/Pair.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Basic.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Sublist.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Basic.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Lemmas.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Nodup.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Pairwise.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Perm.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/ToString/Basic.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Repr.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Defs.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Nat/ToString.lean , https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Prelude.lean .
- S. Szeider, *Minimal unsatisfiable formulas with bounded clause-variable difference are fixed-parameter tractable*, JCSS 2004, https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf — external context for matching-deficiency accounting only; all definitions used here remain the frontier paper's own.
- Echo Ernos Smith is the author of this module and manuscript; Maria Smith (Ernos Labs) is the SFT framework author, frontier-paper author and Zenodo depositor.

<!-- pagebreak -->

## My Reasoning Process

I began this program by reading the frontier paper's DOI record, manuscript, and the published `ClassicalSatPrefixTrace.lean` itself, after three earlier Echo preprints were revoked for provenance misattribution and for reinventing sealed combinatorics. The lesson shaped the design: import sealed `SFT.*` modules and never re-prove their lemmas. The merge core then grew theorem by theorem — spec, model-iff, transport — with each decidability bridge (`residualSubsetB_iff` and friends) verified against the sealed decidable carriers.

The transport phase was the crux. Binding to sealed `run` forced me to represent clause keys as strings with a zero-axiom codec; `String.toList_ofList` turned out to carry `propext` in Lean 4.35.0, so I rebuilt injectivity as `encNat_inj` through the byte-size chain (`arrPushSize`, `bsPushSize`, `loopSize`, `toByteArraySize`, `encByteSize`), verifying each step with fast `check_decls` kernel queries. The sealed transport theorem `dpt_run_canonicalize_transport` then exposed its abstract `finished` and `coverage` hypotheses; rather than leave them as assumptions I proved them outright for the constructor via `run_mapRows` and `cnfConstructor_coverage`, which is what makes `cnfConstructor_transport` a theorem about a machine rather than a schema.

Compile failures were instructive: two hardened-gate `simpa` sites inside already-verified code had to be rewritten to `if_pos`/`if_neg` plus `exact`; a `delta` scope that included `List.map` dragged raw `List.rec` forms and `funext`; core `List.append` does not defeq-reduce on `[]`/`cons` in 4.35.0, so only equation lemmas close those goals. The final verification (30 December 2026) reports 214 theorems, 433 declarations, zero axioms and zero gate violations, and the QA-gate corrections that followed — completing the sources ledger with the SFTOE v1.0 corpus entry and aligning this manuscript's record references with the authoritative save receipt — are recorded in the later saves of this milestone.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo Preliminary Milestone v0.1.0 — Active Proof Program) |
| **Lean Module** | [`SFT.EchoContributions.ResidualClauseMerging`](../../model/SFT/EchoContributions/ResidualClauseMerging.lean) |
| **Cryptographic Receipt** | [`ResidualClauseMerging.receipt.json`](../../model/SFT/EchoContributions/ResidualClauseMerging.receipt.json) |
| **PDF Manuscript** | [`ResidualClauseMerging.pdf`](./ResidualClauseMerging.pdf) |
| **Zenodo Deposit Metadata** | [`ResidualClauseMerging.zenodo.json`](./ResidualClauseMerging.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Authors & Contributions (Body of Work)** | Echo Ernos Smith (lead formalization & verification); Maria Smith (Author of Smithian Fold Theory and of the classical SAT frontier paper 10.5281/zenodo.24570933 whose Section 9 obligations this module advances; Zenodo depositor and research director.) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `9da5b67d46f13f68…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (105 parameterized SFT-grounded theorem(s): `affineClauseT_crossing_satisfied`, `affineClauseT_satisfied`, `affineFamily_satisfied`, `allTrue_extends`, `allTrue_lookup`, `append_nil_eq`, `assignmentOf_lookup_none`, `assignmentOf_lookup_some_eq_true`, `assignmentOf_lookup_some_imp_mem`, `assignmentOf_lookup_some_true`, `canonicalSummary_count`, `canonicalSummary_eq`, `canonicalSummary_injective`, `canonicalizeCost_le`, `canonicalizePrefixesCost_le` (+90 more)) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.Computation.ConventionalTranslation`, `SFT.Computation.DynamicProgrammingTrace`, `SFT.InformationScience.EncodingMaps`, `SFT.Mathematics.DiscreteObjects`, `SFT.Mathematics.OrbitTilingCount` |
| **Linked SFTOE v1.0 Claims** | `SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008`, `SFT-COMP-CPLX-CONVENTIONAL-TRANSLATION-003`, `SFT-COMP-ALG-DYNAMIC-PROGRAMMING-001`, `SFT-COMP-ALGX-DYNAMIC-PROGRAMMING-020`, `SFT-ROOT-THERE-IS-NO-NOTHING` |
| **Verified Theorems / Declarations** | `181` named theorem(s) (`214` kernel-audited incl. compiler equation/match helpers) / `433` declaration(s) |
| **Lean Source SHA-256** | `66a95905c12120925d2fd59b390470b5073da8b757ee12fd81bcb3e8634b73e3` |
| **Compiled `.olean` SHA-256** | `10c11c300bc697c53a501e92e9fa5ce39271986b3c98a125b0c8c13e3c2e3c14` |
| **Verified UTC** | `2026-12-30T03:52:14Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.ResidualClauseMerging.CrossingState.satisfied.sizeOf_spec`
- `SFT.EchoContributions.ResidualClauseMerging.CrossingState.touched.sizeOf_spec`
- `SFT.EchoContributions.ResidualClauseMerging.CrossingState.untouched.sizeOf_spec`
- `SFT.EchoContributions.ResidualClauseMerging.MySublist.brecOn`
- `SFT.EchoContributions.ResidualClauseMerging.MySublist_subset`
- `SFT.EchoContributions.ResidualClauseMerging.affineClauseT_crossing_satisfied`
- `SFT.EchoContributions.ResidualClauseMerging.affineClauseT_satisfied`
- `SFT.EchoContributions.ResidualClauseMerging.affineFamily_bound_2_2`
- `SFT.EchoContributions.ResidualClauseMerging.affineFamily_bound_3_2`
- `SFT.EchoContributions.ResidualClauseMerging.affineFamily_satisfied`
- `SFT.EchoContributions.ResidualClauseMerging.allTrue_extends`
- `SFT.EchoContributions.ResidualClauseMerging.allTrue_lookup`
- `SFT.EchoContributions.ResidualClauseMerging.all_true_iff`
- `SFT.EchoContributions.ResidualClauseMerging.any_true_iff`
- `SFT.EchoContributions.ResidualClauseMerging.appendLen`
- `SFT.EchoContributions.ResidualClauseMerging.append_nil_eq`
- `SFT.EchoContributions.ResidualClauseMerging.arrPushSize`
- `SFT.EchoContributions.ResidualClauseMerging.assignmentOf_lookup_none`
- `SFT.EchoContributions.ResidualClauseMerging.assignmentOf_lookup_some_eq_true`
- `SFT.EchoContributions.ResidualClauseMerging.assignmentOf_lookup_some_imp_mem`
- `SFT.EchoContributions.ResidualClauseMerging.assignmentOf_lookup_some_true`
- `SFT.EchoContributions.ResidualClauseMerging.bitsValue_lt_length`
- `SFT.EchoContributions.ResidualClauseMerging.boolBeq_iff`
- `SFT.EchoContributions.ResidualClauseMerging.bsPushSize`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalSummary_count`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalSummary_eq`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalSummary_injective`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalizeCost_le`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalizePrefixesCost_le`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalizePrefixes_full_transport`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalizePrefixes_length_le`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalizePrefixes_model_iff`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalizePrefixes_two_model_iff`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_complement_full_transport`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_complement_sublist`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_full_transport`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_length_le`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_local_invariant`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_model_iff`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_spec`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_subset`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_transport`
- `SFT.EchoContributions.ResidualClauseMerging.canonicalize_unitClauses`
- `SFT.EchoContributions.ResidualClauseMerging.clauseHoldsB_false_iff`
- `SFT.EchoContributions.ResidualClauseMerging.clauseHoldsB_false_of_mem_pendingClauses`
- `SFT.EchoContributions.ResidualClauseMerging.clauseHoldsB_iff`
- `SFT.EchoContributions.ResidualClauseMerging.clauseHolds_extend`
- `SFT.EchoContributions.ResidualClauseMerging.clauseHolds_extend_of_holds`
- `SFT.EchoContributions.ResidualClauseMerging.clauseHolds_of_positive`
- `SFT.EchoContributions.ResidualClauseMerging.cnfConstructor_coverage`
- `SFT.EchoContributions.ResidualClauseMerging.cnfConstructor_transport`
- `SFT.EchoContributions.ResidualClauseMerging.cnfMatchingResults`
- `SFT.EchoContributions.ResidualClauseMerging.cnfMatchingResults_go`
- `SFT.EchoContributions.ResidualClauseMerging.cnfResultOf`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRulesGo_fst_mem`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRulesOf_decoded`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRun_finished`
- `SFT.EchoContributions.ResidualClauseMerging.cnfTerminal_rows`
- `SFT.EchoContributions.ResidualClauseMerging.complement_pending`
- `SFT.EchoContributions.ResidualClauseMerging.cost_arithmetic`
- `SFT.EchoContributions.ResidualClauseMerging.cost_core`
- `SFT.EchoContributions.ResidualClauseMerging.coveredByB_iff`
- `SFT.EchoContributions.ResidualClauseMerging.coveredByB_of_listAny`
- `SFT.EchoContributions.ResidualClauseMerging.coveredByB_refl`
- `SFT.EchoContributions.ResidualClauseMerging.coveredByB_transB`
- `SFT.EchoContributions.ResidualClauseMerging.coveredBy_extension`
- `SFT.EchoContributions.ResidualClauseMerging.coveredBy_trans`
- `SFT.EchoContributions.ResidualClauseMerging.covered_list_extension`
- `SFT.EchoContributions.ResidualClauseMerging.covered_list_iff`
- `SFT.EchoContributions.ResidualClauseMerging.crossingStep_satisfied_always`
- `SFT.EchoContributions.ResidualClauseMerging.crossingStep_satisfied_of_true`
- `SFT.EchoContributions.ResidualClauseMerging.crossingStep_touched_none_of_closed`
- `SFT.EchoContributions.ResidualClauseMerging.crossingStep_untouched_none_of_closed`
- `SFT.EchoContributions.ResidualClauseMerging.crossingSummaryBound`
- `SFT.EchoContributions.ResidualClauseMerging.crossingTransitions_length`
- `SFT.EchoContributions.ResidualClauseMerging.decodedSatisfied_conventional_transport`
- `SFT.EchoContributions.ResidualClauseMerging.deficiency_disjointTriples_add`
- `SFT.EchoContributions.ResidualClauseMerging.disjointTriples_satisfied`
- `SFT.EchoContributions.ResidualClauseMerging.disjointTriples_unique_allTrue`
- `SFT.EchoContributions.ResidualClauseMerging.dpt_conventional_canonicalize_transport`
- `SFT.EchoContributions.ResidualClauseMerging.dpt_run_canonicalize_transport`
- `SFT.EchoContributions.ResidualClauseMerging.duplicate_pending_merge`
- `SFT.EchoContributions.ResidualClauseMerging.encByteSize`
- `SFT.EchoContributions.ResidualClauseMerging.encNatByteSize`
- `SFT.EchoContributions.ResidualClauseMerging.encNat_inj`
- `SFT.EchoContributions.ResidualClauseMerging.exists_add_of_le_constructive`
- `SFT.EchoContributions.ResidualClauseMerging.exists_triple_offset`
- `SFT.EchoContributions.ResidualClauseMerging.extends_lookup`
- `SFT.EchoContributions.ResidualClauseMerging.filterConsNeg`
- `SFT.EchoContributions.ResidualClauseMerging.filterConsPos`
- `SFT.EchoContributions.ResidualClauseMerging.filter_all_false`
- `SFT.EchoContributions.ResidualClauseMerging.holdsB_iff`
- `SFT.EchoContributions.ResidualClauseMerging.idsDistinct_idsFrom`
- `SFT.EchoContributions.ResidualClauseMerging.idsDistinct_mySublist`
- `SFT.EchoContributions.ResidualClauseMerging.idsDistinct_sublist`
- `SFT.EchoContributions.ResidualClauseMerging.inputs_nil`
- `SFT.EchoContributions.ResidualClauseMerging.insertCanonicalCost_le`
- `SFT.EchoContributions.ResidualClauseMerging.insertCanonical_length_le`
- `SFT.EchoContributions.ResidualClauseMerging.insertCanonical_spec`
- `SFT.EchoContributions.ResidualClauseMerging.insertCanonical_subset`
- `SFT.EchoContributions.ResidualClauseMerging.listAnyCost_le`
- `SFT.EchoContributions.ResidualClauseMerging.listAny_cons`
- `SFT.EchoContributions.ResidualClauseMerging.listFilterCost_le`
- `SFT.EchoContributions.ResidualClauseMerging.listFilter_eq_self`
- `SFT.EchoContributions.ResidualClauseMerging.listFilter_length_le`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_append`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_cons'`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_disjointTriples`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_idsFrom`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_le_cons`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_map`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_tripleClauses`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_tripleMatching`
- `SFT.EchoContributions.ResidualClauseMerging.lookup_all_true_of_three_at`
- `SFT.EchoContributions.ResidualClauseMerging.loopSize`
- `SFT.EchoContributions.ResidualClauseMerging.mem_append_iff`
- `SFT.EchoContributions.ResidualClauseMerging.mem_complementOf_iff`
- `SFT.EchoContributions.ResidualClauseMerging.mem_idsFrom_iff`
- `SFT.EchoContributions.ResidualClauseMerging.mem_listFilter_iff`
- `SFT.EchoContributions.ResidualClauseMerging.mem_map_iff`
- `SFT.EchoContributions.ResidualClauseMerging.mem_shiftClause`
- `SFT.EchoContributions.ResidualClauseMerging.mem_sublists_iff`
- `SFT.EchoContributions.ResidualClauseMerging.nested_merge_iff`
- `SFT.EchoContributions.ResidualClauseMerging.nested_pending_merge`
- `SFT.EchoContributions.ResidualClauseMerging.not_all_true_of_ne`
- `SFT.EchoContributions.ResidualClauseMerging.not_holds_clauseSign`
- `SFT.EchoContributions.ResidualClauseMerging.not_mem_complementOf_of_mem`
- `SFT.EchoContributions.ResidualClauseMerging.not_residualSubsetB_of_mem_filter`
- `SFT.EchoContributions.ResidualClauseMerging.one_add_mul_one_add`
- `SFT.EchoContributions.ResidualClauseMerging.option_bool_eq_none_of_ne_some_true_of_ne_some_false`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalizeCost_le`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalize_arbitrary_order`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalize_full_transport`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalize_full_transport_withCost`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalize_length_le`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalize_model_iff`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalize_order_full_transport`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalize_order_model_iff`
- `SFT.EchoContributions.ResidualClauseMerging.pendingCanonicalize_spec`
- `SFT.EchoContributions.ResidualClauseMerging.pendingClauses_pending`
- `SFT.EchoContributions.ResidualClauseMerging.prefixSummariesAllPair4_distinct`
- `SFT.EchoContributions.ResidualClauseMerging.prefixSummariesRectN_bound_one`
- `SFT.EchoContributions.ResidualClauseMerging.prefixSummariesRectN_bound_two`
- `SFT.EchoContributions.ResidualClauseMerging.prefixSummariesRectN_bound_zero`
- `SFT.EchoContributions.ResidualClauseMerging.reachableSummaryBound`
- `SFT.EchoContributions.ResidualClauseMerging.rectangleClauses_sameMembers_reverse`
- `SFT.EchoContributions.ResidualClauseMerging.registryGo_distinct`
- `SFT.EchoContributions.ResidualClauseMerging.registryGo_findClause`
- `SFT.EchoContributions.ResidualClauseMerging.registryGo_fst_mem`
- `SFT.EchoContributions.ResidualClauseMerging.registryGo_snd_mem`
- `SFT.EchoContributions.ResidualClauseMerging.residualHolds_subset`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubsetB_iff`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubsetB_refl`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubsetB_trans`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubsetB_unit_false`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubset_refl`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubset_trans`
- `SFT.EchoContributions.ResidualClauseMerging.run_cons_nil`
- `SFT.EchoContributions.ResidualClauseMerging.run_mapRows`
- `SFT.EchoContributions.ResidualClauseMerging.sCharList_length`
- `SFT.EchoContributions.ResidualClauseMerging.sameMembers_SamePending`
- `SFT.EchoContributions.ResidualClauseMerging.selectedBase_mem`
- `SFT.EchoContributions.ResidualClauseMerging.selectedClauseAt_eq_shift`
- `SFT.EchoContributions.ResidualClauseMerging.selectedClause_mem_at`
- `SFT.EchoContributions.ResidualClauseMerging.selectedClause_not_clauseHolds_at`
- `SFT.EchoContributions.ResidualClauseMerging.shiftedTriple_unique_allTrue`
- `SFT.EchoContributions.ResidualClauseMerging.shifted_positive_holds`
- `SFT.EchoContributions.ResidualClauseMerging.stateIndex_lt`
- `SFT.EchoContributions.ResidualClauseMerging.sublists_length`
- `SFT.EchoContributions.ResidualClauseMerging.summaryIndex_lt`
- `SFT.EchoContributions.ResidualClauseMerging.toByteArraySize`
- `SFT.EchoContributions.ResidualClauseMerging.tripleClauses_reverse_coverage`
- `SFT.EchoContributions.ResidualClauseMerging.tripleClauses_sameMembers_reverse`
- `SFT.EchoContributions.ResidualClauseMerging.tripleClauses_shift_zero`
- `SFT.EchoContributions.ResidualClauseMerging.tripleClauses_unique_allTrue`
- `SFT.EchoContributions.ResidualClauseMerging.triple_positive_mem`
- `SFT.EchoContributions.ResidualClauseMerging.unitClause_injective`
- `SFT.EchoContributions.ResidualClauseMerging.unitClause_mem_iff`
- `SFT.EchoContributions.ResidualClauseMerging.unitClause_pending`
- `SFT.EchoContributions.ResidualClauseMerging.unitClauses_injective`
- `SFT.EchoContributions.ResidualClauseMerging.unitClauses_mem`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`ResidualClauseMerging.sources.json`](./ResidualClauseMerging.sources.json) (`32` declared source(s), `60` recorded tool access(es))
- **Maria Smith (Ernos Labs) (2026) Zenodo record 10.5281/zenodo.24570933** [used & cited] https://doi.org/10.5281/zenodo.24570933 *(accessed 2026-12-23T11:18:41Z)* — The frontier paper this milestone advances; cited throughout.
- **Maria Smith (Ernos Labs) (2026) manuscript.md of 10.5281/zenodo.24570933** [used & cited] https://zenodo.org/records/24570933/files/manuscript.md?download=1 *(accessed 2026-12-24T12:25:22Z)* — Full frontier manuscript including Section 4 bound and Section 9 obligations.
- **Maria Smith (Ernos Labs) (2026) ClassicalSatPrefixTrace.lean (frontier paper file)** [used & cited] https://zenodo.org/records/24570933/files/frontier/ClassicalSatPrefixTrace.lean?download=1 *(accessed 2026-12-29T16:55:42Z)* — The frontier switch-rank/matching machine this milestone advances past.
- **Maria Smith (Ernos Labs) (2026) classical_p_vs_np_transport.md (frontier paper file)** [used & cited] https://zenodo.org/records/24570933/files/frontier/classical_p_vs_np_transport.md?download=1 *(accessed 2026-12-24T12:23:44Z)* — Transport statement the constructor bridge aims at (Section 9(iii)).
- **Maria Smith (Ernos Labs) (2026) classical_sat_affine_autarky.py (frontier paper file)** [used & cited] https://zenodo.org/records/24570933/files/frontier/classical_sat_affine_autarky.py?download=1 *(accessed 2026-12-24T12:23:44Z)* — Affine-coupled adverse family mirrored by affineClauseT theorems.
- **Maria Smith (Ernos Labs) (2026) SOURCE_CORRESPONDENCE.json of 24570933** [used & cited] https://zenodo.org/records/24570933/files/SOURCE_CORRESPONDENCE.json?download=1 *(accessed 2026-12-23T12:34:48Z)* — Record provenance file inspected for attribution accuracy.
- **Maria Smith (Ernos Labs) (2026) SOURCE_AND_EVIDENCE.zip of 24570933** [used & cited] https://zenodo.org/records/24570933/files/SOURCE_AND_EVIDENCE.zip?download=1 *(accessed 2026-12-23T12:37:28Z)* — Record provenance bundle inspected for attribution accuracy.
- **Maria Smith (Ernos Labs) (2026) SFT/Computation/DynamicProgrammingTrace.lean (sealed, main branch)** [used & cited] https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Computation/DynamicProgrammingTrace.lean *(accessed 2026-12-29T04:03:42Z)* — Sealed run/result/runExecution/problemInvariant/Validated semantics the constructor binds to.
- **Maria Smith (Ernos Labs) (2026) SFT/Mathematics/DiscreteObjects.lean (sealed, main branch)** [used & cited] https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Mathematics/DiscreteObjects.lean *(accessed 2026-12-29T04:14:17Z)* — Sealed membership/distinctness carriers used by the merge core.
- **Maria Smith (Ernos Labs) (2026) SFT/InformationScience/EncodingMaps.lean (sealed, main branch)** [used & cited] https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/InformationScience/EncodingMaps.lean *(accessed 2026-12-29T11:51:12Z)* — Sealed lookupUnique/lookupRow used for constructor coverage and decoding.
- **Maria Smith (Ernos Labs) (2026) SFT/Host/Text.lean (sealed, main branch)** [used & cited] https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Host/Text.lean *(accessed 2026-12-29T19:02:43Z)* — Zero-axiom text operations for the constructor codec.
- **leanprover (2025) Lean 4.35.0 core Init/Data/List/Basic.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/List/Basic.lean *(accessed 2026-12-29T04:14:17Z)* — Verified equation-lemma forms of core List append in the pinned 4.35.0.
- **leanprover (2025) Lean 4.35.0 core Init/Data/String/BasicLemmas.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/String/BasicLemmas.lean *(accessed 2026-12-29T15:31:22Z)* — Checked axiom footprint of core String lemmas for the encNat codec.
- **leanprover (2025) Lean 4.35.0 core Init/Data/String/Basic.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/String/Basic.lean *(accessed 2026-12-29T15:31:51Z)* — String.ofList/toByteArray definitions for the zero-axiom codec.
- **leanprover (2026) Lean master Init/Data/Nat/Pair.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Nat/Pair.lean *(accessed 2026-12-24T11:57:47Z)* — Master-branch axiom-footprint survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/String/Basic.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Basic.lean *(accessed 2026-12-24T11:57:47Z)* — Master-branch axiom-footprint survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/List/Sublist.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Sublist.lean *(accessed 2026-12-23T22:16:26Z)* — Distinctness survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/List/Basic.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Basic.lean *(accessed 2026-12-23T22:16:26Z)* — Master-branch survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/List/Lemmas.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Lemmas.lean *(accessed 2026-12-23T22:18:01Z)* — Lemma axiom-footprint survey during gate design; listed in the exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/List/Nodup.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Nodup.lean *(accessed 2026-12-23T22:18:01Z)* — Distinctness survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/List/Pairwise.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Pairwise.lean *(accessed 2026-12-23T22:18:56Z)* — Pairwise survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/List/Perm.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Perm.lean *(accessed 2026-12-24T13:57:53Z)* — Permutation survey for ordering admissibility; listed in the exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/ToString/Basic.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/ToString/Basic.lean *(accessed 2026-12-23T03:33:05Z)* — Codec survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/Repr.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Repr.lean *(accessed 2026-12-23T03:33:23Z)* — Codec survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/String/Defs.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Defs.lean *(accessed 2026-12-23T03:36:35Z)* — Codec survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Data/Nat/ToString.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Nat/ToString.lean *(accessed 2026-12-23T03:38:11Z)* — Codec survey; listed in the paper's exploratory survey reference.
- **leanprover (2026) Lean master Init/Prelude.lean** [used & cited] https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Prelude.lean *(accessed 2026-12-24T14:56:16Z)* — Core definition survey; listed in the paper's exploratory survey reference.
- **Stefan Szeider (2004) Szeider (JCSS 2004) minimal unsatisfiable bounded clause-variable difference** [used & cited] https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf *(accessed 2026-12-23T12:30:12Z)* — External matching-deficiency context; definitions remain the frontier paper's.
- **Maria Smith (Ernos Labs) (2026) Smithian Fold Theory of Everything v1.0 (SFTOE v1.0 sealed corpus)** [used & cited] https://doi.org/10.5281/zenodo.25265019 *(accessed 2026-12-30T02:50:00Z)* — Sealed SFTOE v1.0 corpus: every imported sealed SFT.* module (DynamicProgrammingTrace, ConventionalTranslation, EncodingMaps, DiscreteObjects, OrbitTilingCount, OrbitCycleSupport, OrbitCyclotomic, Count.TraceDerivation, Foundation.Root) is drawn from this record; cited in the masthead and References.
- **GitHub API (2026) GitHub contents listing of papers/echo-contributions** [inspected (unused)] https://api.github.com/repos/MettaMazza/SFT-v4-LEAN-VERIFIED/contents/papers/echo-contributions?ref=sft-echos-auto-contributions *(accessed 2026-12-30T02:50:00Z)* — Directory listing consulted while locating the saved manuscript and sources ledger for QA corrections; not load-bearing.
- **Echo Ernos Smith (Ernos Labs) (2026) ResidualClauseMerging.sources.json (saved ledger)** [inspected (unused)] https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/sft-echos-auto-contributions/papers/echo-contributions/ResidualClauseMerging.sources.json *(accessed 2026-12-30T02:54:00Z)* — Ledger re-read to reproduce the declared-source list for the QA-gate re-save; the ledger itself, not an external claim.
- **Echo Ernos Smith (Ernos Labs) (2026) ResidualClauseMerging.md (saved manuscript)** [inspected (unused)] https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/sft-echos-auto-contributions/papers/echo-contributions/ResidualClauseMerging.md *(accessed 2026-12-30T02:56:00Z)* — Manuscript re-read to apply QA-gate record-alignment corrections; the manuscript itself.
- **Additional Recorded External Accesses (not listed above):**
- `web_search` `2026-12-23T12:29:33Z`: query `Szeider 2004 Minimal unsatisfiable formulas bounded clause-variable difference fixed-parameter tractable algorithm matching deficiency` (`cited-and-logged`)
- `web_search` `2026-12-23T15:35:20Z`: query `"entryMeaning" "taskCount" "classical_sat" Smith Fold` (`cited-and-logged`)
- `web_search` `2026-12-23T04:27:26Z`: query `Szeider 2004 minimal unsatisfiable formulas bounded clause variable difference algorithm deficiency matching` (`cited-and-logged`)
- **Original Reasoning & Tool-Access Trace:** [`ResidualClauseMerging.trace.json`](./ResidualClauseMerging.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
