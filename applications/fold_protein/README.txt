Fold protein — original native Lean applications and retained successful construction

applications/fold_protein/run.sh [output.pdb]
  Recreate the successful 76-state target-assisted ubiquitin path on the original 576-state lattice. The 228-atom PDB is byte-identical to the original receipt and both metrics meet its original tolerance.

applications/fold_protein/predict.sh SEQUENCE [EXPERIMENTAL.pdb] OUTPUT.pdb
  Original predictor CLI. Without an experimental file, run secondary-structure smoothing and two greedy loop-packing sweeps. With an experimental file, run the original nine-state simulated-annealing optimizer, including its full cooling schedule and acceptance behavior. This separate source path does not replace the successful 576-state retained construction.

applications/fold_protein/score.sh GENERATED.pdb TARGET.pdb
  Original whole-structure Kabsch TM-score CLI.

Build: python3 tools/build_fold_protein.py [--predictor | --scorer | --checks]
Validation: python3 tools/validate_fold_protein.py --build --full
  Runs native Lean only, checks the original source/data hashes, reproduces the successful PDB/metrics, executes 23 additional fixtures and runs the complete 1,015,750-proposal annealing schedule on a five-residue fixture. The archived run took 39.67 seconds and about 38 MB RSS.

Preserved source, configurations and records: reference/applications/protein-lattice-c82cca4. Exact function mapping and actual host-library axiom dependencies: SOURCE_CORRESPONDENCE.json and verification/APPLICATION_PROTEIN1641/1643. Partial executable loops do not claim universal termination proofs. No original Python program or old engine is executed by these commands.
