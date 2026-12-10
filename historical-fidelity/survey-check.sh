#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
d=${1:?Pass a directory containing North.full.gz and South.full.gz from the SDSS DR12 combined galaxy catalogue}
shasum -a 256 -c historical-fidelity/seam-method.sha256
python3 historical-fidelity/survey-input.py "$d" >"$d/catalogues.json"
export LEAN_PATH=.lake/build/lib/lean
python3 historical-fidelity/slot.py --run historical-fidelity/SeamSurvey.lean "$d/redshifts.txt" >"$d/result.txt"
cat "$d/catalogues.json" "$d/result.txt"
