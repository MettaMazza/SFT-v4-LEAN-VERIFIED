#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
exe="$root/.lake/build/applications/protein/protein"
if [ ! -x "$exe" ]; then python3 "$root/tools/build_fold_protein.py"; fi
mkdir -p "$root/applications/fold_protein"
exec "$exe" "${SFT_PROTEIN_SOURCE:-$root/reference/applications/protein-lattice-c82cca4}" "${1:-$root/applications/fold_protein/recreated.pdb}"
