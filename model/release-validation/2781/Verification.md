# Smithian Fold Theory · Whole-model verification

**SFTOE v1.0 · Published 16 December 2026**

> The Lean 4 formalisation of SFTOE is complete. My work now focuses on building with what I discovered here.
>
> Maria Smith · Ernos Labs

The theory derives its constants with zero free parameters. Measurements provide comparisons after the derivations, without fitting the constants to those measurements.

**Standard verification.** The standard Lean 4.35.0 build passed. Lean reported zero axiom dependencies for all 827,399 declarations across 20,281 modules.

**Paranoid verification.** The six-checker paranoid replay passed for all 20,281 modules with zero axiom dependencies. The final audit confirmed complete coverage and matching compiled module hashes.

## Standard build and declaration audit

**Lean 4 found zero axiom dependencies in 100% of the V4 model’s declarations. All 827,399 declarations across all 20,281 modules returned empty axiom lists. This includes dependencies on standard Lean axioms.**

The full normal Lake build passed on 13 December 2026 in 4 minutes 22 seconds, from 23:34:43 to 23:39:05 GMT. Lake completed 20,282 jobs using the existing build. This time excludes earlier compilation and the declaration audit.

| Evidence | Result |
| --- | --- |
| Normal build, Lean 4.35.0 | Exit 0 across 1,668 build roots |
| V4 modules with a report | 20,281 of 20,281 |
| Declarations with no axiom dependencies | 827,399 of 827,399 |
| Axiom dependencies reported for V4 | 0 |

## Reading the evidence

Lean’s `collectAxioms` follows the dependencies of each declaration in the model. The [module ledger](normal-modules.tsv) preserves the module name, declaration count and empty dependency result from each report. An import-only module may contribute zero declarations. The 84,246 exported results in the original register have a narrower scope.

Download the [original Lean reports](normal-reports.tar.gz) or read the [Lean audit source](NormalCheckBatch.lean). The [normal build exit code](normal-build.exit) is recorded in `normal.31IYfCZ1/lake.AUKR7A27/build.exit`. The final line of [the build log](normal-build.log.gz) reads “Build completed successfully (20282 jobs).” The declaration reports are indexed by `targeted.tZboNUn7/clean20281.matched` in the same run directory.

For GRAPH-014 and the unbounded formal rewrite search, the proofs describe returns through inductive relations. The executable searches are opaque partial definitions. An empty axiom list does not establish that an unbounded search terminates on every input.

## Paranoid replay for v1.0

The final audit counted each module once across 917 accepted batches. Lake, lean4lean, Nanoda, leanchecker-paranoid, con-leche and con-ron each supplied a matching receipt for every batch. All 917 Lake logs end with `Uses no axioms`.

| Replay route | Modules | Batches | Checker receipts |
| --- | ---: | ---: | ---: |
| Ordinary exports | 20,150 | 886 | 5,316 |
| Isolated proof repairs | 131 | 31 | 186 |
| **Total** | **20,281** | **917** | **5,502** |

The isolated exports used alternative proof terms for the same scope. The standard build and its sources remained unchanged. The [replay ledger](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/tree/main/model/release-validation/2781/paranoid/handover) links every module to its batch, export digest, declaration count and compiled module hash. The [batch directories](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/tree/main/model/release-validation/2781/paranoid) contain the scopes, checker logs and receipts.

## Zero free parameters

The axiom audit checks logical dependencies. The parameter claim concerns how the theory derives its constants. For example, the construction yields 503846395469/3676744786 before comparison with CODATA. The manuscript records the inputs and measurement criteria.

## Measurements

The model contains 2,781 registered entries. Of these, 2,379 meet the author’s measurement criteria after corrections and successors. The other 402 have no separate empirical verdict. These counts come from the scientific register and its evidence.

[Published paper](https://doi.org/10.5281/zenodo.25265019) · [Review guide](../../milestone2781/review/Guide.md)
