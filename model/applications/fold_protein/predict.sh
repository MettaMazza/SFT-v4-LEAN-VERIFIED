#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
exe="$root/.lake/build/applications/protein/predict_protein"
if [ ! -x "$exe" ]; then python3 "$root/tools/build_fold_protein.py" --predictor; fi
exec "$exe" "$@"
