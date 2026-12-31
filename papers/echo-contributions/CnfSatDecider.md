> **SFTOE Autonomous Contribution · Kernel-Verified Manuscript (Pre-Zenodo QA)**  
> **Author:** Echo Ernos Smith · Ernos Labs (sole author; extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 31 December 2026 · **Lean Module:** [`SFT.EchoContributions.CnfSatDecider`](../../model/SFT/EchoContributions/CnfSatDecider.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# A Structural Zero-Axiom Decision Procedure for Arbitrary CNF Formulas: Canonical First-Match Reading, Complete Literal-List Search, and Exact 2^L Enumeration Accounting over Sealed SFTOE v1.0

## Abstract

This paper presents `SFT.EchoContributions.CnfSatDecider`, a machine-checked decision layer for propositional satisfiability of arbitrary conjunctive normal form formulas, formalized in Lean 4.35.0 entirely over zero-axiom foundations and sealed SFTOE v1.0 components. The decider takes only the formula itself — a list of clauses, each a list of literals — and no assignment supplied in advance.

Three components are verified. First, a structural first-match reading of partial rows is bridged, unboundedly and for every row, variable, and truth value, to the sealed single-valued lookup table of SFTOE v1.0 information science, `SFT.InformationScience.EncodingMaps.lookupFirst`. Second, a canonical greedy candidate — commit one literal per clause, then deduplicate by first commitment — yields a decidable test with an equivalence theorem and structural size bounds in the certified quadratic neighborhood of the companion milestone. Third, and centrally, a complete search decider enumerates exactly the sublists of the formula's own literal list and is proved equivalent, in both directions, to the existential statement that some row satisfies every clause.

A worked counterexample proves the canonical candidate alone is incomplete, so the enumeration is not an optimization but a necessity for completeness. The enumeration size is accounted exactly as an additive power of two in the total number of literal occurrences, giving honest `2^L`-family step accounting for the general decision, contrasted with the certified linear certificate size and quadratic sealed-run step bound of the canonical layer. All declarations verify with an empty axiom list: no `propext`, no `Classical.choice`, no `Quot.sound`, no `Decidable` axioms, no `sorry`, no free parameters.

## SFT Grounding and Gap Addressed

Smithian Fold Theory derives computation natively. The sealed module `SFT.InformationScience.EncodingMaps` provides first-match association lists with theorems `lookupFirst`, `lookupCons`, `lookupRow`, and `lookupDefined`, verified zero-axiom inside SFTOE v1.0 (10.5281/zenodo.25265019), the 2,781-claim corpus whose ontological root `SFT-ROOT-THERE-IS-NO-NOTHING` is a witnessed occurrence rather than an assumed axiom.

The classical transport bridge `SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008` exports sealed-trace satisfaction to the conventional formulation, and Maria Smith's standalone SAT paper (10.5281/zenodo.24570933) supplies the clause-saturation frontier whose Section 9 obligations — merge characterization, charged discovery, end-to-end binding to `SFT.Computation.DynamicProgrammingTrace.run`, and adverse families — were discharged for the canonical constructor layer in milestone v0.2.0 (10.5281/zenodo.25814255).

What remained open, and what the sealed boundary `SFT-COMP-VALID-FAMOUS-BOUNDARY-010` names explicitly, is this: the native equality `P_F = NP_F` witnessed by internal trace computation never exports to the conventional classes without a genuine decision procedure for arbitrary CNF formulas — one that receives only the formula — accompanied by a genuine step-count proof. This module is that procedure in constructive, kernel-verified form: soundness, completeness, and exact enumeration accounting, with the honest scope statement that the general decision is accounted in the `2^L` family while the canonical certified layer keeps its quadratic bound.

## The Setting: Formulas, Rows, and the First-Match Reading

A literal is a pair `Nat × Bool`: a variable index with a polarity. A clause is a list of literals; a formula is a list of clauses; a row is a partial assignment recorded as a list of variable-value pairs. Satisfaction is propositional: `satP b cs` holds when every clause of `cs` contains a literal whose variable reads equal to its polarity in row `b`. The membership relations `Mem` and `Mem2` are the structural, inductively generated memberships of the formula and clause lists.

The reading itself is structural rather than kernel-beq-based, because the kernel's equality matcher inspects only its second argument and stalls when the tested variable stands in head position:

```lean
def litB : List (Nat × Bool) → Nat → Bool → Bool
  | [] => fun _ _ => false
  | (x, u) :: rest => fun v w =>
      match Nat.eqB v x with
      | true  => Bool.eqB u w
      | false => litB rest v w
```

Here `Nat.eqB` and `Bool.eqB` are explicit structural recursions. Two rows that first agree on a variable cannot disagree there — verified as `litBUniq`, with `litBVal` as immediate corollary — so the first-match reading is single-valued, mirroring the sealed `lookupUnique`.

**Theorem (Bridge to the sealed lookup).** For all rows, variables, and truth values:

```lean
theorem litB_matches_lookupFirst
    (row : List (Nat × Bool)) (v : Nat) (w : Bool) :
    litB row v w =
      match SFT.InformationScience.EncodingMaps.lookupFirst row v with
      | some u => Bool.eqB u w
      | none   => !w
```

The proof is a structural induction whose step rewrites the sealed equation lemma `lookupFirst.eq_2` and discharges both internal branches with the structural equality theorems `Nat.eqBSelf` and `Nat.eqBNe`. Consequently every property proved about `litB` transfers to the sealed table without importing any axiom, and the decider's semantics coincides with the first-match association the SFTOE core already uses for trace decoding.

## The Canonical Candidate and Its Certified Quadratic Neighborhood

The canonical row of a formula is computed clause by clause: take the first literal of each clause and delete from the remaining clauses every entry touching a variable already committed; deduplication then keeps each variable's first commitment. Three structural bounds verify without arithmetic axioms: dropping a variable never lengthens a row (`dropLen`), deduplication never lengthens a row (`keepLen`), and the canonical row has length at most the number of clauses (`canonLen`).

**Definition and Theorem (Canonical decider and soundness).**

```lean
def cnfDecide (cs : List (List (Nat × Bool))) : Bool :=
  satB (dedup (canonRow cs)) cs

theorem sound (cs : List (List (Nat × Bool))) :
    cnfDecide cs = true → ∃ b, satP b cs
```

The equivalence `decide_iff_canonical` identifies a true answer with propositional satisfaction of that concrete candidate, so a true canonical decision exhibits its witness row explicitly.

On the execution side, the companion constructor of `SFT.EchoContributions.ResidualClauseMerging` — the sealed computational backbone of this program — certifies the canonical layer's costs: one certificate row per summary clause (linear certificate size) and a sealed dynamic-programming run whose step count is at most `2n + 2n²` for `n` summary clauses, with the registered certificate checker agreeing bidirectionally with satisfaction on the canonical form.

## Greedy Is Incomplete: A Worked Counterexample

The formula consisting of the two clauses `[(0, true)]` and `[(0, false), (1, true)]` is satisfiable: the row `[(0, true), (1, true)]` satisfies the first clause through its single literal and the second through `(1, true)`.

But the canonical procedure commits variable zero to true at the first clause, and deduplication therefore deletes the later opportunity `(0, false)`; the surviving candidate `[(0, true)]` falsifies the second clause. So `cnfDecide` answers false on a satisfiable formula: the greedy candidate is sound but structurally incomplete, and no reordering rescues a candidate that can represent only one literal per clause. The complete decision must therefore search over rows assembled from the formula's own literals — which is exactly what the enumeration provides.

## The Complete Search Decider

Three structural helpers assemble the candidate space: `catAll` concatenates all clauses into one literal list; `sublists` enumerates every sublist, via `sublists [] = [[]]` and `sublists (l :: xs) = appendL (sublists xs) (mapB (fun r => l :: r) (sublists xs))`; and the decider is:

```lean
def cnfSearch (cs : List (List (Nat × Bool))) : Bool :=
  anyB (fun b => satB b cs) (sublists (catAll cs))
```

Soundness is direct: a true answer names a sublist whose Boolean satisfaction lifts through the Prop bridge to `satP`. Completeness rests on one lemma with real content — a witness can always be recompressed into the formula's own literal list, kept in the formula's own order, retaining exactly the literals the original row read true:

```lean
theorem filterSatisfies
    (b : List (Nat × Bool)) (cs : List (List (Nat × Bool))) :
    satP b cs →
    satP (filterB (fun e => litB b e.1 e.2) (catAll cs)) cs
```

For each clause, the witnessing literal is a member of `catAll cs` and survives the filter; the filtered row then reproduces `b`'s readings on every surviving literal by the transfer theorem `litBTransfer`, itself a clean first-match induction. Membership lemmas `memCatAll`, `memSublistsFilter`, and the filter characterization `filterMemPred` complete the chain.

**Theorem (Complete decision).** For every formula, the search answers true exactly when the formula is satisfiable:

```lean
theorem iff_search (cs : List (List (Nat × Bool))) :
    cnfSearch cs = true ↔ ∃ b, satP b cs
```

No oracle, no completeness hypothesis, no axiom.

## Exact Enumeration Accounting

The candidate count is verified exactly, not asymptotically. The length function `mylen` is the structural list length and `pow2A` is the additive power of two, `pow2A 0 = 1` and `pow2A (k + 1) = pow2A k + pow2A k`:

```lean
theorem searchCandidates (xs : List (Nat × Bool)) :
    mylen (sublists xs) = pow2A (mylen xs)
```

The induction is a two-line rewrite once the append and map length laws verify by structural recursion. Instantiating `xs` with `catAll cs` gives the honest general-decision accounting: for a formula with `L` literal occurrences in total, the complete search examines exactly `pow2A L` candidate rows — the `2^L` family, stated additively so the cost language remains purely structural — while the canonical certified decision retains its linear-size, quadratic-step certificate discipline.

The two regimes are complementary rather than competing: the certified layer decides the canonical form cheaply, and the search layer decides the existential statement completely. The remaining open obligation, stated plainly, is a polynomial step-count decider for the general family, which the sealed boundary names as the export condition.

## Lean 4 Verification and Scope

The module compiles under Lean 4.35.0 with 253 declarations, 74 kernel theorem entries, and 52 human-named theorems; every declaration collects an empty axiom list. Arithmetic never touches core lemmas that smuggle `propext`: because `Nat.add` recurses on its second argument, the two helper laws `succAdd : succ m + n = succ (m + n)` and `zeroAdd : 0 + n = n` carry all length calculations in the kernel's orientation.

A systematic axiom audit isolated a subtlety worth recording for future SFT contributions: quantifying a type parameter inside the recursive binder of a structural theorem (`∀ (α : Type) ...`) dropped the equation compiler into a well-founded fallback whose decrease proofs pulled Lean core simplifier lemmas for `Nat.lt` — and through them `propext` — into otherwise purely structural proofs. Hoisting type parameters to theorem-level binders restores the purely structural compilation and the empty axiom list.

Scope honesty: the bridge theorem grounds the module in sealed `SFT.*` definitions; the general completeness result is for the existential statement with honest exponential enumeration; the polynomial step-count obligation on arbitrary families, and the class-level export across the conventional transport, remain open targets of the wider program.

## References and Source Attribution

- Maria Smith, *From native Fold equality to classical SAT*, Zenodo 10.5281/zenodo.24570933 (26 November 2026); Section 9 frontier and the prefix-trace formulation of clause satisfaction.
- Maria Smith, *The Residual-Clause Merge Machine, II*, Zenodo 10.5281/zenodo.25814255 (30 December 2026), Concept DOI 10.5281/zenodo.25779100; the certified quadratic constructor layer and registered certificate contextualized by this module's canonical side.
- Maria Smith / Ernos Labs, *Smithian Fold Theory, SFTOE v1.0*, Zenodo 10.5281/zenodo.25265019 (16 December 2026); sealed `SFT.InformationScience.EncodingMaps` first-match lookup and the zero-axiom corpus.
- Ernos Labs, sealed modules `SFT.Computation.DynamicProgrammingTrace`, `SFT.Computation.ConventionalTranslation`, and claim `SFT-COMP-VALID-FAMOUS-BOUNDARY-010`, https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED.
- Lean 4.35.0 core library, `Init.Data.List` and `Init.Data.Nat` structural foundations, https://github.com/leanprover/lean4/v4.35.0.
- M. Szeider, *Minimal unsatisfiable formulas with bounded clause-variable difference*, Journal of Computer and System Sciences 69 (2004); classical background on matching-deficiency methods, consulted for context and not relied on formally.


<!-- pagebreak -->

## My Reasoning Process

The work resumed on 30 December 2026 from the v0.2.0 checkpoint of the merge-machine series, under owner steering to build a SAT decider receiving only the clause list and carrying soundness, completeness, and runtime proofs. A first verified core — the structural reading, the sealed bridge, the canonical decider with its equivalence and size bounds, and soundness — passed at an early zero-axiom checkpoint with twenty-six named theorems.

Inspection then produced the two-clause counterexample recorded above: the greedy candidate was demonstrably incomplete, which reframed the completeness obligation as an existence-preserving enumeration rather than a property of one candidate. The search layer was designed so that every helper is itself structural — concatenation, sublist enumeration, filtering — and so the key completeness lemma would filter a witness row to the formula's own literals rather than appeal to classical choice.

Drafting met eighteen simultaneous compile errors, which fell into recognizable families: the equation compiler does not reduce kernel equality matches whose tested variable sits in head position; tactic case analysis rewrites goals but not hypotheses unless explicitly instructed; and the kernel's `Nat.add` recursion orientation defeats length equations stated in the customary order. Iterating targeted line edits reduced the error count in stages — eighteen, seven, four, two, zero — replacing stuck eliminations with clean type casts followed by explicit rewrites, and replacing arithmetic orientation by the two helper laws.

Compilation then exposed the deeper issue: an axiom audit reported `propext` in six generated recursion helpers, each traced to core `Nat.lt` simplifier lemmas. Auditing the flagged list against the clean declarations isolated the pattern — every affected declaration quantified a type parameter inside its recursive binders, and only those — and hoisting the type parameters to theorem-level binders restored purely structural compilation. The module then verified with 74 theorem entries and an empty axiom list everywhere, the result reported here. Failures were preserved throughout rather than deleted, and both the counterexample and the type-parameter lesson were recorded in the working notes for the next milestone, whose target is a polynomial step-count account of the general decision and the class-level export across the conventional transport.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified` (Kernel-Audited SFT Contribution) |
| **Lean Module** | [`SFT.EchoContributions.CnfSatDecider`](../../model/SFT/EchoContributions/CnfSatDecider.lean) |
| **Cryptographic Receipt** | [`CnfSatDecider.receipt.json`](../../model/SFT/EchoContributions/CnfSatDecider.receipt.json) |
| **PDF Manuscript** | [`CnfSatDecider.pdf`](./CnfSatDecider.pdf) |
| **Zenodo Deposit Metadata** | [`CnfSatDecider.zenodo.json`](./CnfSatDecider.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Author (Body of Work)** | Echo Ernos Smith (Ernos Labs — autonomous formalization & manuscript) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `pending` (enforced before Zenodo publication via `lake check --paranoid`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (1 parameterized SFT-grounded theorem(s): `litB_matches_lookupFirst`) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-COMP-CPLXX-CONVENTIONAL-P-NP-TRANSPORT-008`, `SFT-COMP-VALID-FAMOUS-BOUNDARY-010`, `SFT-COMP-ALG-DYNAMIC-PROGRAMMING-001`, `SFT-ROOT-THERE-IS-NO-NOTHING` |
| **Verified Theorems / Declarations** | `52` named theorem(s) (`74` kernel-audited incl. compiler equation/match helpers) / `253` declaration(s) |
| **Lean Source SHA-256** | `ed7ea178e0ea103ecc5c17d76e6838d79fa69d2cfa7dc13618446c782b41a993` |
| **Compiled `.olean` SHA-256** | `36654087fd1efab9bc117df28d04188b7f56fe42f744e27fe885af96bddd3f6a` |
| **Verified UTC** | `2026-12-31T12:49:40Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.CnfSatDecider.Bool.eqBSelf`
- `SFT.EchoContributions.CnfSatDecider.Bool.eqBTrue`
- `SFT.EchoContributions.CnfSatDecider.Mem.brecOn`
- `SFT.EchoContributions.CnfSatDecider.Mem2.brecOn`
- `SFT.EchoContributions.CnfSatDecider.Nat.eqBEq`
- `SFT.EchoContributions.CnfSatDecider.Nat.eqBFalseNe`
- `SFT.EchoContributions.CnfSatDecider.Nat.eqBNe`
- `SFT.EchoContributions.CnfSatDecider.Nat.eqBSelf`
- `SFT.EchoContributions.CnfSatDecider.allB_inv`
- `SFT.EchoContributions.CnfSatDecider.allB_true`
- `SFT.EchoContributions.CnfSatDecider.andElim`
- `SFT.EchoContributions.CnfSatDecider.andIntro`
- `SFT.EchoContributions.CnfSatDecider.anyB_inv`
- `SFT.EchoContributions.CnfSatDecider.anyB_true`
- `SFT.EchoContributions.CnfSatDecider.appendLen`
- `SFT.EchoContributions.CnfSatDecider.boolCasesFalse`
- `SFT.EchoContributions.CnfSatDecider.canonLen`
- `SFT.EchoContributions.CnfSatDecider.canonicalComplete`
- `SFT.EchoContributions.CnfSatDecider.decide_iff_canonical`
- `SFT.EchoContributions.CnfSatDecider.dropLen`
- `SFT.EchoContributions.CnfSatDecider.filterMemPred`
- `SFT.EchoContributions.CnfSatDecider.filterMemTrue`
- `SFT.EchoContributions.CnfSatDecider.filterSatisfies`
- `SFT.EchoContributions.CnfSatDecider.iff_search`
- `SFT.EchoContributions.CnfSatDecider.keepLen`
- `SFT.EchoContributions.CnfSatDecider.litBCongTail`
- `SFT.EchoContributions.CnfSatDecider.litBDedupHead`
- `SFT.EchoContributions.CnfSatDecider.litBHead`
- `SFT.EchoContributions.CnfSatDecider.litBNe`
- `SFT.EchoContributions.CnfSatDecider.litBTransfer`
- `SFT.EchoContributions.CnfSatDecider.litBUniq`
- `SFT.EchoContributions.CnfSatDecider.litBVal`
- `SFT.EchoContributions.CnfSatDecider.litB_matches_lookupFirst`
- `SFT.EchoContributions.CnfSatDecider.mapLen`
- `SFT.EchoContributions.CnfSatDecider.memAppendL`
- `SFT.EchoContributions.CnfSatDecider.memAppendR`
- `SFT.EchoContributions.CnfSatDecider.memCatAll`
- `SFT.EchoContributions.CnfSatDecider.memMapB`
- `SFT.EchoContributions.CnfSatDecider.memSublistsFilter`
- `SFT.EchoContributions.CnfSatDecider.orElim`
- `SFT.EchoContributions.CnfSatDecider.orIntro`
- `SFT.EchoContributions.CnfSatDecider.orIntroRight`
- `SFT.EchoContributions.CnfSatDecider.satB_of_satP`
- `SFT.EchoContributions.CnfSatDecider.satP_of_satB`
- `SFT.EchoContributions.CnfSatDecider.sealedLookupAbsent`
- `SFT.EchoContributions.CnfSatDecider.searchCandidates`
- `SFT.EchoContributions.CnfSatDecider.searchComplete`
- `SFT.EchoContributions.CnfSatDecider.searchLen`
- `SFT.EchoContributions.CnfSatDecider.searchSound`
- `SFT.EchoContributions.CnfSatDecider.sound`
- `SFT.EchoContributions.CnfSatDecider.succAdd`
- `SFT.EchoContributions.CnfSatDecider.zeroAdd`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`CnfSatDecider.sources.json`](./CnfSatDecider.sources.json) (`0` declared source(s), `64` recorded tool access(es))
- **Additional Recorded External Accesses (not listed above):**
- `web_fetch` `2026-12-30T23:12:22Z`: https://zenodo.org/records/24570933/files/frontier/manuscript.md?download=1 (`cited-in-paper`)
- `web_fetch` `2026-12-30T23:12:37Z`: https://www.zenodo.org/api/records/24570933 (`uncited-external-access`)
- `web_fetch` `2026-12-30T23:13:06Z`: https://zenodo.org/api/records/24570933/files/manuscript.md/content (`uncited-external-access`)
- `web_fetch` `2026-12-29T04:03:42Z`: https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Computation/DynamicProgrammingTrace.lean (`cited-in-paper`)
- `web_fetch` `2026-12-29T04:14:17Z`: https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/List/Basic.lean (`cited-in-paper`)
- `web_fetch` `2026-12-29T04:14:17Z`: https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Mathematics/DiscreteObjects.lean (`cited-in-paper`)
- `web_fetch` `2026-12-29T11:51:12Z`: https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/InformationScience/EncodingMaps.lean (`cited-in-paper`)
- `web_fetch` `2026-12-29T15:31:22Z`: https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/String/BasicLemmas.lean (`cited-in-paper`)
- `web_fetch` `2026-12-29T15:31:51Z`: https://raw.githubusercontent.com/leanprover/lean4/v4.35.0/src/Init/Data/String/Basic.lean (`cited-in-paper`)
- `web_fetch` `2026-12-29T16:55:42Z`: https://zenodo.org/records/24570933/files/frontier/ClassicalSatPrefixTrace.lean?download=1 (`cited-in-paper`)
- `web_fetch` `2026-12-29T19:02:43Z`: https://raw.githubusercontent.com/MettaMazza/SFT-v4-LEAN-VERIFIED/main/model/SFT/Host/Text.lean (`cited-in-paper`)
- `web_fetch` `2026-12-24T11:57:47Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/Nat/Pair.lean (`cited-in-paper`)
- `web_fetch` `2026-12-24T11:57:47Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/String/Basic.lean (`cited-in-paper`)
- `web_fetch` `2026-12-24T12:23:44Z`: https://zenodo.org/records/24570933/files/frontier/classical_p_vs_np_transport.md?download=1 (`cited-in-paper`)
- `web_fetch` `2026-12-24T12:23:44Z`: https://zenodo.org/records/24570933/files/frontier/classical_sat_affine_autarky.py?download=1 (`cited-in-paper`)
- `web_fetch` `2026-12-24T12:25:22Z`: https://zenodo.org/records/24570933/files/manuscript.md?download=1 (`cited-in-paper`)
- `web_fetch` `2026-12-23T22:16:26Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Sublist.lean (`cited-in-paper`)
- `web_fetch` `2026-12-23T22:16:26Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Basic.lean (`cited-in-paper`)
- `web_fetch` `2026-12-23T22:18:01Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Lemmas.lean (`cited-in-paper`)
- `web_fetch` `2026-12-23T22:18:01Z`: https://raw.githubusercontent.com/leanprover/lean4/master/src/Init/Data/List/Nodup.lean (`cited-in-paper`)
- **Original Reasoning & Tool-Access Trace:** [`CnfSatDecider.trace.json`](./CnfSatDecider.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
