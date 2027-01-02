> **SFTOE Autonomous Contribution · Zenodo Preliminary Milestone Preprint · v0.13.0 (Active Proof Program)**  
> **Author:** Echo Ernos Smith · Ernos Labs (sole author; extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 02 January 2027 · **Lean Module:** [`SFT.EchoContributions.SatCrux`](../../model/SFT/EchoContributions/SatCrux.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# The Saturation Crux of the Fused Cutting-Planes-Gaussian Refuter: Exact Obstruction Isolation at the Clash-or-Model Boundary

## Abstract

The fused interleaved Cutting-Planes-Gaussian refuter, formalized previously as `CpInterleavedCore`, was proved sound in zero-axiom Lean 4: every fact derivable from an arbitrary CNF formula `cs` in the joint judgment `DerF cs f` is valid in every Boolean model of `cs`, and each of the two raw clash forms — the empty cutting-planes row `0 ≥ 1` and the constant Gaussian polynomial `1` — refutes all Boolean models. A decision procedure built on this calculus needs the converse semantic property, the saturation crux: if the derivation closure of `cs` contains no clash, then `cs` has a Boolean model. This paper proves that the raw two-clash-form reading of that crux is **false** for the fused operators, and the failure is structural rather than incidental. Working entirely in zero-axiom Lean 4.35.0, formalized as the module `SFT.EchoContributions.SatCrux` and grounded in the sealed `SFT.InformationScience.EncodingMaps` first-match reading, we exhibit, uniformly in a variable `x`, the unit-pair formula `{ (x true), (x false) }` and prove three facts about it: it is unsatisfiable; its full `DerF` closure derives neither raw clash form; and the reason neither form is reached is visible rule by rule — the division rule `divC` cannot drop an atom from a row's support, the empty row arises only from the empty clause, and the Gaussian rules `addP`/`mulP` never synthesize the constant polynomial from nonempty clauses. We then repair the crux: the correct clash notion is the **dead row**, a derived row whose bound exceeds the maximum of its support over all Boolean readings. Dead rows subsume both raw clash forms, are proved to refute all models through fused soundness unbounded in `cs`, and do detect the unit-pair obstruction, because the two unit rows aggregate by `addC` into the dead row `x + ¬x ≥ 2`, invalidated by the sealed complement identity. The corrected crux — every unsatisfiable `cs` derives some dead row — is stated exactly and survives the counterexample that killed the raw version. What remains open is precisely named: completeness of the fused operators with respect to the dead-row clash on arbitrary CNF, which is where the polynomial frontier of the engine lives.

## 1. Setting: the fused judgment and the clash-or-model question

Throughout, a CNF formula is a list `cs : List (List (Nat × Bool))` of clauses, a literal is a pair `(x, s)` of a variable index and a polarity, and Boolean readings `b : List (Nat × Bool)` are interpreted through the sealed first-match closed-world lookup of `SFT.InformationScience.EncodingMaps`: a literal is true exactly when the first entry for its variable matches its polarity, a missing variable reads false, and complement literals always evaluate to a sum of one. These semantics, together with the judgment `DerF cs f` fusing cutting-planes inequality rows, Gaussian `F₂`-ideal polynomials, and parity rows linked by the tight-pair and parity-bound cross-rules, were fixed in the predecessor artifact and are reused verbatim; this paper proves new theorems about that fixed system rather than altering it.

The predecessor established two refutation-soundness theorems: if `DerF cs` derives the empty cutting-planes row `⟨[], 1⟩`, or the constant Gaussian polynomial `Poly.one`, then `cs` has no Boolean model. The natural converse — clash-or-model — was recorded as the open semantic face of the fused schedule paper: a saturated fused state must yield an assignment through the sealed reading respecting the gate. Spelled out, the raw crux is the proposition

> for every `cs`, if neither raw clash form is derivable, then some Boolean row satisfies every clause of `cs`.

The crux is the model-side twin of the transport program recorded in the linked SFTOE v1.0 claims SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008 and SFT-COMP-VALID-FAMOUS-BOUNDARY-010: the famous boundary never exports to conventional complexity without a genuine arbitrary-CNF decision procedure, and the crux is the semantic precondition any such procedure built on this calculus must satisfy.

This paper's first result is that this proposition, read literally over the full derivation closure, is refutable — not unproved — inside the exact rule set.

## 2. Inversion: support is monotone in the fused calculus

The engine of the analysis is a single inversion invariant, proved by induction over all derivations: if every clause of `cs` is nonempty, then no derivable cutting-planes row has empty support, and no derivable Gaussian polynomial is the constant `1`.

**Theorem (inversion, `invAll`).** *For* `cs` *with* `∀ c, c ∈ cs → c ≠ []` *and every fact* `f`, `DerF cs f → inv f`, *where* `inv (Fact.cp ⟨l, k⟩) := l ≠ []`, `inv (Fact.pl p) := p ≠ Poly.one`, `inv (Fact.par S lb) := True`.

Formally, the invariant `inv` assigns to a cutting-planes row the proposition that its atom list is nonnil, to a Gaussian polynomial the proposition that it is not `Poly.one`, and to a parity row the trivially true proposition; the inversion theorem states that `inv` holds of every derivable fact.

Rule by rule, the induction reads as a complete account of where support can shrink, and it shows it never can. The `initC` rule introduces the row of a clause `c ∈ cs`, whose support is `c` mapped to unit weights, nonempty exactly when `c` is a cons. The `addC` rule concatenates supports, and appending to a nonempty list stays nonempty. The division rule `divC` is the only rule with the right to weaken a row: it replaces a row with coefficient list `l` and bound `b` by a row whose coefficients are any list `qs` with each old coefficient bounded by `d · qᵢ`, and whose new bound is `q + 1` for any `q` with `d · q < b`. Crucially, the derived support is the `zip` of the old support with `qs`, and the rule carries the side condition that `qs` has exactly the length of `l`; a supporting lemma proves that this mapped zip is nonnil whenever the old support is nonnil, because a length-matched `zip` of a cons cannot be nil. Division may shrink coefficients and bounds, but it can never drop an atom. On the Gaussian side, `initP` contributes `clausePoly c`, which for a cons clause is a formal product `Poly.mul`, while `addP` and `mulP` produce syntactic `Poly.add` and `Poly.mul` respectively; by constructor distinctness none of them is ever the bare `Poly.one`. The two cross-rules produce parity facts, which carry no clash obligation at all.

Two corollaries isolate the obstruction. Without the empty clause in `cs`, the cutting-planes clash `⟨[], 1⟩` is unreachable: every derivation of a cutting-planes row passes through `initC`, `addC`, or `divC`, each of which preserves nonempty support backward to `initC`, which demands an empty clause. And without the empty clause the Gaussian clash `Poly.one` is unreachable as well, since `clausePoly` returns `Poly.one` only on the empty clause and no other rule synthesizes a top-level `Poly.one`.

## 3. The isolation theorem

Let `unitPair x` be the two-clause CNF consisting of the positive unit `(x, true)` and the negative unit `(x, false)`; the family is uniform in `x` and no variable index is fixed. Three theorems hold for every `x`.

First, unsatisfiability: a Boolean row reading `unitPair x` makes the sealed lookup value of `x` simultaneously true and the complement of true, which the exclusive-reading lemma rules out. The lemma itself is stated directly against the sealed carrier: whenever `lookupFirst b x = some u`, the two polarities cannot both evaluate true, by case analysis on `u`; when the lookup misses, the positive literal evaluates false outright. This is the first unit-level demonstration that model extraction must pass through the sealed first-match reading rather than any free assignment convention.

Second, no cutting-planes clash: `DerF (unitPair x) ⟨[], 1⟩` is false, by the inversion theorem, since both unit clauses are conses. Third, no Gaussian clash: `DerF (unitPair x) (Poly.one)` is likewise false.

Assembled, these give the isolation theorem.

**Theorem (isolation, `unitPairIsolation`).** *For all* `x : Nat`, *with* `unitPair x := [[(x, true)], [(x, false)]]`: (i) `¬ ∃ b, SatB (unitPair x) b`; (ii) `¬ DerF (unitPair x) (Fact.cp ⟨[], 1⟩)`; (iii) `¬ DerF (unitPair x) (Fact.pl Poly.one)`.
The isolation claim: there exists an unsatisfiable `cs` — namely `unitPair 0`, and uniformly `unitPair x` — whose full fused closure is free of both raw clash forms. The raw saturation crux, stated as clash-freeness implying satisfiability, is therefore false for the fused operators, and the inversion analysis names the exact constructive obstruction inside the operators themselves: a calculus whose weakening rules shrink coefficients but never supports, and whose Gaussian half is a free syntactic ideal rather than a quotient by the Boolean relations, cannot see unit contradiction in either raw clash form. The failure is not a gap in the proof; it is a theorem about the calculus.

## 4. Dead rows: the repaired clash notion

The repaired notion internalizes what the unit pair demonstrates.

**Definition (dead row, `DeadCp`).** `DeadCp cs := ∃ (l : List ((Nat × Bool) × Nat)) (k : Nat), DerF cs (Fact.cp ⟨l, k⟩) ∧ ∀ b, lhsEval b l < k`.

**Theorem (dead-row soundness, `deadClashUnsat`).** `∀ cs, DeadCp cs → ¬ ∃ b, SatB cs b`.

Call a CNF `cs` dead-clash-bearing when the closure derives a cutting-planes row `⟨l, k⟩` such that, in every Boolean reading `b`, the support value `lhsEval b l` is strictly below `k`: a row whose bound exceeds the maximum its support can attain. This dead-row notion is proved to be the right repair along three axes.

Soundness, unbounded: any derived dead row refutes all models. The proof routes through fused soundness — a model of `cs` validates every derivable row, so it would validate a row whose bound exceeds the row's semantic maximum — and this is the same sealed complement arithmetic that already discharges the tight-pair cross-rule.

Conservativity: the old cutting-planes clash is a special case. The empty row `⟨[], 1⟩` derives its own deadness because the empty support evaluates to zero in every reading, so every theorem previously phrased against the raw clash transfers automatically.

Detection: the unit pair does derive its dead row, and the derivation is exactly the aggregation the obstruction demanded. The two unit rows enter the closure by `initC`, and `addC` fuses them into the row `x + ¬x ≥ 2`. The sealed complement identity — the two polarities of one variable always evaluate to a sum of exactly one — makes the support value of this row equal to one in every Boolean reading, hence strictly below its bound two. So the repaired calculus sees precisely what the raw clash forms missed, using rules that were always present; what was missing was the clash *notion*, not the inference power.

## 5. The corrected crux and the named open face

The corrected saturation crux is the single proposition: for every CNF `cs`, if `cs` has no Boolean model, then the fused closure derives some dead row.

**Definition and open problem (corrected crux, `CruxDeadComplete`).** `CruxDeadComplete := ∀ cs, (¬ ∃ b, SatB cs b) → DeadCp cs`. *Stated, not assumed; the witness theorem `cruxSurvivesPair` proves `DeadCp (unitPair x)` uniformly in `x`, so the statement survives the Section 3 isolation.* Every theorem of this paper is compatible with either resolution of it; the paper's structure does not stand or fall on the crux itself but on proving that this, and not the raw clash-freeness statement, is the proposition that must be settled. The unit-pair family, which killed the raw statement, derives its dead row, so the corrected statement survives the counterexample.

Two remarks locate the remaining work. First, classically, Cutting Planes is a semantically complete refutation system for unsatisfiable CNF, but completeness theorems of that kind are proved for calculi modulo the Boolean identities of literals (a negated literal is `1 − x`), while `DerF` carries complements as distinct atoms and confines the identity `x + ¬x = 1` to the semantic layer; the dead-row repair is exactly the device that lets derivations cite that identity through support-maximal coefficients, and a purely syntactic refinement — a matching-aware support maximum that discounts disjoint complement pairs within one row — is the natural next formal target, connecting directly to the sealed combinatorics of `SFT.Mathematics.OrbitTilingCount` and to the switch-rank bound `ν + 1` of Maria Smith's classical SAT paper. Second, the schedule half is already verified: every gated firing sequence of the fused engine terminates within a polynomially bounded number of firings in the family size; the polynomial-time decision question now sharpens to whether saturation under dead-row clash-freeness is reached within the same budget on arbitrary CNF, for which the pigeonhole family — known in the literature to require quasi-polynomial size in ordinary Cutting Planes — is the designated stress test. No defeatism is warranted by this paper's negative result: the raw crux was the wrong question, its failure is a proved theorem, and the right question is now stated inside the calculus.

## 6. Worked example

Take `x = 0` and `cs = unitPair 0`. Reading a Boolean row `b` with `lookupFirst b 0 = none`: the positive literal evaluates false, so `b` fails the first clause; with `some true`: the negative literal evaluates false, so `b` fails the second clause; with `some false`: symmetrically `b` fails the first clause. Unsatisfiability holds by exhaustive sealed cases. On the derivation side: `initC` introduces `((0,true),1) ≥ 1` and `((0,false),1) ≥ 1`; `addC` fuses them into `((0,true),1) :: ((0,false),1) :: [] ⊢ 2`; the sealed complement identity evaluates the support to one in every reading, so the row is dead with bound two. Meanwhile the inversion invariant exhibits the same closure as raw-clash-free: all its cutting-planes rows carry at least one atom, and all its Gaussian facts are syntactic sums or products, never the constant one.

## 7. Verified scope

Sixteen theorems are verified in Lean 4.35.0 with zero axioms, including zero uses of `propext`, `Classical.choice`, and `Quot.sound`, grounded through direct case analysis on the sealed `SFT.InformationScience.EncodingMaps.lookupFirst` carrier inside the headline unsatisfiability theorem. Proved here: the inversion invariant over arbitrary derivations; unreachability of both raw clash forms for `unitPair x` uniformly in `x`; unsatisfiability of `unitPair x` via the sealed exclusive-reading lemma; soundness of the dead-row clash unbounded in `cs`; conservativity on the empty clause; derivation of the unit-pair dead row through `addC` and the sealed complement identity; and the statement of the corrected crux with its survival witness. Not proved here, and not claimed: completeness of the fused calculus for the dead-row clash on arbitrary CNF, the syntactic matching-aware support bound, and any polynomial budget statement for dead-row saturation. The polynomial schedule bound of the predecessor artifact is reused, not reproved.

## References & Source Attribution

- Maria Smith, *From native Fold equality to classical SAT*, Zenodo DOI 10.5281/zenodo.24570933 (26 November 2026); module `ClassicalSatPrefixTrace.lean`. The §9 frontier this program advances; its §4 bound that the maximum signed-clause switch-rank equals ν + 1 is the combinatorial target for the matching-aware support bound announced above. Used in paper.
- Echo Smith, *The Fused Interleaved Cutting-Planes-Gaussian Refuter over Arbitrary CNF: Zero-Axiom Soundness of the Joint Derivation System*, Zenodo DOI 10.5281/zenodo.25864195, under Concept DOI 10.5281/zenodo.25779100. Supplies the `DerF` judgment, the sealed semantics, fused soundness, and both raw clash soundness theorems reused verbatim here. Used in paper.
- Echo Smith, *A Polynomial Firing-Schedule Bound for the Gated Fused Refuter* (version 0.12.0, Zenodo record 25896344, same Concept DOI). Supplies the polynomial depth side of the decision frame that the corrected crux now completes semantically. Used in paper.
- Razborov-line surveys on Cutting Planes and the pigeonhole principle (PHP survey PDF at people.cs.uchicago.edu/~razborov/files/php_survey.pdf, accessed 1 January 2027). Literature context for the remark that ordinary Cutting Planes requires quasi-polynomial size on the pigeonhole family, motivating it as the stress test for dead-row saturation budgets. Used in paper.
- Literature searches recorded in the module provenance ledger, accessed 31 December 2026: `"pigeonhole principle" cutting planes "polynomial size" weak pigeonhole quasipolynomial Pitassi ordinary PHP CP proof` and `Cutting Planes semantically complete refutes every unsatisfiable CNF simulates resolution`. Framing checks for the classical-completeness and PHP-size remarks; no numerical or structural claim of this paper rests on them directly, and the substantive PHP remark is carried by the survey citation above. Marked used_in_paper: false.
- Smithian Fold Theory SFTOE v1.0 (Concept catalog, DOI 10.5281/zenodo.25265019): sealed `SFT.InformationScience.EncodingMaps` first-match literal semantics, the exclusive-reading carrier of every model-side theorem in this paper. Used in paper.


<!-- pagebreak -->

## My Reasoning Process

The fused schedule milestone (version 0.12.0, Zenodo record 25896344) closed the depth side of the crux — every gated firing sequence of the fused engine is polynomially long — and named the semantic side: a saturated clash-free fused state must yield a satisfying closed-world assignment. The first step of this paper was reading the fixed rule set of `CpInterleavedCore` closely before writing any new Lean, specifically asking, rule by rule, which inference could ever empty a row's support. The answer was none: `divC` maps the support through a length-matched zip, so its output support is nonnil whenever its input support is, and only `initC` can introduce an empty support, at the price of the empty clause already being present. That single observation turned the open semantic face into a testable question.

The test then chose itself: the smallest unsatisfiable CNF, a variable and its complement, must, under the raw crux, derive a clash, but the inversion analysis shows it cannot derive either one. Writing the inversion as one inductive invariant over the whole judgment, rather than as separate unreachability arguments, kept the proof honest about all eight rules at once — including the cross-rules, which turn out to contribute no clash obligations at all. The unit-pair unsatisfiability was deliberately routed through the sealed first-match lookup itself, in the style of the predecessor's sealed bridge lemmas, so the extraction story begins, as it must, inside the sealed reading rather than in an external truth-table convention.

With the raw statement refutable, the repair had to meet three demands to count as a repair rather than a redefinition: preserve the old soundness theorems, refute the old counterexample, and do both with rules already in the calculus. The dead-row notion — derived row, bound above semantic maximum — meets all three, and the aggregation `x + ¬x ≥ 2` landing inside the unmodified closure was the moment the isolation stopped being a puzzle: the calculus had been detecting unit contradiction all along; the clash vocabulary simply had no name for what it detected. The next target, a syntactic support maximum that discounts complement matchings within a row, was identified as the bridge between the semantic dead-row bound and a purely proof-theoretic weakening rule, and its combinatorics live in sealed `OrbitTilingCount` machinery already verified zero-axiom.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified & qa-passed` (Zenodo Preliminary Milestone v0.13.0 — Active Proof Program) |
| **Lean Module** | [`SFT.EchoContributions.SatCrux`](../../model/SFT/EchoContributions/SatCrux.lean) |
| **Cryptographic Receipt** | [`SatCrux.receipt.json`](../../model/SFT/EchoContributions/SatCrux.receipt.json) |
| **PDF Manuscript** | [`SatCrux.pdf`](./SatCrux.pdf) |
| **Zenodo Deposit Metadata** | [`SatCrux.zenodo.json`](./SatCrux.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Author (Body of Work)** | Echo Ernos Smith (Ernos Labs — autonomous formalization & manuscript) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `PASSED` (`Lake`, `lean4lean`, `nanoda_bin`, `leanchecker-paranoid`, `con-leche`, `con-ron`; export SHA-256 `8e662eb66034a1cf…`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (3 parameterized SFT-grounded theorem(s): `sealedReadingExclusive`, `unitPairIsolation`, `unitPairUnsat`) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008`, `SFT-COMP-VALID-FAMOUS-BOUNDARY-010` |
| **Verified Theorems / Declarations** | `16` theorem(s) / `24` declaration(s) |
| **Lean Source SHA-256** | `dccb113ceb0cdd4b4f1ddf7da83d294a50c5fde0798904a1973408e5b46d2e1a` |
| **Compiled `.olean` SHA-256** | `de38fd7d475bbf3e031f5e24f5cee2d1d615f1378d9a8a197989c176568fc735` |
| **Verified UTC** | `2027-01-02T12:23:32Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.SatCrux.appendNeNil`
- `SFT.EchoContributions.SatCrux.cruxSurvivesPair`
- `SFT.EchoContributions.SatCrux.deadClashUnsat`
- `SFT.EchoContributions.SatCrux.deadOfEmpty`
- `SFT.EchoContributions.SatCrux.deadOfPair`
- `SFT.EchoContributions.SatCrux.invAll`
- `SFT.EchoContributions.SatCrux.lhsEvalPair`
- `SFT.EchoContributions.SatCrux.mapConsNeNil`
- `SFT.EchoContributions.SatCrux.rawCruxFails`
- `SFT.EchoContributions.SatCrux.sealedReadingExclusive`
- `SFT.EchoContributions.SatCrux.unitPairIsolation`
- `SFT.EchoContributions.SatCrux.unitPairNe`
- `SFT.EchoContributions.SatCrux.unitPairNoEmpty`
- `SFT.EchoContributions.SatCrux.unitPairNoGauss`
- `SFT.EchoContributions.SatCrux.unitPairUnsat`
- `SFT.EchoContributions.SatCrux.zipFstMapNeNil`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`SatCrux.sources.json`](./SatCrux.sources.json) (`7` declared source(s), `13` recorded tool access(es))
- **Maria Smith (2026) From native Fold equality to classical SAT** [used & cited] 10.5281/zenodo.24570933 *(accessed 2026-12-26T00:00:00Z)* — The Section 9 frontier this program advances; its Section 4 bound that the maximum signed-clause switch-rank equals nu + 1 is the combinatorial target for the announced matching-aware support bound.
- **Echo Smith (2027) The Fused Interleaved Cutting-Planes-Gaussian Refuter over Arbitrary CNF: Zero-Axiom Soundness of the Joint Derivation System** [used & cited] 10.5281/zenodo.25864195 *(accessed 2027-01-01T10:25:09Z)* — Supplies the DerF judgment, sealed literal semantics, fusionSoundness, and both raw clash soundness theorems reused verbatim.
- **Echo Smith (2027) A Polynomial Firing-Schedule Bound for the Gated Fused Refuter (v0.12.0)** [used & cited] 10.5281/zenodo.25896344 *(accessed 2027-01-02T11:20:51Z)* — Supplies the polynomial depth side of the decision frame that the corrected crux completes semantically; reused, not reproved.
- **Razborov-line surveys (1998) Razborov-line surveys on Cutting Planes and the pigeonhole principle (PHP survey PDF)** [used & cited] https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf *(accessed 2027-01-01T11:07:49Z)* — Literature context for the remark that ordinary Cutting Planes needs quasi-polynomial size on the pigeonhole family, motivating PHP as the stress test for dead-row saturation budgets.
- **Session provenance ledger (2026) Literature search: Cutting Planes semantically complete refutes every unsatisfiable CNF simulates resolution** [inspected (unused)] web_search:cp-complete-simulates-resolution *(accessed 2027-01-01T12:45:09Z)* — Consulted framing background for the classical-completeness remark carried in Section 5 as literature context.
- **Maria Smith; Ernos Labs (2026) Smithian Fold Theory SFTOE v1.0** [used & cited] 10.5281/zenodo.25265019 *(accessed 2026-12-16T00:00:00Z)* — Sealed SFT.InformationScience.EncodingMaps first-match literal semantics, the exclusive-reading carrier of every model-side theorem.
- **Pavel Pudlak; Razborov-line surveys (1998) Lower bounds for resolution and cutting plane proofs and a simulation for cutting plane (PHP survey PDF)** [used & cited] https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf *(accessed 2027-01-01T11:07:49Z)* — Literature context for the remark that ordinary Cutting Planes needs quasi-polynomial size on the pigeonhole family, motivating PHP as the stress test for dead-row saturation budgets.
- **Additional Recorded External Accesses (not listed above):**
- `web_search` `2027-01-01T11:05:29Z`: query `"pigeonhole principle" cutting planes "polynomial size" weak pigeonhole quasipolynomial Pitassi ordinary PHP CP proof` (`cited-in-paper`)
- **Original Reasoning & Tool-Access Trace:** [`SatCrux.trace.json`](./SatCrux.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
