Receipt-bound Fold protein recreation

Run applications/fold_protein/run.sh [output.pdb]. Build tools/build_fold_protein.py. Validate preserved source hashes and native replay with tools/validate_fold_protein.py --build.

This reproduces the successful target-assisted 76-state ubiquitin path on the original 576-state lattice. It generates 228 backbone atoms, writes the exact preserved PDB bytes and evaluates the original whole-structure Kabsch TM-score and C-alpha distance RMSD. Preserved target, path, configurations and source files are under reference/applications/protein-lattice-c82cca4. The original programs are never executed by these commands.

The separate nine-state empirical optimizer and blind release are not substituted for this receipt-bound successful construction. See SOURCE_CORRESPONDENCE.json and verification/APPLICATION_PROTEIN1641 for numerical dependencies, native checks and receipt comparison.
