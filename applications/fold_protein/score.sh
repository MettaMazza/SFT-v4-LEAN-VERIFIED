#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
exe="$root/.lake/build/applications/protein/score_protein"
if [ ! -x "$exe" ]; then python3 "$root/tools/build_fold_protein.py" --scorer; fi
exec "$exe" "$@"
