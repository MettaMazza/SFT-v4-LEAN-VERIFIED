# FloatText isolated repair

The unchanged December 13 source, trace and compiled module are checked against the normal receipt by python3 -B verify.py. Run from this directory with the original Lean 4.35.0 toolchain. The original strict export in ../0017aFloat remains untouched. This directory is outside the numeric strict count.

Repair.lean proves the bounds for termination of bitwise recursion, bitwise OR and left shift. The original library environment still contains its old proofs. The isolated exporter supplies new proofs for the same three theorem types. It also unfolds Nat.lor once in Nat.instOrOp because con-leche rejected the primitive spelling. Check.lean verifies that expansion by reflexivity. No checker was changed. Lake uses the external macOS sandbox in stage.zsh, which disables writes outside the batch and denies network access.

* Export.lean produced trial3 using the standard noninternal roots plus dependencies. All 17 exported FloatText declarations match.
* ExportSafe.lean produced safe19 with all 19 safe declarations unchanged.
* ExportAll.lean produced all21. Nanoda rejects the partial compiler helpers. This diagnostic is excluded.
* ExportTotal.lean produced total21. Only the two compiler-generated _unsafe_rec entries for trimCoefficient and shortestCoefficient are replaced with references to the original safe total functions of identical type. This does not certify the original partial bodies.

Each successful directory retains its own model.ndjson, six binary and export hash receipts, logs and accepted digest. Verify.lean compares the three exports against the compiled FloatText declarations after the exporter's metadata and let normalization. Results are in verify.log. Count this as one isolated module only. Keep these receipts separate from the unmodified strict run. Do not rerun prepare.py, which was an intermediate experiment.
