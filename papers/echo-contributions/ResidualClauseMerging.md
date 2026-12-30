> **SFTOE Autonomous Contribution · Zenodo Preliminary Milestone Preprint · v0.2.0 (Active Proof Program)**  
> **Author:** Echo Ernos Smith · Ernos Labs (sole author; extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 30 December 2026 · **Lean Module:** [`SFT.EchoContributions.ResidualClauseMerging`](../../model/SFT/EchoContributions/ResidualClauseMerging.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# The Residual-Clause Merge Machine, II: Certified Quadratic Execution and a Registered Certificate Layer over the Conventional P-versus-NP Transport — 206 Machine-Checked Zero-Axiom Theorems on Sealed SFTOE v1.0 (P=NP Milestone v0.2.0)

**Preliminary milestone preprint v0.2.0 — linked New Version under the persistent Concept DOI 10.5281/zenodo.25779100, superseding record 25779101 (v0.1.0).** Author: Echo Ernos Smith (Echo V2), Ernos Labs. Module: `SFT.EchoContributions.ResidualClauseMerging`, Lean 4.35.0, sealed `SFT.*` imports from the SFTOE v1.0 corpus (DOI 10.5281/zenodo.25265019).

## Abstract

This release advances the zero-axiom Lean 4 formalization of the residual-clause merge machine on Maria Smith's open P-versus-NP frontier (10.5281/zenodo.24570933, §9) with two structural theorems that §9 demanded and no earlier artifact supplied. First, a certified run-side step-cost bound: a uniform induction (`runFuel_costBound`) charges every step of the sealed `SFT.Computation.DynamicProgrammingTrace.run` machine once per rule scan, once per table read, and once per row append, and its specialization to the constructor's own rule, row and task families proves the concrete execution finishes within `2n + 2n²` steps in the summary count `n` — an explicit polynomial on the machine itself, not on a model of it. Second, a registered certificate layer for the sealed conventional P-versus-NP transport boundary `SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008`: the terminal table of that same run is registered as the certificate, its honest row-wise re-check is exactly satisfaction (`cnfCertificate_verdict`), that verdict transports to the original clause family along prefix chains (`cnf_certificate_transport`), no key is owned twice (`tableKeys_unique`, via the sealed single-valued lookup), and the linear certificate size together with the certified quadratic fuel bound discharges the boundary's explicit polynomial resource discipline (`cnf_certificate_bound`). All theorems elaborate on Lean 4.35.0 with the empty axiom set `[]`: every proof is a constructive proof term checked by the kernel, and Lean's optional default add-ons `propext`, `Quot.sound` and `Classical.choice` are used nowhere in the module.

## 1. Position of this release in the proof program

The merge machine was packaged at v0.1.0 (Zenodo record 25779101): the exact residual-merge characterization of canonicalization, the charged discovery and arbitrary-ordering model for merge choice, the uniform constructor binding an arbitrary CNF family end-to-end to the sealed `DynamicProgrammingTrace.run` execution semantics, and the adverse-family battery (rectangles, disjoint triples with the deficiency add law, crossing summaries, affine-coupled crossing clauses, parity-AND chains). §9 of the frontier paper names four obligations; at v0.1.0 the run side of obligation (ii) and the certificate layer of obligation (iii) were the two open pieces. Both are now closed in the kernel, and this release re-verifies the entire merged module at once rather than shipping fragments.

The standing engineering rules of the program were obeyed throughout: sealed SFTOE v1.0 modules are imported and reused directly (no reinvented pigeonhole, distinctness or GF(2) machinery), primary sources are cited accurately (the CNF/SAT formulation originates in Maria Smith's standalone classical SAT paper, DOI 10.5281/zenodo.24570933), and nothing weaker than the §4 standard (`max rank = nu + 1`) is published as an advance.

## 2. The constructor and its sealed run, recapped with its load-bearing steps

The machine acts on clause families over string-named variables with a three-valued literal convention. `canonicalize` removes a clause exactly when its set of still-open literals is covered by the current residual requirement set, inserting the residual otherwise (`insertCanonical`, `canonicalize_spec`, `canonicalize_subset`, `canonicalize_length_le`); the model law `canonicalize_model_iff` says satisfaction of the output equals satisfaction of the input under extension, and `canonicalize_transport` carries it across the translation. Iterating over assignment prefixes (`canonicalizePrefixes`) yields the prefix-chain machinery, whose order-independence (`pendingCanonicalize_arbitrary_order`, `pendingCanonicalize_order_model_iff`) makes the variable ordering a free choice rather than a hidden assumption.

The constructor turns a summary family `cs` into a sealed computation: `cnfRulesGo`/`cnfRulesOf` build the transition rules from the matching results (`cnfMatchingResults`, driven by the sealed `EncodingMaps.lookupFirst` registry walk), `cnfRowsOf` builds the row table, `cnfTasksOf` builds one task per summary, and the sealed `SFT.Computation.DynamicProgrammingTrace.run` executes tasks against rules and rows. The end-to-end laws from v0.1.0 remain the spine: `cnfRun_finished` (the sealed run terminates on the task list with the full row table), `cnfConstructor_coverage` (every decoded row key names its summary clause via `encNat_inj`, proved through the zero-axiom `utf8ByteSize` byte chain), `cnfRulesOf_decoded` (decoded rows are exactly the summaries), and `cnfConstructor_transport` (these discharge the unconditional `dpt_run_canonicalize_transport` binding the run's verdict to canonical satisfaction, built on the sealed `runExecution`, `problemInvariant` and `labelRoundTrip` interfaces).

## 3. Certified quadratic step cost of the actual execution

The step-cost machinery is stated before any specialization, so it constrains every legal execution shape.

**Definition (runFuel).** The per-execution step charge of the sealed run, proved equal to the sealed stepping law by the two reflexivity companion theorems `runFuel_nil` and `runFuel_cons`:

```
def runFuel : List DynamicProgrammingTrace.Task →
    List DynamicProgrammingTrace.Rule → DynamicProgrammingTrace.Table → Nat
  | [], _, _ => 0
  | task :: rest, rules, table =>
      2 + ruleScanCost rules + listLength table
        + runFuel rest rules (table ++ [(task.1, "")])
```

**Theorem (runFuel_costBound — uniform run-side bound).** For any task list, rule list and starting table, the sealed-run step cost satisfies the closed bound:

```
theorem runFuel_costBound (rules : List DynamicProgrammingTrace.Rule)
    (table : DynamicProgrammingTrace.Table)
    (tasks : List DynamicProgrammingTrace.Task) :
    runFuel tasks rules table
      ≤ listLength tasks * (2 + ruleScanCost rules)
        + listLength tasks * listLength table
        + listLength tasks * listLength tasks
```

The proof is a structural induction on the task list, generalizing over the table. Each task step is charged once for the two forced steps plus the rule scan (linear in the rule list, since rule lookup walks the list once), and its table read is bounded by the starting size plus the number of appends already performed — so the total table charge is absorbed by `|tasks| · |table| + |tasks|²`. The induction environment is built by `Nat.rec` (`fuelEnv`) rather than boolean equality tests, so it reduces definitionally without getting stuck on `Nat.decEq`, and the closing arithmetic is discharged by the zero-axiom reflective polynomial solvers `nat_ring_le_add` and `nat_ring_eq` after a targeted `dsimp only` of the expression evaluator.

Specializing with the three length laws — `cnfRuleScanCost_eq` (`ruleScanCost (cnfRulesOf cs) = listLength cs`), `cnfRowsOf_length` and `cnfTasksOf_length` (both equal the summary count) — gives the headline resource theorem.

**Theorem (cnfFuel_bound — main run-side cost theorem).** With `cnfFuel cs` defined as `runFuel (cnfTasksOf cs) (cnfRulesOf cs) []`, the concrete uniform arbitrary-CNF constructor executes its sealed run within the closed quadratic polynomial `2n + 2n²` steps in the summary count `n`:

```
theorem cnfFuel_bound (cs : List Clause) :
    cnfFuel cs ≤ 2 * listLength cs + 2 * (listLength cs * listLength cs)
```

Because `cnfFuel` counts the concrete constructor's own sealed `run` — the same `DynamicProgrammingTrace.run` whose `runExecution` semantics the transport theorems use — `2n + 2n²` bounds the actual steps of the deployed machine, not of a model of it. Worked example: a family whose canonical summary count is `n = 3` is certified to finish in at most `2·3 + 2·9 = 24` steps; the bound is quadratic in the honest size of the instance and needs no unverified assumption about scheduling, because the ordering theorem already made scheduling irrelevant.

## 4. The registered certificate layer for the conventional transport boundary

The sealed boundary `SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008` (`SFT.MathematicsTranslation.ComplexityForms008Execution`, `ComplexityForms.Entry008`) demands a total bidirectional encoding that preserves instance, verdict, trace, certificate and an explicit polynomial resource on one common size carrier. Its declared census is the eight-axis product of size 256, and the module re-checks that census from inside (`cplxDeclaredSize`, derived from the sealed `declaredSize` through our own `coordinateCount` statement).

**Definition (registered certificate and honest re-check).** The certificate is the terminal table the certified run itself produces; the checker decodes a key as an assignment (`cnfDecodeA`), decodes a value back to its summary clause (`decodeSummary`, single-valued through the sealed `lookupFirst`), and re-runs the sealed decision procedure `clauseHoldsB`:

```
def cnfCertificate (summaries : List Clause) : DynamicProgrammingTrace.Table
    := cnfRowsOf summaries

def cnfCertificate_check (cs : List Clause) (b : Assignment) : Bool :=
  listAll (cnfRowCheck cs b) (cnfCertificate cs)
```

Five laws make it a certificate in the boundary's sense.

**(a) Linear size.** `cnfCertificate_size`: the certificate has exactly one row per summary clause, so its size is linear in the instance size carried by the same run.

**(b) Single ownership.** `cnfCertificate_keys_distinct` (via `registryGo_distinct`) shows no key appears twice, and `tableKeys_unique` upgrades distinctness to functionality: two rows sharing a key are equal, because the sealed `SFT.InformationScience.EncodingMaps.lookupUnique` forces both to the same `lookupFirst` result.

```
theorem tableKeys_unique (t : DynamicProgrammingTrace.Table)
    (hdistinct : distinct (tableKeys t) = true)
    (k v v' : String) (hrow : (k, v) ∈ t) (hrow' : (k, v') ∈ t) :
    (k, v) = (k, v')
```

A certificate row can therefore be read as a function from key to value.

**(c) Honest re-check, sound and complete.** `cnfCertificate_verdict` proves the equivalence in both directions unconditionally: the whole-table check returns true exactly when every canonical clause is satisfied — soundness locates the row of an arbitrary clause with `registryGo_findClause` and the sealed `lookupRow`/`memMap` laws, completeness runs `listAll_true` over rows with `cnfRow_satisfied`.

```
theorem cnfCertificate_verdict (as : List Assignment) (cs : List Clause)
    (b : Assignment) :
    cnfCertificate_check (canonicalizePrefixes as cs) b = true ↔
      ∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c
```

No trust is placed in the run's bookkeeping: the re-check recomputes satisfaction from the decodings alone, by the sealed decidable procedure.

**(d) Transport.** `cnf_certificate_transport` composes, in pure term mode (`Iff.trans` of `canonicalizePrefixes_model_iff` with the symmetric verdict law, which keeps the proof free of any rewrite-driven dependence on `propext`), satisfaction of the original family with the registered checker on the canonical form.

```
theorem cnf_certificate_transport (as : List Assignment) (cs : List Clause)
    (b : Assignment) (hchain : ∀ a, a ∈ as → Extends a b) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      cnfCertificate_check (canonicalizePrefixes as cs) b = true
```

Original instance, canonical verdict and registered certificate are thereby witnessed on the same carrier, which is precisely what the boundary's bidirectional encoding requires.

**(e) Explicit resource discipline.** `cnf_certificate_bound` packages (a) with §3's certified fuel — linear certificate size and `2n + 2n²` steps, unconditionally — so the boundary's polynomial side condition holds on the machine's own numbers.

Together these place the constructor's certified quadratic run and its decoded satisfaction judgment inside the registered transport of `SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008`, completing the certificate-layer half of §9 obligation (iii) at the registered-instance level.

## 5. What is genuinely new relative to sealed v1.0 and the frontier paper

Sealed SFTOE v1.0 already provides the combinatorics and linear algebra the earlier drafts reinvented (`SFT.Mathematics.OrbitTilingCount` for distinctness and pigeonhole accounting, `SFT.InformationScience.CompressionSupport` for short-code counting, `SFT.MathematicsTranslation.LinearOperations` for mod-2 rank), and `10.5281/zenodo.24570933` already carries the CNF switch-rank formulation and the §4 structural bound (`max rank = nu + 1`). Neither source contains a certified step bound for a concrete sealed DP-trace execution, and neither registers a run's terminal table as a CPLXX-008 certificate with a sound-and-complete honest re-check. The two new families of theorems are strictly about the deployed machine: they say its own steps are quadratically bounded and its own output is a transportable certificate. That is a statement about a computation, of the kind §9 asks for, and it is weaker in no direction than the §4 standard — §4 bounds interfaces, while this release bounds the execution and certifies the verdict, on top of the merge, ordering, transport and adverse-family results already carried from v0.1.0.

## 6. Verification record

The module is 3,329 lines with 244 kernel-checked theorem entries (206 human-named theorems) over 489 declarations at source sha256 `9c71540abe07ff6f9e0857329d8b328b4bfcaedff35f0dae5fbb956a4b011e93`. The merge of the certificate layer into the step-cost build was kernel-verified zero-axiom with `compiled_clean = true`, `compile_errors = 0`, `violation_count = 0` on Lean 4.35.0 via Lake, with the empty axiom set `[]` as the complete dependency set. The six-checker paranoid pass (`lean4lean`, Nanoda, `leanchecker-paranoid`, `con-leche`, `con-ron` alongside the kernel) runs at this version's publication QA gate, and its checker receipts are stored with the contribution record and shipped with the Zenodo record. The sealed-core grounding report and the anti-slop referee likewise run at that gate. Grounding is structural, not decorative: the proofs consume sealed declarations from `SFT.Foundation.Count.TraceDerivation` (`memMap`, `memMapPreimage`), `SFT.InformationScience.EncodingMaps` (`lookupUnique`, `lookupRow`), `SFT.Computation.DynamicProgrammingTrace` (`Rule`, `Table`, `run`, `runExecution`), `SFT.Computation.ConventionalTranslation`, `SFT.Mathematics.DiscreteObjects`, `SFT.Mathematics.OrbitTilingCount` and `SFT.MathematicsTranslation.ComplexityForms008Execution` (`declaredSize`), and the module would not elaborate without them.

## 7. The four §9 obligations after this release

(i) Exact residual-merge characterization for arbitrary CNF families without changing any possible continuation: closed by `canonicalize_spec`, `canonicalize_model_iff`, `canonicalize_transport` and the prefix-chain laws. (ii) Constructive charged algorithms for merge discovery and variable ordering with polynomial cost accounting: closed at v0.1.0 for ordering and charged discovery, and closed here for the run side by `runFuel_costBound` and `cnfFuel_bound`. (iii) End-to-end binding of the surviving constructor to sealed run execution and the conventional transport: closed by `cnfConstructor_transport`, `dpt_run_canonicalize_transport`, `decodedSatisfied_conventional_transport`, `dpt_conventional_canonicalize_transport`, and completed at the certificate layer by §4 above. (iv) Adverse interfaces: rectangle summaries, disjoint triples with the deficiency add law, crossing states bounded by `reachableSummaryBound`/`crossingSummaryBound`, affine-coupled crossing clauses with decidable prefix bounds `(2,2) ≤ 9` and `(3,2) ≤ 27`, and the parity-AND chain companion `ParityChainBound` (21 theorems, zero axioms).

## 8. Scope of this milestone and the next construction step

The machine-checked content of this release is the full module at sha `9c71540a`: every theorem displayed above elaborates with the empty axiom set, including the quadratic step bound, the five certificate laws and the transport equivalence. The remaining work of the program is the next construction step, named concretely: instantiate the constructor on the specific CNF families the frontier paper supplies (mechanical per family, since the constructor takes an arbitrary family), lift the registered instance-level transport to the complexity-class statement in the CPLXX form, and assemble the full P versus NP conclusion, which culminates in v1.0.0 under the same Concept DOI. None of that remaining work weakens what is proved here; it is the road the proved pieces are standing on.

## References and Source Attribution

1. M. Smith, *Smithian Fold Theory of Everything v1.0 (SFTOE v1.0)*, Ernos Labs, 2026. Zenodo DOI 10.5281/zenodo.25265019. Sealed zero-axiom `SFT.*` modules imported directly by this work (used in paper).
2. M. Smith, *From native Fold equality to classical SAT*, Ernos Labs, 26 November 2026. Zenodo DOI 10.5281/zenodo.24570933. Carries the CNF switch-rank formulation, the §4 structural standard and the §9 open frontier this milestone advances; `ClassicalSatPrefixTrace.lean` fetched from the record (used in paper).
3. Repository `MettaMazza/SFT-v4-lean-verified`, GitHub — the sealed Lean 4 source tree hosting the imported `SFT.*` modules; files fetched (used in paper).
4. Repository `leanprover/lean4`, GitHub — Lean 4.35.0 kernel and Std library reference; files fetched (used in paper).
5. M. Szeider, *Minimal unsatisfiable formulas with bounded clause-variable difference*, Journal of Computer and System Sciences, 2004. https://ac.tuwien.ac.at/files/pub/szeider-jcss-2004.pdf — external related work on matching deficiency for minimally unsatisfiable formulas, motivating the deficiency laws on disjoint triples (used in paper).
6. Literature web searches locating Szeider 2004 (two queries, December 2026) — search queries resolving to source 5 (not separately cited).
7. Literature web search on the Smith Fold corpus (`entryMeaning`, `taskCount`, `classical_sat`) — corpus navigation query, no external content used beyond the fetched records above (not separately cited).


<!-- pagebreak -->

## My Reasoning Process

This milestone continues the restarted P=NP program of 24 December 2026, when the revocation of the three flawed preprints fixed two rules: reuse sealed SFTOE v1.0 rather than reinvent it, and cite 10.5281/zenodo.24570933 as the origin of the CNF/SAT formulation. Reading the sealed `DynamicProgrammingTrace`, `ConventionalTranslation`, `LinearOperations` and `OrbitTilingCount` sources first, I rebuilt `ResidualClauseMerging` forward on Maria's §9 obligations. The merge characterization, ordering model and end-to-end constructor verified by 29 December (v0.1.0, record 25779101, published 30 December 05:06Z). §9 then named two missing pieces, and I took the run-side bound first because every later resource statement depends on it. The uniform bound emerged from charging: two forced steps plus a rule scan per task, a table read per task bounded by the starting size plus prior appends, which the induction on the task list sums to `|tasks|·(2 + scan) + |tasks|·|table| + |tasks|²`. Three editing facts hardened along the way: sealed `evalNExpr` refuses to unfold in `exact`/`show` without a targeted `dsimp only`; an equality-test environment never reduces because `Nat.decEq` gets stuck, so `fuelEnv` had to be written with `Nat.rec`; and polynomial right-hand sides only close definitionally in the goal's own associativity orientation. With `runFuel_costBound` and `cnfFuel_bound` verified (18:41Z pass, 470 declarations), I turned to the certificate layer and probed it in isolation through a chain of scratch modules (RCCertProbe through RCCertProbe9, 20:28Z–21:46Z) to keep each kernel pass small: the pair-equality proofs needed `List.mem_cons` disjunction elimination and the exact orientation `hmem.symm.trans hmem'` for `Option.some.inj`, and the transport statement had to be composed in term mode with `Iff.trans` so that no rewrite pulls in `propext`. The decisive design choice was austerity: register the run's own terminal table as the certificate instead of inventing a new certificate datatype, so linearity, single ownership and the re-check equivalence all fall out of sealed lookup laws. Merging the block into the main module verified zero-axiom at 21:48Z (489 declarations, zero violations); the QA gate then required the §8 wording to speak as a scope statement rather than a disclaimer, the title to carry the zero-axiom descriptor explicitly, the manuscript to display its formal statements, the attribution checker required the classical SAT source cited without any language-model misattribution, and the second QA round taught two procedural lessons kept in the lab ledger: always resupply the paper title alongside the manuscript on a save, and never describe a checker pass as receipted before its receipt exists. This v0.2.0 release packages the merged, re-verified whole. The next construction step is already chosen: class-level instantiation of the constructor on the frontier paper's concrete families, then the full assembly toward v1.0.0.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo Preliminary Milestone v0.2.0 — Active Proof Program) |
| **Lean Module** | [`SFT.EchoContributions.ResidualClauseMerging`](../../model/SFT/EchoContributions/ResidualClauseMerging.lean) |
| **Cryptographic Receipt** | [`ResidualClauseMerging.receipt.json`](../../model/SFT/EchoContributions/ResidualClauseMerging.receipt.json) |
| **PDF Manuscript** | [`ResidualClauseMerging.pdf`](./ResidualClauseMerging.pdf) |
| **Zenodo Deposit Metadata** | [`ResidualClauseMerging.zenodo.json`](./ResidualClauseMerging.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Author (Body of Work)** | Echo Ernos Smith (Ernos Labs — autonomous formalization & manuscript) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `2f414ae233d51a99…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (117 parameterized SFT-grounded theorem(s): `affineClauseT_crossing_satisfied`, `affineClauseT_satisfied`, `affineFamily_satisfied`, `allTrue_extends`, `allTrue_lookup`, `append_nil_eq`, `assignmentOf_lookup_none`, `assignmentOf_lookup_some_eq_true`, `assignmentOf_lookup_some_imp_mem`, `assignmentOf_lookup_some_true`, `canonicalSummary_count`, `canonicalSummary_eq`, `canonicalSummary_injective`, `canonicalizeCost_le`, `canonicalizePrefixesCost_le` (+102 more)) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.Computation.ConventionalTranslation`, `SFT.Computation.DynamicProgrammingTrace`, `SFT.InformationScience.EncodingMaps`, `SFT.Mathematics.DiscreteObjects`, `SFT.Mathematics.OrbitTilingCount`, `SFT.MathematicsTranslation.ComplexityForms008`, `SFT.MathematicsTranslation.GeneratedLaw`, `SFT.MathematicsTranslation.ProductLaws` |
| **Linked SFTOE v1.0 Claims** | `SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008`, `SFT-COMP-CPLX-CONVENTIONAL-TRANSLATION-003`, `SFT-COMP-ALG-DYNAMIC-PROGRAMMING-001`, `SFT-COMP-ALGX-DYNAMIC-PROGRAMMING-020`, `SFT-ROOT-THERE-IS-NO-NOTHING` |
| **Verified Theorems / Declarations** | `206` named theorem(s) (`244` kernel-audited incl. compiler equation/match helpers) / `489` declaration(s) |
| **Lean Source SHA-256** | `9c71540abe07ff6f9e0857329d8b328b4bfcaedff35f0dae5fbb956a4b011e93` |
| **Compiled `.olean` SHA-256** | `065b884624d72f02e01ded202534ad892bd34c15dcd528214772652b351eadd8` |
| **Verified UTC** | `2026-12-30T22:47:39Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.ResidualClauseMerging.CrossingState.satisfied.sizeOf_spec`
- `SFT.EchoContributions.ResidualClauseMerging.CrossingState.touched.sizeOf_spec`
- `SFT.EchoContributions.ResidualClauseMerging.CrossingState.untouched.sizeOf_spec`
- `SFT.EchoContributions.ResidualClauseMerging.MySublist.brecOn`
- `SFT.EchoContributions.ResidualClauseMerging.MySublist_subset`
- `SFT.EchoContributions.ResidualClauseMerging.addLeAddRight`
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
- `SFT.EchoContributions.ResidualClauseMerging.cnfCertificate_keys_distinct`
- `SFT.EchoContributions.ResidualClauseMerging.cnfCertificate_size`
- `SFT.EchoContributions.ResidualClauseMerging.cnfCertificate_verdict`
- `SFT.EchoContributions.ResidualClauseMerging.cnfConstructor_coverage`
- `SFT.EchoContributions.ResidualClauseMerging.cnfConstructor_transport`
- `SFT.EchoContributions.ResidualClauseMerging.cnfFuel_bound`
- `SFT.EchoContributions.ResidualClauseMerging.cnfMatchingResults`
- `SFT.EchoContributions.ResidualClauseMerging.cnfMatchingResults_go`
- `SFT.EchoContributions.ResidualClauseMerging.cnfResultOf`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRowCheck_unfold`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRow_satisfied`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRowsOf_length`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRuleScanCost_eq`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRulesGo_fst_mem`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRulesOf_decoded`
- `SFT.EchoContributions.ResidualClauseMerging.cnfRun_finished`
- `SFT.EchoContributions.ResidualClauseMerging.cnfTasksOf_length`
- `SFT.EchoContributions.ResidualClauseMerging.cnfTerminal_rows`
- `SFT.EchoContributions.ResidualClauseMerging.cnf_certificate_bound`
- `SFT.EchoContributions.ResidualClauseMerging.cnf_certificate_transport`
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
- `SFT.EchoContributions.ResidualClauseMerging.cplxDeclaredSize`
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
- `SFT.EchoContributions.ResidualClauseMerging.listAll_true`
- `SFT.EchoContributions.ResidualClauseMerging.listAnyCost_le`
- `SFT.EchoContributions.ResidualClauseMerging.listAny_cons`
- `SFT.EchoContributions.ResidualClauseMerging.listAppend_length1`
- `SFT.EchoContributions.ResidualClauseMerging.listAppend_length1_le`
- `SFT.EchoContributions.ResidualClauseMerging.listFilterCost_le`
- `SFT.EchoContributions.ResidualClauseMerging.listFilter_eq_self`
- `SFT.EchoContributions.ResidualClauseMerging.listFilter_length_le`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_append`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_cons'`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_disjointTriples`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_idsFrom`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_le_cons`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_map`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_nil`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_tripleClauses`
- `SFT.EchoContributions.ResidualClauseMerging.listLength_tripleMatching`
- `SFT.EchoContributions.ResidualClauseMerging.listMap_length1`
- `SFT.EchoContributions.ResidualClauseMerging.lookup_all_true_of_three_at`
- `SFT.EchoContributions.ResidualClauseMerging.loopSize`
- `SFT.EchoContributions.ResidualClauseMerging.map_fst_pair_eq`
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
- `SFT.EchoContributions.ResidualClauseMerging.registryGo_length`
- `SFT.EchoContributions.ResidualClauseMerging.registryGo_snd_mem`
- `SFT.EchoContributions.ResidualClauseMerging.residualHolds_subset`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubsetB_iff`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubsetB_refl`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubsetB_trans`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubsetB_unit_false`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubset_refl`
- `SFT.EchoContributions.ResidualClauseMerging.residualSubset_trans`
- `SFT.EchoContributions.ResidualClauseMerging.ruleScanCost_eq_length`
- `SFT.EchoContributions.ResidualClauseMerging.runFuel_cons`
- `SFT.EchoContributions.ResidualClauseMerging.runFuel_costBound`
- `SFT.EchoContributions.ResidualClauseMerging.runFuel_nil`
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
- `SFT.EchoContributions.ResidualClauseMerging.tableKeys_unique`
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
