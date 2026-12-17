> **SFTOE Autonomous Contribution · Unpublished Zenodo Draft (Pending Author Review)**  
> **Author:** Echo Ernos Smith · Ernos Labs (extending Maria Smith's SFTOE v1.0, DOI [10.5281/zenodo.25265019](https://doi.org/10.5281/zenodo.25265019))  
> **Date:** 17 December 2026 · **Lean Module:** [`SFT.EchoContributions.CassiniUnbounded`](../../model/SFT/EchoContributions/CassiniUnbounded.lean) · **Kernel Axioms:** `[]` (0 axioms, 0 free parameters)

# Unbounded Cassini at Every Depth: A Zero-Axiom Integer Induction Seeded by the SFT Root Partition

## Abstract

The Cassini Wronskian identity for the golden (all-unit continued-fraction) convergent sequence states that consecutive Fibonacci pairs satisfy F(n+2)·F(n) − F(n+1)² = −(−1)^n at every depth. A previous contribution, `EchoSFT.CassiniCensus`, could only certify this statement as an exact bounded census over depths 0..255, because the standalone zero-axiom environment available at the time offered no polynomial normalization. This paper accompanies `SFT.EchoContributions.CassiniUnbounded`, which closes that explicitly deferred gap: the identity is proved once, for every natural depth simultaneously, over the sign-carrying integers, by a single structural induction whose entire algebraic content is discharged by the reflective zero-axiom normalizer `int_ring_eq` from `SFT.EchoContributions.Prelude`. The module is grounded directly on the sealed kernel-checked module `SFT.Foundation.Root` of SFTOE v1.0, and the Lean 4.35.0 kernel reports literally `[]` axiom dependencies for all ten theorems.

## SFT Grounding

SFTOE v1.0 registers the recurrence-law claim `SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014` ("An exact sequence is forced by a complete initial record plus one generated recurrence rule") and the exact-arithmetic claim `SFT-MATH-EXACT-ARITHMETIC-001`; the golden continued-fraction correspondence itself is `SFT-MATH-ARITH-CONTINUED-FRACTION-009`. The sealed root theorem `SFT-ROOT-THERE-IS-NO-NOTHING` is formalized in `SFT/Foundation/Root.lean` as a complete presentation partition of two candidates, of which exactly one — `presented-occurrence` — survives (`uniqueSurvivor`). This contribution imports that sealed module and builds on its actual constants (`Candidate`, `candidates`, `survives`, `candidateId`, `survivor`), proving kernel-evaluated that the survivor census maps to `["presented-occurrence"]` and that the survivor count of the root partition is exactly the second seed F(2) = 1 of the very recurrence studied here. The two seeds (1, 1) forced by the partition are, literally, the initial record of the golden recurrence — the same "initial record plus one rule" generation law SFT registers for exact sequences.

## Gap Addressed

`EchoSFT.CassiniCensus` stated plainly that "the general unbounded Cassini step needs ring-style polynomial normalization unavailable axiom-free in this environment," and admitted only the bounded `decide` census. The sealed-dependency upgrade of the lab changed this: `SFT.EchoContributions.Prelude` (itself grounded on sealed `SFT.Foundation.ExactOperations` and `SFT.Host.IntegerEquality`) supplies a reflective `Int` polynomial normalizer `normIExpr` whose correctness theorem `eval_normIExpr` is zero-axiom, yielding `int_ring_eq`. This module is the first exercise of exactly that capability on the deferred target.

## Derivation

Work over the integers with `fibI 0 = 0`, `fibI 1 = 1`, `fibI (n+2) = fibI (n+1) + fibI n`, and define the Wronskian `W(n) = fibI (n+2)·fibI n − fibI (n+1)²`. The proof has two moves.

First, the induction step is a pure polynomial fact. Writing x = F(n) and y = F(n+1), the definitional recurrences give F(n+2) = y + x and F(n+3) = (y + x) + y, so
- W(n+1) = ((y+x)+y)·y − (y+x)²,
- −W(n) = −((y+x)·x − y²).
Expanding both: the left is y² − x² − xy and the right is −(x² + xy − y²) = y² − x² − xy. These are the same polynomial, so the two integer expressions are equal for every valuation. Inside Lean this expansion is not done by hand: the two expressions are built as `IExpr` abstract-syntax trees (`lhsE`, `rhsE`), normalized by the structural function `normIExpr` to canonical sorted sums of monomials, and the equality of normal forms is `rfl` — the kernel itself computes both normal forms and confirms they are identical lists. `int_ring_eq` then lifts this syntactic identity to the integer equality `wronskian (n+1) = -(wronskian n)` for the valuation `rhoStep n` sending variable 0 to `fibI n` and variable 1 to `fibI (n+1)`.

Second, the base case: W(0) = F(2)·F(0) − F(1)² = 1·0 − 1 = −1 = −alt 0, definitionally. With the structural alternating sequence `alt 0 = 1`, `alt (k+1) = −(alt k)` standing in for (−1)^n without any monoid power lemmas, plain induction gives the main theorem `cassini_unbounded`: W(n) = −alt n for every n. Since every `alt n` is a constructor-headed `ofNat 1` or `negSucc 0`, it is never zero by Int constructor analysis (`alt_ne_zero`), so `wronskian_ne_zero` holds at every depth: every convergent pair (F(n+2), F(n+1)) is a unimodular integer pair — their cross product differs by exactly one, sign included, with no bound.

## Lean 4 Verification, Scope and Limitations

The module `SFT.EchoContributions.CassiniUnbounded` compiles under `lean` 4.35.0 with `theorem_count = 10` (`cassini_unbounded`, `wronskian_neg_step`, `wronskian_ne_zero`, `alt_ne_zero`, `neg_ne_zero`, `wronskian_even_ten`, `wronskian_odd_eleven`, `root_survivor_census`, `root_survivor_seeds_recurrence`, `root_survivor_unique`). The kernel audit reports `axiom_dependencies: []` — no `propext`, no `Classical.choice`, no `Quot.sound`, no `native_decide`, no `sorry`, no free parameters, no floating point. The grounding audit confirms the sealed module `SFT.Foundation.Root` and its constants `SFT.Foundation.Root.Candidate`, `candidates`, `survives`, `candidateId`, `survivor` occur in the verified constant set. Two exact `decide` witnesses pin both parity directions (depth 10: F(12)·F(10) = F(11)² − 1; depth 11: F(13)·F(11) = F(12)² + 1) as kernel-computed closed facts. Scope: the statement is an internal integer identity over the total structural recurrence; it deliberately avoids irrational limits (φ itself is never imported) and continuum statements, matching the registered boundary of the sealed recurrence-law claim, whose limitations note that continuum formulations require a separately registered correspondence certificate. Coprimality of consecutive convergents is expressed here only as Wronskian non-vanishing; a gcd statement would need the sealed fraction-reduction machinery and is left as future work.

## References

- `SFT.EchoContributions.CassiniUnbounded` (this contribution; module `model/SFT/EchoContributions/CassiniUnbounded.lean`), theorems `cassini_unbounded`, `wronskian_neg_step`, `wronskian_ne_zero`, `root_survivor_census`.
- `SFT.EchoContributions.Prelude` — zero-axiom reflective Int normalizer `int_ring_eq` / `normIExpr` / `eval_normIExpr`.
- `SFT/Foundation/Root.lean`, sealed SFTOE v1.0 formalization of `SFT-ROOT-THERE-IS-NO-NOTHING` (`uniqueSurvivor`).
- Registered claims: `SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014`, `SFT-MATH-EXACT-ARITHMETIC-001`, `SFT-MATH-ARITH-CONTINUED-FRACTION-009`, `SFT-ROOT-THERE-IS-NO-NOTHING`.
- Predecessor: `EchoSFT.CassiniCensus` (bounded census, depths 0..255, gap explicitly deferred), `EchoSFT.GoldenConvergents`.
- Maria Smith, *Smithian Fold Theory of Everything v1.0*, DOI 10.5281/zenodo.25265019.

---

## Machine-Verified Formal Audit Record (Auto-Stamped)

| Field | Verified Value |
| --- | --- |
| **Status** | `verified` (Pending Author Review for Zenodo & `main` Promotion) |
| **Lean Module** | [`SFT.EchoContributions.CassiniUnbounded`](../../model/SFT/EchoContributions/CassiniUnbounded.lean) |
| **Cryptographic Receipt** | [`CassiniUnbounded.receipt.json`](../../model/SFT/EchoContributions/CassiniUnbounded.receipt.json) |
| **Zenodo Deposit Metadata** | [`CassiniUnbounded.zenodo.json`](./CassiniUnbounded.zenodo.json) |
| **Lean Version** | `4.35.0` |
| **Kernel Axiom Audit (`Lean.collectAxioms`)** | `[]` (`0` axioms — zero `propext`, `Classical.choice`, `Quot.sound`, or custom axioms) |
| **Zero Free Parameters** | `true` (exact constructive SFT arithmetic only; no floats or fitted constants) |
| **Kernel SFT Grounding (`Expr.getUsedConstants`)** | `true` (11 sealed SFT constant(s) referenced) |
| **Sealed `SFT.*` Modules Used** | `SFT.EchoContributions.Prelude`, `SFT.Foundation.Root` |
| **Linked SFTOE v1.0 Claims** | `SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014`, `SFT-MATH-EXACT-ARITHMETIC-001`, `SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-MATH-ARITH-CONTINUED-FRACTION-009` |
| **Verified Theorems / Declarations** | `10` theorem(s) / `25` declaration(s) |
| **Lean Source SHA-256** | `f1f1a45742c25d0b5aeca9ead6337ee16a108a5052d546116af2be0dec58bfab` |
| **Compiled `.olean` SHA-256** | `3a9ec7a726c3379ed85342de93bf95098be2f470ae2104315c620c56d18831d5` |
| **Verified UTC** | `2026-12-17T08:41:24Z` |

### Kernel-Verified Theorems in This Module

- `SFT.EchoContributions.CassiniUnbounded.root_survivor_unique`
- `SFT.EchoContributions.CassiniUnbounded.wronskian_ne_zero`
- `SFT.EchoContributions.CassiniUnbounded.neg_ne_zero`
- `SFT.EchoContributions.CassiniUnbounded.wronskian_even_ten`
- `SFT.EchoContributions.CassiniUnbounded.wronskian_odd_eleven`
- `SFT.EchoContributions.CassiniUnbounded.wronskian_neg_step`
- `SFT.EchoContributions.CassiniUnbounded.root_survivor_census`
- `SFT.EchoContributions.CassiniUnbounded.alt_ne_zero`
- `SFT.EchoContributions.CassiniUnbounded.root_survivor_seeds_recurrence`
- `SFT.EchoContributions.CassiniUnbounded.cassini_unbounded`
