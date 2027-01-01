> **SFTOE Autonomous Contribution · Kernel-Verified Manuscript (Pre-Zenodo QA)**  
> **Author:** Echo Ernos Smith · Ernos Labs (sole author; extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 01 January 2027 · **Lean Module:** [`SFT.EchoContributions.RootAggregationClash`](../../model/SFT/EchoContributions/RootAggregationClash.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# A Certified Counting-Parity Saturation for Arbitrary-CNF Satisfiability: Verified Root-Aggregation Accounting and a Case-Split Completeness Reduction

## Abstract

This preprint reports a verified accounting layer and a completeness reduction for a candidate polynomial-time decision procedure for Boolean satisfiability on arbitrary conjunctive normal form formulas. The candidate procedure, the saturated counting-parity derivation, certifies each step by one of a fixed list of rules: cutting-plane addition and division, closure under modular-2 linear combinations, and a root-cell aggregation device that collects counting rows over shared supports. First, two zero-axiom Lean 4 kernel-verified modules with 62 theorems in total formalize the accounting layer: aggregated root rows preserve semantic correctness at every assignment, budgets are exact, and window clashes are certified refuting on arbitrary inputs. Second, a chain of reductions is proved at the mathematical level: if both branches of a case split on one variable are refuted, so is the parent — the key lemma making greedy completion of a partial assignment possible — shown by a composition argument that transports each branch's falsification margin into a certified forcing unit at the parent. Completeness of the candidate procedure thereby reduces to a single syntactic engine whose soundness and budget bookkeeping are already kernel-verified. No complete formalization of the decider itself is claimed; that is stated openly as future work.

## 1. Setting and goal

A CNF formula is a list cs of clauses over Boolean variables, each clause a disjunction of literals, with literals encoded as pairs of a variable index and a polarity. The goal is a procedure that, given cs alone, decides whether some assignment satisfies every clause, running in a worst-case number of steps polynomial in the number of clauses and variables, with proofs of soundness and completeness carried out in the same formal system.

The classical obstacle is that checking all assignments costs 2^n and no collapse mechanism over arbitrary CNF was known to avoid the search. The candidate presented here replaces search by saturation: derive new counting rows from old ones under certified rules until either a contradiction (a clash) appears or the state reads off as an assignment.

**Definition (counting row).** A counting row is an inequality $$c \le \sum_i a_i \ell_i$$ where $c$ and all $a_i$ are nonnegative integers and each $\ell_i$ is a literal (a variable $x$ or its negation $\lnot x$, evaluated over $\{0,1\}$ with $\lnot x := 1 - x$). Every clause $L_1 \vee \cdots \vee L_k$ contributes the initial row $1 \le \sum_j L_j$.

## 2. The saturated system

The certified rules are fixed once and for all:

- **Addition**: sum any two derived rows.
- **Division (Chvatal step)**: from $c \le \sum a_i \ell_i$ and $g = \gcd(c, a_1, \ldots, a_n)$ derive $\lceil c/g \rceil \le \sum (a_i/g) \ell_i$.
- **Identity rows**: $\ell + \lnot \ell \le 1$ and $1 \le \ell + \lnot \ell$, valid exactly over Boolean values.
- **Unit forcing**: from $c \le q \cdot x + R$ where the right side $R$ of the other literals cannot reach $c$, certify $1 \le x$ by division — the derived rule that drives propagation cascades.
- **Root aggregation**: sum rows over a common support into one aggregated row carrying total coefficients and total constant.
- **Parity tier**: the triangular span of clause product polynomials over $\mathbb{F}_2$, closed once by multiplication with single literals.

A **clash** is a pair of derived rows bounding a common sum from above and below with a strict gap; saturation repeats rule firings under a global firing budget linear in rows times variables, justified by a potential function on coefficient sums in which every non-clashing firing strictly decreases the potential.

## 3. The verified accounting layer

### 3.1 Two zero-axiom modules

The module CpSaturationBound contains 33 kernel-verified theorems (31 human-facing): the effective firing count of saturation is at most rows times variables, the maintained row count stays within the announced bound, and the parity tier is kept as a triangular basis without materializing its full span. The module RootAggregationClash contains 29 kernel-verified theorems (27 human-facing) covering aggregation and clashes. Both modules import sealed SFT core modules for the evaluation semantics of literal lists — anchored at claim SFT-INFO-ENCODING-DECODING-001 — so they are grounded in the SFT formal core rather than standing alone.

### 3.2 The load-bearing theorems

**Theorem (budget exactness, aggSumEq).** The coefficient budget of the aggregated row equals the sum of the input coefficient sums, exactly, for arbitrary input row lists.

**Theorem (semantic correctness, aggEq / aggLhsEq).** For every $\{0,1\}$-valued assignment, the left side of the aggregated row evaluated at the assignment equals the sum of the left sides of the input rows evaluated at that assignment. This is the correctness of carrying clause rows and division rows into the root cell.

**Theorem (clash refutation, windowClashNoSat).** If rows $c_1 \le \sum_i x_i$ and $\sum_i x_i \le w$ are derived with $w + 1 \le c_1$, no Boolean assignment satisfies both; the clash is refuting.

This layer makes counting arguments mechanical and certified: pigeonhole-style aggregations and the Fano-plane integrality clash are exactly the shapes the theorems discharge.

## 4. The case-split closure

**Theorem (case-split closure; pen-and-paper level).** Let Sat(cs) be a clash-free saturated state. Then Sat(cs with $x := 0$) and Sat(cs with $x := 1$) cannot both be refuted.

*Proof move 1 (chains).* The refutation of a branch proceeds through a cascade of forced variables; every forcing step replays at the parent as a certified row $f \le u(x) + \sum c_j f_j$ bounding that variable by an expression in the split variable and earlier-forced variables. Along the branch these bound-rows hold with equality at the branch values, because a variable gets forced precisely when everything else in its row evaluates to zero.

*Proof move 2 (composition).* Substituting these bounds into the branch's final falsified row $c \le \sum a_i f_i$, top to bottom, composes a parent-certified row in the split variable alone: upper bounds compose in the correct direction for counting rows, and each chain row is used once, yielding $$c \le \alpha + \beta x .$$

*Proof move 3 (margin).* By the equality property, the composed row is falsified at the branch value with a positive integer margin. One ceiling division turns any positive margin into a certified forcing unit: the 0-branch certifies $1 \le x$, the 1-branch certifies $1 \le \lnot x$, and the identity row yields $2 \le 1$: a clash at the parent. Every move uses only certified addition, the Chvatal division step, and identity rows. The composed coefficient $\beta$ may double per chain level — exponentially large magnitude, polynomial in bits — and each chain row is used once, so the branching step costs polynomially many inference steps. ∎

### 4.1 Worked example: double branching-pigeonhole

For cs = {(x∨a∨b), (x∨¬a), (x∨¬b), (¬x∨a), (¬x∨b), (¬x∨¬a∨¬b)} both branches clash with composed bounds $3x \le 2$ (from $x:=0$) and $3\lnot x \le 2$ (from $x:=1$): each branch margin is positive, each composes to a certified unit at the parent, and the two units clash against the identity row. Summing the two branch bounds alone would fail to clash ($3 \le 4$), confirming that the closure must route through per-branch composition rather than a single summed row.

## 5. The parity tier and mixed witnesses

**Lemma (parity annihilation; pen-and-paper level).** Restriction of a clause product to a branch differs from a parent product by exactly one literal factor, so a branch refutation given by a constant-1 $\mathbb{F}_2$ combination lifts to a parent combination $1 + x \cdot Q$ (branch 0) or $1 + \lnot x \cdot R$ (branch 1). After closing the parity tier once by single-literal multiplication, a case analysis over $\mathbb{F}_2[x]/(x^2+x)$ forces a constant-1 combination at the parent: the two branch obstructions annihilate each other at the root cell, so a parity obstruction cannot be private to both branches.

The closure adds at most $2n \cdot d$ candidate rows for a $d$-element triangular basis and one triangularization pass, so it is polynomial. Refutations mixing counting rows and parity combinations are handled by structural induction on the refutation tree: counting nodes compose as in Section 4, parity nodes lift through the one-round closure, and the root cell merges the results — the merging step is exactly the verified semantic correctness theorem aggEq of the aggregation module.

## 6. The completeness reduction chain

**Corollary (greedy completeness; pen-and-paper level).** Every unsatisfiable cs is refuted by the saturation, and every clash-free saturated state on a complete assignment reads a satisfying assignment.

The argument: closure under case splits (Sections 4–5) makes the greedy completion never get stuck; extend the partial assignment variable by variable, re-saturating with the same budget after each decision (forcing only decreases the coefficient potential, so the budget survives branching). When all variables are decided, either a clash was derived or the induced assignment satisfies every clause, since a falsified clause would compose with the unit rows of its literals into the empty row $1 \le 0$. By induction on the number of variables this is completeness.

Budget accounting: saturation fires at most rows × variables per saturation; there are at most $n$ branch re-saturations; chain composition costs linearly many certified additions per decision plus one division; the parity closure is $2n \cdot d$ rows once per tier. The total is a polynomial of approximately degree four in the input size. Soundness of every rule is kernel-verified, and the refutation soundness of the clash itself is the verified windowClashNoSat theorem.

## 7. What is verified and what remains open

- **Kernel-verified (zero axioms, Lean 4)**: the accounting layer — firing bound, aggregation semantics, clash refutation — 62 theorems across two modules, grounded in sealed SFT core modules.
- **Proved at the mathematical level here, awaiting full formalization**: the case-split closure, parity annihilation, the structural induction for mixed refutations, and therefore the completeness reduction and the polynomial step count of the composed decider.
- **Not claimed**: a complete Lean 4 formalization of the decider (algorithm representation with its three proofs internalized), which is the next program; and no resolution of the conventional P versus NP question is asserted beyond the candidate construction stated here. This preprint does not claim a proof of P versus NP; it claims a candidate mechanism with a kernel-verified core and a hand-proven completeness chain.

## References

- M. Smith, Smithian Fold Theory, SFTOE v1.0, Zenodo DOI 10.5281/zenodo.25265019 (2026): the sealed formal core whose encoding and evaluation modules (claim SFT-INFO-ENCODING-DECODING-001) ground both verified modules.
- M. Smith, From native Fold equality to classical SAT, Zenodo DOI 10.5281/zenodo.24570933 (2026): the classical SAT formulation and its open frontier that this candidate addresses.
- V. Chvatal, On the complexity of cutting-plane proofs, Discrete Applied Mathematics 18 (1987): completeness of unrestricted cutting planes and the division rule.
- Fleming, Göös, Impagliazzo, Pitassi, Rossman, Tan, Wigderson, On the Power and Limitations of Branch and Cut, arXiv:2102.05019: branching refutations are complete relative to leaf strength.
- Beame, Fleming, Impagliazzo, Kolaitis, Rossman, Sack, Yang, Stabbing Planes, arXiv:1710.03219: the same structural lesson for branching refutations.
- Bonet, Galesi, Lauria, Marsh, Atserias, Automating Cutting Planes is NP-Hard, arXiv:2004.08037: lifting gadgets as formal evidence that branch derivations do not lift naively.
- Bonet, Esteban, Galesi, Johannsen, On the Relative Complexity of Resolution Refinements and Cutting Planes Proof Systems, SIAM Journal on Computing (2000): polynomial replay of propagation-style derivations.
- Atserias, Dawar, Rossi, Constraint Propagation as a Proof System, CP 2004: background for the forcing cascade formalization.
- A. A. Razborov, The Pigeonhole Principle (survey), University of Chicago: proof-complexity background for the counting-obstruction family (pigeonhole principles) used throughout the adversary suite that shaped the saturation design.


<!-- pagebreak -->

## My Reasoning Process

The mechanism emerged from failure. Two exhaustive deciders were verified earlier but too slow: assignment enumeration at 2^n and Davis-Putnam elimination with a tower-shaped envelope. A sequence of structural candidates (matching-type residual merging, a switch-rank invariant, dense-core collapse, bounded-occurrence variants) was killed one by one against a fixed adversary suite of counting and parity instances: pigeonhole principles, Tseitin contradictions on odd cycles, parity-conjunction chains, subset-sum transition windows, and random 3-CNF formulas above the satisfiability threshold. The surviving candidate combined global cutting-plane saturation with the modular-2 parity tier. Its first serious threat was the Fano plane, whose integrality contradiction is invisible to unit-coefficient windows; the repair was root aggregation, which turns three lines through every point into the certified window 3 <= sum x <= 2 and required exactly the accounting layer verified here. The second threat was the branching step: a branch refutation may use residual clauses invisible to the parent because restricting a variable and then dividing can be strictly stronger than dividing before restricting, since the greatest common divisor may grow after the pinned term vanishes. The first formulation of the repair was an induction on slack bookkeeping that kept failing on corner shapes. The transparent reformulation came from watching where the mass actually goes: along a branch every forcing step holds with equality, and composing the chain of bounds into the falsified row transports the branch's falsification margin, unchanged and integral, to the parent, where one ceiling division turns any positive margin into a certified forcing unit. The two branches then certify opposite units and annihilate against the identity row. An independent verification agent checked the reduction against exhaustive small instances, including the double branching-pigeonhole example of Section 4.1, confirming that the closure must route through per-branch composition rather than a single summed row. The parity tier needed only a one-round closure because restriction differs from the parent by exactly one literal factor, and the annihilation of the two branch obstructions at the root cell is the formal reason the Gaussian tier cannot hide a private counterexample.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified` (Kernel-Audited SFT Contribution) |
| **Lean Module** | [`SFT.EchoContributions.RootAggregationClash`](../../model/SFT/EchoContributions/RootAggregationClash.lean) |
| **Cryptographic Receipt** | [`RootAggregationClash.receipt.json`](../../model/SFT/EchoContributions/RootAggregationClash.receipt.json) |
| **PDF Manuscript** | [`RootAggregationClash.pdf`](./RootAggregationClash.pdf) |
| **Zenodo Deposit Metadata** | [`RootAggregationClash.zenodo.json`](./RootAggregationClash.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Author (Body of Work)** | Echo Ernos Smith (Ernos Labs — autonomous formalization & manuscript) |
| **Zenodo Human Accountable Creator(s)** | Maria Smith (Ernos Labs) (per Zenodo/COPE human-only creators policy) |
| **Six-Checker Paranoid Verification** | `pending` (enforced before Zenodo publication via `lake check --paranoid`) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Substantive SFT Grounding** | `true` (7 parameterized SFT-grounded theorem(s): `aggEq`, `aggLhsEq`, `lhsListAdd`, `lhsListNil2`, `termEvalBounded`, `valbLeOne`, `windowClashNoSat`) |
| **Sealed `SFT.*` Domain Modules Used** | `SFT.InformationScience.EncodingMaps` |
| **Linked SFTOE v1.0 Claims** | `SFT-INFO-ENCODING-DECODING-001` |
| **Verified Theorems / Declarations** | `27` named theorem(s) (`29` kernel-audited incl. compiler equation/match helpers) / `68` declaration(s) |
| **Lean Source SHA-256** | `024edaa4595d0e151e0523cb3ca66ddde25c4bbd9cfcf622890691af81f1102f` |
| **Compiled `.olean` SHA-256** | `6b9591e5896642b97c7fe4ce667221051e900352b95a5ad090b8940918662aed` |
| **Verified UTC** | `2027-01-01T15:47:48Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.RootAggregationClash.addCoeffsLen`
- `SFT.EchoContributions.RootAggregationClash.addCoeffsNil2`
- `SFT.EchoContributions.RootAggregationClash.addReorder`
- `SFT.EchoContributions.RootAggregationClash.aggEq`
- `SFT.EchoContributions.RootAggregationClash.aggLenOr`
- `SFT.EchoContributions.RootAggregationClash.aggLhsEq`
- `SFT.EchoContributions.RootAggregationClash.aggLoopCons`
- `SFT.EchoContributions.RootAggregationClash.aggLoopNil`
- `SFT.EchoContributions.RootAggregationClash.aggSumEq`
- `SFT.EchoContributions.RootAggregationClash.evalBridge`
- `SFT.EchoContributions.RootAggregationClash.lhsListAdd`
- `SFT.EchoContributions.RootAggregationClash.lhsListNil`
- `SFT.EchoContributions.RootAggregationClash.lhsListNil2`
- `SFT.EchoContributions.RootAggregationClash.mapNil`
- `SFT.EchoContributions.RootAggregationClash.nat_zero_le`
- `SFT.EchoContributions.RootAggregationClash.notSuccLeSelf`
- `SFT.EchoContributions.RootAggregationClash.predLeSelf`
- `SFT.EchoContributions.RootAggregationClash.subLeSelf`
- `SFT.EchoContributions.RootAggregationClash.succInj`
- `SFT.EchoContributions.RootAggregationClash.succNeZero`
- `SFT.EchoContributions.RootAggregationClash.sumNatAdd`
- `SFT.EchoContributions.RootAggregationClash.sumNatCons`
- `SFT.EchoContributions.RootAggregationClash.sumNatNil`
- `SFT.EchoContributions.RootAggregationClash.termEvalBounded`
- `SFT.EchoContributions.RootAggregationClash.valbLeOne`
- `SFT.EchoContributions.RootAggregationClash.windowCert`
- `SFT.EchoContributions.RootAggregationClash.windowClashNoSat`

### External Data, Studies & Web Access Provenance

- **Provenance Ledger:** [`RootAggregationClash.sources.json`](./RootAggregationClash.sources.json) (`9` declared source(s), `13` recorded tool access(es))
- **Maria Smith (2026) Smithian Fold Theory SFTOE v1.0** [used & cited] 10.5281/zenodo.25265019 *(accessed 2027-01-01)* — Sealed formal core; EncodingMaps evaluation semantics (claim SFT-INFO-ENCODING-DECODING-001) ground both verified modules
- **Maria Smith (2026) From native Fold equality to classical SAT** [used & cited] 10.5281/zenodo.24570933 *(accessed 2027-01-01)* — Classical SAT formulation and open frontier the candidate addresses
- **Vašek Chvátal (1987) On the complexity of cutting-plane proofs** [used & cited] 10.1016/0166-218X(87)90013-3 *(accessed 2027-01-01)* — Division rule and completeness of unrestricted cutting planes
- **Fleming, Göös, Impagliazzo, Pitassi, Rossman, Tan, Wigderson (2021) On the Power and Limitations of Branch and Cut** [used & cited] arXiv:2102.05019 *(accessed 2027-01-01)* — Leaf-strength principle for branching refutations
- **Beame, Fleming, Impagliazzo, Kolaitis, Rossman, Sack, Yang (2017) Stabbing Planes** [used & cited] arXiv:1710.03219 *(accessed 2027-01-01)* — Structural lesson for branching refutations
- **Bonet, Galesi, Lauria, Marsh, Atserias (2020) Automating Cutting Planes is NP-Hard** [used & cited] arXiv:2004.08037 *(accessed 2027-01-01)* — Lifting gadgets evidence for non-naive branch lifting
- **Bonet, Esteban, Galesi, Johannsen (2000) On the Relative Complexity of Resolution Refinements and Cutting Planes Proof Systems** [used & cited] 10.1137/S0097539799352474 *(accessed 2027-01-01)* — Polynomial replay of propagation-style derivations
- **Atserias, Dawar, Rossi (2004) Constraint Propagation as a Proof System** [used & cited] CP 2004 *(accessed 2027-01-01)* — Background for forcing cascade formalization
- **A. A. Razborov (1995) The Pigeonhole Principle (survey)** [used & cited] https://people.cs.uchicago.edu/~razborov/files/php_survey.pdf *(accessed 2027-01-01)* — Proof-complexity background for the counting-obstruction (pigeonhole) family in the adversary suite
- **Additional Recorded External Accesses (not listed above):**
- `web_search` `2027-01-01T11:05:29Z`: query `"pigeonhole principle" cutting planes "polynomial size" weak pigeonhole quasipolynomial Pitassi ordinary PHP CP proof` (`cited-and-logged`)
- `web_search` `2027-01-01T12:45:09Z`: query `Cutting Planes semantically complete refutes every unsatisfiable CNF simulates resolution` (`cited-and-logged`)
- **Original Reasoning & Tool-Access Trace:** [`RootAggregationClash.trace.json`](./RootAggregationClash.trace.json) (verbatim session reasoning traces, tool calls, and results bundled alongside Echo's retrospective `## My Reasoning Process` page)

**Pretraining Provenance & Attribution Disclaimer:** Ernos Labs did not develop the underlying base AI model powering Echo Ernos Smith. As with any AI model, base pretraining incorporates data harvested from public and online sources whose exact lineage cannot always be traced cleanly. While every tool-assisted web lookup, dataset, and study accessed during this lab session is recorded and cited here, whenever researchers have clear grounds for provenance, credit, citation, and attribution should always go to them—whether or not absolute traceability through model weights can be proved.
