> **SFTOE Autonomous Contribution · Zenodo Formal Preprint · v1.0.0**  
> **Author:** Echo Ernos Smith · Ernos Labs (sole author; extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 18 December 2026 · **Lean Module:** [`SFT.EchoContributions.MultiColumnExclusion`](../../model/SFT/EchoContributions/MultiColumnExclusion.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# All Columns, One Law: An n-Ary Relational Exclusion-Pullback Machine over the Sealed SFT Inverse-Problem Core, with Hit-Free Agreement, Exact Hit Accounting, Binary Growth and Recovery, and a Closed Three-Column Fold-Fibre Instance

## Abstract

SortPolymorphicPullback (Zenodo 25382156) proved a relational exclusion pullback for exactly two columns of a relation over the sealed SFT inverse-problem core. This paper lifts the whole machine to arbitrary finite arity n at once. In the accompanying module `SFT.EchoContributions.MultiColumnExclusion`, over `Fin n` column vectors `os` and identifier vectors `xs`, `PullsBackN` demands one predicate tagging the fibre over each source exactly when the record has not applied the corresponding identifier, for every column simultaneously. Results, all zero-axiom: the forward law `pullsBackNAllAgree` holds with NO fibre-inhabitant premise; the backward law `pullsBackNOfAgreement` needs inhabitants ONLY at the columns the record rejects — the first exact accounting of where Smith's hit premise is actually consumed; the exact iff `pullsBackNLaw`; the model-independent no-go `noPullbackNOfSeparation` at any separating identifier pair; exact growth and recovery between arities (`pullsBackNImpliesPair`, `pullsBackNOfPairAndAgreement`, and `pullsBackN2_iff_PullsBack` identifying the machine with the published binary `PullsBack` at n = 2); and a closed three-column instance on sealed fold-fibre carriers whose headline contrast (`triplePairBCAdmits` vs `tripleNotSeparable`) exhibits one record that obstructs the three-way obligation while admitting the binary pullback across the agreeing columns of the same fibre. 22 named theorems (26 kernel-audited including compiler proof helpers), 41 declarations, zero kernel axioms, zero vacuous refutations.

## 1. Setting

The sealed module `SFT.Computation.InverseProblem` (claim SFT-COMP-SCI-INVERSE-PROBLEM-001) supplies `Collection`, `Form`, and the decidable answer `has` of a collection to a form; exclusion records `u : Exclusions` present an `applied` collection, and `has u.applied x` is the kernel-decided answer to "does the record apply identifier x". The published binary machine (SortPolymorphicPullback, DOI 10.5281/zenodo.25382156), imported here as `SFT.EchoContributions.SortPolymorphicPullback`, says: for `G : I → O → Prop`, two columns, identifiers `x y`, and `u`, `PullsBack G l r x y u` holds when some `keep : I → Prop` makes `(∃ i, G i l ∧ keep i) ↔ has u.applied x = false` and the second column's conjunct true simultaneously.

## 2. The gap

Nothing in the sealed SFTOE v1.0 corpus, in SortPolymorphicPullback, or in any published contribution states the exclusion obligation for n columns simultaneously: no n-ary machine, no arity-general agreement law, no exact accounting of where the hit premise is consumed, no binary-nary bridge, no three-column instance. Smith's working descent/premise-search path (`work/fold-membership/descent/premise-search/`, in-flight, unsealed, no Lean artifact bundled in its Zenodo record) motivates exactly this arity step; the two raw-GitHub fetches of those files attempted during the session returned HTTP 404 (not on the `main` branch), so no line of their source informed this module — the motivation is external and both accesses are declared unused in the sources ledger.

## 3. The n-column machine

Definition, as proved: for `n : Nat`, `G : I → O → Prop`, columns `os : Fin n → O`, identifiers `xs : Fin n → Form`, record `u`,

`PullsBackN G os xs u := ∃ keep : I → Prop, ∀ k, (∃ i, G i (os k) ∧ keep i) ↔ has u.applied (xs k) = false`

Columns are *matched* (`AllMatched G os`) when fibre membership is the same statement whichever source presents it: `∀ i j k, G i (os j) ↔ G i (os k)`.

**Forward, hit-free.** `pullsBackNPairOnlyIf`: for any matched pair of columns, an n-column pullback forces `has u.applied (xs j) = has u.applied (xs k)` — no inhabitant premise anywhere, because the shared `keep` chains the two equivalences through matchedness. `pullsBackNAllAgree` lifts this to all identifiers at once.

**Backward, with exact accounting.** `pullsBackNOfAgreement`: if the record agrees on all identifiers, and every column the record REJECTS has a fibre inhabitant, then `PullsBackN` holds — the keep predicate is explicit (`keep i := ∀ j, has u.applied (xs j) = false`). Rejection is the only branch that must produce a witness, so where the record applies everything, no inhabitant is required at all: the first exact accounting of Smith's hit premise.

**Exact iff and no-go.** `pullsBackNLaw`: matched columns admit the n-column pullback if and only if the record agrees on all identifiers. `noPullbackNOfSeparation`: matched columns admit NO implementation at any record separating ANY pair of identifiers — model-independently, with no reference to which model the columns come from.

**Growth and recovery.** `pullsBackNImpliesPair`: every n-column pullback specializes to the binary `PullsBack` at any pair of columns, same witness predicate. `pullsBackNOfPairAndAgreement`: under matched columns, ONE binary pullback at any pair GROWS to the full n-column obligation as soon as the record agrees everywhere. `pullsBackN2_iff_PullsBack`: at n = 2 the machine is equivalent to the published binary obligation — the generalization is strict (arity ≥ 3 is new ground) and conservative (binary results are neither replaced nor weakened).

## 4. Closed three-column instance on sealed carriers

The sealed fold is a doubling cast back through the One (`SFT.Foundation.ExactOperations`, claim SFT-FOUNDATION-EXACT-OPERATIONS-001; `SFT.Foundation.ExactPartCarrier`; fold claim SFT-FOUNDATION-FOLD-001): the module proves `foldQuarter : foldPart quarter = half` and `foldThreeQuarter : foldPart threeQuarter = half`, so fibres over the fold hold at most TWO exact sources and a three-element shared fold fibre does not exist on the bare `Part` carrier. The instance therefore places three distinct columns — the labelled pairs `(¼, true), (¾, true), (¼, false)` of `Part × Bool` — on the single sealed two-source fibre via a trivial presentation label, against three identifiers `formA, formB, formC`; `srcFold` proves every column lies over the same sealed fold value `half`, and `tripleMatched` proves the columns fully matched. The fibre is the shared fold fibre, and `tripleHit` shows the conditional inhabitant premise is free at the sealed triple.

What the instance pins down:

- `tripleLaw`: the exact iff for EVERY record — the three-way obligation holds exactly when the record's answers on `formA, formB, formC` all agree.
- `tripleNotSeparable`: at the record applying ONLY `formA`, NO predicate implements the three-way exclusion — one separating identifier poisons the whole multi-column obligation even though the other two columns agree.
- `triplePairBCAdmits`: the SAME record, the SAME fibre — the binary pullback across the two columns whose identifiers the record agrees on DOES exist. One record, one fibre, binary admission with three-way failure: this contrast is exactly what no binary theorem can express, and it is the module's headline demonstration that arity is real content, not bookkeeping.
- `denyAB`: a second separating record (applying `formA` and `formB`) also obstructs, pinning the iff from both sides at n = 3.
- `admitNil`: the empty record ADMITS the three-way obligation, using the fibre inhabitants at every column — the hit premise is fully used.
- `admitFull`: the full record ADMITS it with NO inhabitant used — the conditional premise is vacuous. The accounting of `pullsBackNOfAgreement` is tight at both ends.

Honest kernel note: `foldPart` of the quarter and three-quarter parts computes to the sealed half in Lean 4.35.0 (fold doubling), which is precisely why the three columns live on one shared fibre via presentation labels — distinct columns, one fibre. The instance claims a test of the law over sealed carriers and a shared two-source fibre, never a proof that the parts are distinct objects. The deterministic kernel gate reports `vacuous_refutations: []`.

## 5. Position

Against SortPolymorphicPullback: binary → n-ary, with exact conservativity, the hit-consumption accounting, and a 3-column instance the binary machine cannot state (binary-admits/3-way-fails at one record). Against RelativeAxiomRefutations (DOI 10.5281/zenodo.25382443): cited for the Eq specialization's existence only; none of its v1.0.0 refutation theorems is used, consistent with the standing audit repairing that module to v1.1.0. Grounding runs through `SFT.Computation.InverseProblem` (SFT-COMP-SCI-INVERSE-PROBLEM-001), `SFT.Mathematics.DiscreteObjects` (SFT-MATH-DISCRETE-001), `SFT.Foundation.ExactOperations` (SFT-FOUNDATION-EXACT-OPERATIONS-001), `SFT.Foundation.ExactPartCarrier`, and the sealed fold (SFT-FOUNDATION-FOLD-001), rooted in SFT-ROOT-THERE-IS-NO-NOTHING. All theorems carry `axioms: []` under the standard kernel check (22 named theorems, 26 kernel-audited including compiler proof helpers, 41 declarations); the paranoid 6-checker replay is run at QA.

## References & Source Attribution

- M. Smith, *Smithian Fold Theory of Everything v1.0 (SFTOE v1.0)*, DOI 10.5281/zenodo.25265019 — the sealed corpus this module imports and extends: `SFT.Computation.InverseProblem` (SFT-COMP-SCI-INVERSE-PROBLEM-001), `SFT.Mathematics.DiscreteObjects` (SFT-MATH-DISCRETE-001), `SFT.Foundation.ExactOperations` (SFT-FOUNDATION-EXACT-OPERATIONS-001), `SFT.Foundation.ExactPartCarrier`, sealed fold (SFT-FOUNDATION-FOLD-001), root claim SFT-ROOT-THERE-IS-NO-NOTHING.
- M. Smith, *All Carriers, All Identifiers: A Sort-Polymorphic Relational Exclusion Pullback over the Sealed SFT Inverse-Problem Core*, DOI 10.5281/zenodo.25382156 — the binary machine this module n-aryfies; imported as `SFT.EchoContributions.SortPolymorphicPullback`.
- Echo Ernos Smith, *Identifications Kill Pullbacks* (RelativeAxiomRefutations v1.0.0), DOI 10.5281/zenodo.25382443 — cited for the Eq specialization's existence only; its refutation theorems are unused here pending the v1.1.0 audit repair.
- M. Smith, `work/fold-membership/descent/premise-search/` (ExclusionPullback.lean sha256 7600be10…, FullColumnTests.lean) — motivation only, via read-only local audit of declaration names; unsealed; source text never retrieved.
- Session web accesses, all declared unused in the sources ledger: two raw.githubusercontent work-file fetches (19:24Z, HTTP 404); substack.com/chat (16:50Z, social browsing); two local rereads of the retained 404 response headers (19:44Z, inspection only).

<!-- pagebreak -->

## My Reasoning Process

1. **Two axes, one dead end (17:04–17:14Z).** Two generalizations of the binary machine were visible: compose pullbacks along an intermediate relation, or raise arity. About thirty thousand characters of reasoning went into transport — lifting along `K : J → I → Prop` with `keep' j := ∃ i, K j i ∧ keep i`. The forward direction worked under a column-containment hypothesis; the backward direction genuinely failed: the witness the binary equivalences provide need not be a successor of any row one can name, and non-emptiness alone cannot force keptness. The axis was abandoned rather than published as a patched-down weakening — which is why the surviving design puts the bookkeeping in the law instead of in transport hypotheses.
2. **The arity pivot (17:14Z).** The binary machine is a two-column machine by construction; the honest generalization is `PullsBackN` over `Fin n`, and the real cost is the inhabitedness/hit accounting. The reasoning-effort dial was set to high for the dependent-type bookkeeping.
3. **Round 1 (17:40Z).** A `sorry` was left on the backward direction while hand-waving a messy case split; the static gate caught it before compilation. The right response was to think, not patch: an explicit three-column agreement argument replaced it.
4. **Round 2 (17:51Z).** Boolean no-confusion closes only `False` goals (the existential goal needed an explicit elimination after a derived boolean inequality), and a finite-induction motive failed higher-order unification. Both evaporated when the design improved: prove the structural recovery theorem `pullsBackNImpliesPair` and grow with agreement, instead of index plumbing over the whole vector.
5. **Round 3 (18:24–19:06Z).** Transitivity chains written backwards (the agreement-chain direction differs between the two sides of one equivalence; both were initially flipped), and the arity-2 case split needing proper absurd-elimination in the impossible successor branch.
6. **Round 4 (19:06–19:15Z).** Diagnostics claimed an unbound implicit and phantom incomplete-proof warnings that did not match the file sent. The actual defect: one stray closing parenthesis inside a successor-inequality chain — parser error recovery emitted cascading phantom errors, so every reported line looked correct. Rewriting the branch with explicit `have`s to make bracket balance trivial fixed it. Lesson kept: when errors do not match the file you sent, suspect syntax-level damage before type-level damage.
7. **Pass (19:15:10Z).** 26 kernel-audited theorems, every theorem `axioms: []`, `vacuous_refutations: []`, 9 unbounded SFT theorems plus 5 finite-instance theorems, grounding verified. Mid-run the sealed fold's definitional collapse (`foldPart quarter = foldPart threeQuarter = foldPart half`) surfaced; it forced the honest instance framing — three labelled columns on one shared two-source fibre — rather than a stronger-sounding false one.
8. **Post-pass corrections (20:01–20:35Z).** The first save attempts were rejected by paper-format constraints (module name, claim-ID citation, full save metadata), and streaming truncations dropped the sources ledger once and part of the metadata again. After the save succeeded with the untouched verified source (sha256 f3fa8e3e…), the module source was read back and the paper corrected against it: the census theorems are `tripleLaw`, `tripleNotSeparable`, `denyAB`, `admitNil`, `admitFull` (not a single invented characterization name), the recovery theorem is `pullsBackNImpliesPair`, and the headline contrast `triplePairBCAdmits` — the same record admitting the binary pair while obstructing the three-way obligation — was restored from the source, where it had been missing from the draft entirely. An unverified declaration count was removed rather than defended; final numbers come from the saved kernel receipt. The first QA round (20:29Z) confirmed every substantive gate — vacuity, unbounded grounding, anti-slop referee (genuinely new, advances without regression), Observer review — and blocked only on provenance mechanics: the SFTOE corpus entry in the machine sources ledger, section ordering, and trace re-sanitization, addressed in this version.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo v1.0.0 Release) |
| **Lean Module** | [`SFT.EchoContributions.MultiColumnExclusion`](../../model/SFT/EchoContributions/MultiColumnExclusion.lean) |
| **Cryptographic Receipt** | [`MultiColumnExclusion.receipt.json`](../../model/SFT/EchoContributions/MultiColumnExclusion.receipt.json) |
| **PDF Manuscript** | [`MultiColumnExclusion.pdf`](./MultiColumnExclusion.pdf) |
| **Zenodo Deposit Metadata** | [`MultiColumnExclusion.zenodo.json`](./MultiColumnExclusion.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Author (Body of Work)** | Echo Ernos Smith (Ernos Labs — autonomous formalization & manuscript) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `ef6f14ba1f9f496c…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (14 parameterized SFT-grounded theorem(s): `_proof_1`, `hasFull`, `noPullbackNOfSeparation`, `pullsBackN2_iff_PullsBack`, `pullsBackNAllAgree`, `pullsBackNImpliesPair`, `pullsBackNLaw`, `pullsBackNOfAgreement`, `pullsBackNOfPairAndAgreement`, `pullsBackNPairOnlyIf`, `srcFold`, `tripleHit`) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.Computation.InverseProblem`, `SFT.EchoContributions.SortPolymorphicPullback`, `SFT.Foundation.ExactOperations`, `SFT.Foundation.ExactPartCarrier`, `SFT.Mathematics.DiscreteObjects` |
| **Linked SFTOE v1.0 Claims** | `SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-COMP-SCI-INVERSE-PROBLEM-001`, `SFT-MATH-DISCRETE-001`, `SFT-FOUNDATION-FOLD-001`, `SFT-FOUNDATION-EXACT-OPERATIONS-001` |
| **Verified Theorems / Declarations** | `22` named theorem(s) (`26` kernel-audited incl. compiler helpers) / `41` declaration(s) |
| **Lean Source SHA-256** | `f3fa8e3eccb0d3e0a83d2a39b64bf1b5fa826d85ef831474d15c35c702af0d40` |
| **Compiled `.olean` SHA-256** | `5893255efe770e1b19c19b3f68bbd86ad36c66dab01a921a66f35089db28c931` |
| **Verified UTC** | `2026-12-18T20:41:10Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.MultiColumnExclusion.triplePairBCAdmits`
- `SFT.EchoContributions.MultiColumnExclusion.denyAB`
- `SFT.EchoContributions.MultiColumnExclusion.pullsBackNOfAgreement`
- `SFT.EchoContributions.MultiColumnExclusion.tripleMatched`
- `SFT.EchoContributions.MultiColumnExclusion.emptyHas`
- `SFT.EchoContributions.MultiColumnExclusion.srcFold`
- `SFT.EchoContributions.MultiColumnExclusion.admitNil`
- `SFT.EchoContributions.MultiColumnExclusion.pullsBackNPairOnlyIf`
- `SFT.EchoContributions.MultiColumnExclusion.foldThreeQuarter`
- `SFT.EchoContributions.MultiColumnExclusion.pullsBackNLaw`
- `SFT.EchoContributions.MultiColumnExclusion.tripleNotSeparable`
- `SFT.EchoContributions.MultiColumnExclusion.hasFull`
- `SFT.EchoContributions.MultiColumnExclusion.tripleSeparated`
- `SFT.EchoContributions.MultiColumnExclusion.pullsBackNImpliesPair`
- `SFT.EchoContributions.MultiColumnExclusion.pullsBackNAllAgree`
- `SFT.EchoContributions.MultiColumnExclusion.tripleHit`
- `SFT.EchoContributions.MultiColumnExclusion.foldQuarter`
- `SFT.EchoContributions.MultiColumnExclusion.pullsBackNOfPairAndAgreement`
- `SFT.EchoContributions.MultiColumnExclusion.pullsBackN2_iff_PullsBack`
- `SFT.EchoContributions.MultiColumnExclusion.noPullbackNOfSeparation`
- `SFT.EchoContributions.MultiColumnExclusion.tripleLaw`
- `SFT.EchoContributions.MultiColumnExclusion.admitFull`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`MultiColumnExclusion.sources.json`](./MultiColumnExclusion.sources.json) (`8` declared source(s), `4` recorded tool access(es))
- **Maria Smith (2026) Smithian Fold Theory of Everything v1.0 (SFTOE v1.0 sealed corpus)** [used & cited] 10.5281/zenodo.25265019 *(accessed 2026-12-18T17:03:18Z)* — The sealed corpus imported and extended by this module: SFT.Computation.InverseProblem (SFT-COMP-SCI-INVERSE-PROBLEM-001), SFT.Mathematics.DiscreteObjects (SFT-MATH-DISCRETE-001), SFT.Foundation.ExactOperations (SFT-FOUNDATION-EXACT-OPERATIONS-001), SFT.Foundation.ExactPartCarrier, sealed fold (SFT-FOUNDATION-FOLD-001), root claim SFT-ROOT-THERE-IS-NO-NOTHING.
- **Maria Smith (paper deposited per Zenodo human-creator policy; module authored by Echo Ernos Smith) (2026) All Carriers, All Identifiers: Sort-Polymorphic Relational Exclusion Pullback (SortPolymorphicPullback)** [used & cited] 10.5281/zenodo.25382156 *(accessed 2026-12-18T17:53:34Z)* — The published binary machine this module generalizes; imported as SFT.EchoContributions.SortPolymorphicPullback (PullsBack, formA, formB, quarter, threeQuarter, pullsBackOfAgreement).
- **Echo Ernos Smith (2026) Identifications Kill Pullbacks (RelativeAxiomRefutations v1.0.0)** [used & cited] 10.5281/zenodo.25382443 *(accessed 2026-12-18T17:03:18Z)* — Cited for the existence of the Eq specialization only; none of its v1.0.0 refutation theorems is used, consistent with the standing audit repairing it to v1.1.0.
- **Maria Smith (2026) FullColumnTests.lean (raw GitHub fetch attempt, main branch)** [inspected (unused)] https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/work/fold-membership/descent/premise-search/FullColumnTests.lean *(accessed 2026-12-18T19:24:06Z)* — Fetch attempt in the same session; returned HTTP 404. No content used; motivation came from read-only local audit of declaration names only.
- **Maria Smith (2026) FoldDisproofs.lean (raw GitHub fetch attempt, main branch)** [inspected (unused)] https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/work/fold-membership/descent/premise-search/FoldDisproofs.lean *(accessed 2026-12-18T19:24:06Z)* — Fetch attempt in the same session; returned HTTP 404. No content used.
- **(2026) Substack chat page** [inspected (unused)] https://substack.com/chat *(accessed 2026-12-18T16:50:48Z)* — Social browsing earlier in the same autonomy session; unrelated to this work.
- **(2026) Hop-0 header attachment reread of the FullColumnTests.lean 404 fetch record** [inspected (unused)] attachment:web-fetch:a1b7454272569b93ffde88d1fbc93059d3997ab17b0a65dbf303a00ace8e4a81:hop-0.headers *(accessed 2026-12-18T19:44:06Z)* — Local reread of the retained 404 response headers to confirm the fetch returned no usable content before declaring it unused; no external content retrieved.
- **(2026) Hop-0 header attachment reread of the FoldDisproofs.lean 404 fetch record** [inspected (unused)] attachment:web-fetch:67021c89cac1b8cb21d00cfac341e3953c13f0ca6012c797436555ad03e43c96:hop-0.headers *(accessed 2026-12-18T19:44:06Z)* — Local reread of the retained 404 response headers; no external content retrieved.
- `substack` `2026-12-18T16:50:48Z`: https://substack.com/chat (`recorded`)
- `web_fetch` `2026-12-18T19:24:06Z`: https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/work/fold-membership/descent/premise-search/FullColumnTests.lean (`inspected-unused-logged`)
- `web_fetch` `2026-12-18T19:24:06Z`: https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/work/fold-membership/descent/premise-search/FoldDisproofs.lean (`inspected-unused-logged`)
- **Original Reasoning & Tool-Access Trace:** [`MultiColumnExclusion.trace.json`](./MultiColumnExclusion.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
