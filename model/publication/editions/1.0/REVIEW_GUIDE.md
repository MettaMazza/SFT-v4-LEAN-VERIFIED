# Theory of Everything Proven in Lean 4 — Smithian Fold Theory

**SFTOE v1.0 · Published 16 December 2026**

> The Lean 4 formalisation of SFTOE is complete. My work now focuses on building with what I discovered here.
>
> Maria Smith · Ernos Labs

The theory derives its constants with zero free parameters. Measurements provide comparisons after the derivations, without fitting the constants to those measurements.

**Standard verification.** The standard Lean 4.35.0 build passed. Lean reported zero axiom dependencies for all 827,399 declarations across 20,281 modules.

**Paranoid verification.** The six-checker paranoid replay passed for all 20,281 modules with zero axiom dependencies. The final audit confirmed complete coverage and matching compiled module hashes.

[Verification record](../../../release-validation/2781/Verification.md) · [Module ledger](../../../release-validation/2781/normal-modules.tsv) · [Published paper](https://doi.org/10.5281/zenodo.25265019)

This edition presents the complete formalisation of Smithian Fold Theory in Lean 4. It brings together the V1 and V2 derivations and all 2,781 entries in the V3 register.

Maria Smith’s grand unifying theory derives mathematics and physical constants from first principles with zero free parameters. Starting from One, the Fold construction generates counts and exact ratios. Smith uses the same construction to connect electromagnetism, particle masses, cosmology and gravity. In the finite quantum-gravity model, quantum states and their gravitational source share a lattice. Lean 4 proves exact local conservation on that lattice.

The fine-structure constant illustrates how a derivation meets a measurement. The theory gives the inverse constant as the exact fraction 503846395469/3676744786, approximately 137.035999177181. The derivation uses no measured value of the constant as input. Its result falls inside the registered CODATA 2022 interval of 137.035999177 ± 0.000000021. [Fine-structure derivation and measurement](https://doi.org/10.5281/zenodo.24337250) · [Seven sectors from one construction](https://doi.org/10.5281/zenodo.24351373) · [Finite quantum gravity](https://doi.org/10.5281/zenodo.24351375)

After corrections and successor derivations, 2,379 empirical validations meet the author’s measurement criteria. The remaining 402 entries have no separate empirical verdict.

The last numbered entry appears in section 3042 on SFT-FOUNDATION-ONE-PURE-CONSCIOUSNESS-002. Find a derivation by its claim identifier in the [manuscript](ZENODO_PAPER_DRAFT.txt). The [coverage register](COVERAGE.json) records the formalisation status. The [work index](../../../milestone2781/review/work-index.json) covers the final tranche.

For positions 2,501–2,781, open the numbered JSON file in the [milestone directory](../../../milestone2781). Use the source identities, Lean declarations and evidence paths recorded there. For example, entry 2,781 has a [registration](../../../milestone2781/2781.json), a [lineage record](../../../milestone2781/review/2781-lineage.json) and a [source record](../../../milestone2781/review/2781-source.json). For an earlier position, consult its milestone package. The final cumulative archive includes the preceding package.

## Published source and historical manifests

Positions 2,757–2,768 have separate records for the published source and the earlier historical certificate. For the first such entry, compare the [manifest difference](../../../milestone2781/review/2757-manifest-difference.json) with the [published runtime record](../../../milestone2781/review/2757-published-runtime.json). A source binding identifies the inputs used. A successful end-to-end replay additionally requires an execution receipt.

## Counts and empirical outcomes

The [milestone totals](../../../milestone2781/review/final-milestone.json) record 1,487 fully reconstructed claims and 1,294 additional compiled translations. Results for an observed dataset depend on the observable, input, statistic and criterion specified by the source. The cumulative manuscript records the earthquake, rotation-speed, redshift-seam and cosmological comparisons and their successors. A Lean check establishes the formal statement with its hypotheses. Empirical verdicts also require the corresponding observations and test record.

## Reading the verification record

Download the [standard proof package](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/releases/download/v1.0/SFT-v1.0-standard.zip) for the audited Lean sources and declaration reports. The [paranoid proof package](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/releases/download/v1.0/SFT-v1.0-paranoid.zip) contains the independent replay evidence. Use these packages to reproduce v1.0, as the development branch includes later work.

1. Find the module in the standard package’s `verification/normal-modules.tsv`. The columns give its name, declaration count and axiom dependencies. An empty list `[]` means zero dependencies.
2. Look up the same name in the [replay ledger](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/tree/main/model/release-validation/2781/paranoid/handover). Each entry in `coverage.json` gives the batch ID, export SHA-256, declaration count and standard compiled module SHA-256.
3. Open the batch directory. Match the module and count in `scope`, then compare the export digest in `accepted` with the first field of each of the six `.ok` receipts. The last line of `lake.log` reads `Uses no axioms`.

For example, `SFT.Mathematics.CalculatorV3WitnessProof13` contributes two declarations. [Batch 0241aa](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/tree/main/model/release-validation/2781/paranoid/0241aa) contains its scope, checker logs and all six receipts.

For GRAPH-014 and the unbounded formal rewrite search, the proofs describe returns through inductive relations. The executable searches are opaque partial definitions. An empty axiom list does not establish that an unbounded search terminates on every input.

The checksums in `SHA256.json` and `RELEASE_INDEX.json` identify the original Zenodo files. The [archived guide](https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/blob/v1.0/model/publication/editions/1.0/REVIEW_GUIDE.md) retains its original checksum. This guide includes the completed replay results.
