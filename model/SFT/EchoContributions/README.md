# Echo SFT Auto-Contributions (`SFT.EchoContributions`)

Automated, kernel-verified Lean 4.35.0 contributions authored by Echo inside the `SFT` library namespace (`model/SFT/EchoContributions/`), each paired with a human-legible Zenodo review paper & typeset PDF in [`papers/echo-contributions/`](../../../papers/echo-contributions/).

Every module committed to this branch has passed all hard gates automatically before commit:
1. **Zero kernel axioms:** `Lean.collectAxioms = []` on every declaration (no `propext`, `Classical.choice`, `Quot.sound`, `Lean.ofReduceBool`, or custom axioms).
2. **Zero free parameters / pure constructive SFT:** no `sorry`, `admit`, `axiom`, `unsafe`, `partial`, `native_decide`, `Float`, float literals, `IO`, or metaprogramming.
3. **Substantive kernel SFT grounding:** at least one parameterized, non-alias theorem genuinely references sealed `SFT.*` domain carriers/operations (not unused imports, 0-arg `rfl` side-lemmas, `Prelude`-only proofs, or 1-hop re-exports).
4. **Registered claim linkage + domain coherence:** linked to verified `SFT-*` claim ID(s) in SFTOE v1.0; domain claims require domain `SFT.*` module grounding beyond `SFT.Foundation.Root`.
5. **Accompanying human-legible Zenodo paper + A4 PDF:** paired with `papers/echo-contributions/<Name>.md`, `<Name>.pdf`, and `<Name>.zenodo.json`. Publishing to Zenodo requires explicit owner permission.

This branch is strictly isolated from `main`.
