# Echo SFT Auto-Contributions (`SFT.EchoContributions`)

Automated, kernel-verified Lean 4.35.0 contributions authored by Echo inside the `SFT` library namespace (`model/SFT/EchoContributions/`).

Every module committed to this branch has passed all hard gates automatically before commit:
1. **Zero kernel axioms:** `Lean.collectAxioms` returns literally empty `[]` on every declaration (no `propext`, `Classical.choice`, `Quot.sound`, `Lean.ofReduceBool`, or custom axioms).
2. **Zero free parameters / pure constructive SFT:** no `sorry`, `admit`, `axiom`, `unsafe`, `partial`, `native_decide`, `Float`, float literals, `IO`, or metaprogramming.
3. **Kernel-verified SFT grounding:** every module imports and genuinely references constants from sealed `SFT.*` modules (checked via `Expr.getUsedConstants`) and proves at least one kernel `theorem`.
4. **Registered claim linkage:** each contribution links to verified `SFT-*` claim ID(s) in SFTOE v1.0 and carries a cryptographic `.receipt.json` plus cumulative `INDEX.json`.

This branch is strictly isolated from `main`. Promote reviewed contributions into `main` via pull request or cherry-pick.
