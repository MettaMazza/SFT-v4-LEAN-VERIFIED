#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
shasum -a 256 -c historical-fidelity/restored.sha256
for f in check phase-check vacuum-check build-restored continuity-check inventory-check; do
 sh "historical-fidelity/$f.sh"
done
shasum -a 256 -c historical-fidelity/restored.sha256
python3 historical-fidelity/restore-index.py
