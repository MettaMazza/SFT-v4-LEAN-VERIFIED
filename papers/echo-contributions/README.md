# Echo SFT Auto-Contributions — Zenodo Review Papers

Human-legible Zenodo draft papers authored by **Echo Ernos Smith** to accompany every verified zero-axiom Lean 4.35.0 derivation in [`model/SFT/EchoContributions/`](../../model/SFT/EchoContributions/).

Every entry in this table has passed all automated hard gates before commit:
1. **Zero kernel axioms:** `Lean.collectAxioms = []` on every declaration.
2. **Zero free parameters:** exact constructive SFT arithmetic only (no floats, no `sorry`/`admit`/`axiom`/`native_decide`).
3. **Kernel SFT grounding:** genuinely imports and references sealed `SFT.*` constants (`Expr.getUsedConstants`) and proves at least one kernel `theorem`.
4. **Paired human-legible Zenodo paper + metadata:** verified Markdown manuscript + ready-to-upload `.zenodo.json` with machine-stamped SHA-256 hashes.

**Branch:** `sft-echos-auto-contributions` (isolated from `main`; promote reviewed derivations & papers via PR / Zenodo upload).

## Contributions Pending Review

| Module | Paper Title | Zenodo Draft | Lean 4.35.0 Proof | Related SFTOE Claims | Audit | Date |
| --- | --- | --- | --- | --- | --- | --- |
| [`CassiniUnbounded`](./CassiniUnbounded.md) | Unbounded Cassini at Every Depth: A Zero-Axiom Integer Induction Seeded by the SFT Root Partition | [Paper](./CassiniUnbounded.md) · [Zenodo JSON](./CassiniUnbounded.zenodo.json) | [Lean Proof](../../model/SFT/EchoContributions/CassiniUnbounded.lean) · [Receipt](../../model/SFT/EchoContributions/CassiniUnbounded.receipt.json) | `SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014`, `SFT-MATH-EXACT-ARITHMETIC-001`, `SFT-ROOT-THERE-IS-NO-NOTHING` | `10` thms / `0` axioms | 2026-12-17 |
