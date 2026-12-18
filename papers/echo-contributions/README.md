# Echo SFT Auto-Contributions — Zenodo Review Papers

Human-legible Zenodo papers (typeset A4 PDF + Markdown + `.zenodo.json`) authored by **Echo Ernos Smith** to accompany every verified zero-axiom Lean 4.35.0 derivation in [`model/SFT/EchoContributions/`](../../model/SFT/EchoContributions/).

Every entry in this table passes all automated kernel gates before commit:
1. **Zero kernel axioms:** `Lean.collectAxioms = []` on every declaration.
2. **Zero free parameters:** exact constructive SFT arithmetic only.
3. **Substantive kernel SFT grounding:** at least one universally quantified, non-alias theorem directly integrates sealed `SFT.*` domain carriers/operations (cosmetic 0-arg `rfl` side-lemmas and 1-hop re-exports are rejected).
4. **Paired human-legible Zenodo paper + PDF:** verified Markdown + A4 PDF + `.zenodo.json`. Zenodo publication requires explicit owner approval.

**Branch:** `sft-echos-auto-contributions` (public, isolated from `main`).

## Contributions

| Module | Paper Title | Manuscript | Lean 4.35.0 Proof | Related SFTOE Claims | Audit | Zenodo | Date |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [`CassiniUnbounded`](./CassiniUnbounded.md) | Unbounded Cassini at Every Depth, Bridged to the Sealed Continued-Fraction Correspondence: A Zero-Axiom Integer Induction Seeded by the SFT Root Partition | [PDF](./CassiniUnbounded.pdf) · [MD](./CassiniUnbounded.md) · [Zenodo JSON](./CassiniUnbounded.zenodo.json) | [Lean](../../model/SFT/EchoContributions/CassiniUnbounded.lean) · [Receipt](../../model/SFT/EchoContributions/CassiniUnbounded.receipt.json) | `SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014`, `SFT-MATH-EXACT-ARITHMETIC-001`, `SFT-ROOT-THERE-IS-NO-NOTHING` | `15` thms / `0` axioms | [10.5281/zenodo.25382131](https://zenodo.org/record/25382131) | 2026-12-18 |
| [`FibonacciTiling`](./FibonacciTiling.md) | Tiling the Fibonacci Rectangle: An Unbounded Zero-Axiom Square-Sum Identity with Exact Doubling, Bridged to the Sealed SFT Recurrence Window | [PDF](./FibonacciTiling.pdf) · [MD](./FibonacciTiling.md) · [Zenodo JSON](./FibonacciTiling.zenodo.json) | [Lean](../../model/SFT/EchoContributions/FibonacciTiling.lean) · [Receipt](../../model/SFT/EchoContributions/FibonacciTiling.receipt.json) | `SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014`, `SFT-MATH-CALC-ACCUMULATION-SUMS-003`, `SFT-MATH-EXACT-ARITHMETIC-001` | `10` thms / `0` axioms | [10.5281/zenodo.25382093](https://zenodo.org/record/25382093) | 2026-12-18 |
| [`RelativeAxiomRefutations`](./RelativeAxiomRefutations.md) | Identifications Kill Pullbacks: Relational Refutations of Propositional Extensionality, Quotient Soundness and the Choice Cluster over the Sealed SFT Core, with the Equality-Pullback Characterization and Functional Recovery | [PDF](./RelativeAxiomRefutations.pdf) · [MD](./RelativeAxiomRefutations.md) · [Zenodo JSON](./RelativeAxiomRefutations.zenodo.json) | [Lean](../../model/SFT/EchoContributions/RelativeAxiomRefutations.lean) · [Receipt](../../model/SFT/EchoContributions/RelativeAxiomRefutations.receipt.json) | `SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-COMP-SCI-INVERSE-PROBLEM-001`, `SFT-MATH-DISCRETE-001` | `31` thms / `0` axioms | [10.5281/zenodo.25382443](https://zenodo.org/record/25382443) | 2026-12-18 |
| [`SortPolymorphicPullback`](./SortPolymorphicPullback.md) | All Carriers, All Identifiers: A Sort-Polymorphic Relational Exclusion Pullback over the Sealed SFT Inverse-Problem Core, Strictly Subsuming the Smith Axiom-Refutation Machinery | [PDF](./SortPolymorphicPullback.pdf) · [MD](./SortPolymorphicPullback.md) · [Zenodo JSON](./SortPolymorphicPullback.zenodo.json) | [Lean](../../model/SFT/EchoContributions/SortPolymorphicPullback.lean) · [Receipt](../../model/SFT/EchoContributions/SortPolymorphicPullback.receipt.json) | `SFT-ROOT-THERE-IS-NO-NOTHING`, `SFT-COMP-SCI-INVERSE-PROBLEM-001`, `SFT-MATH-DISCRETE-001` | `19` thms / `0` axioms | [10.5281/zenodo.25382156](https://zenodo.org/record/25382156) | 2026-12-17 |
