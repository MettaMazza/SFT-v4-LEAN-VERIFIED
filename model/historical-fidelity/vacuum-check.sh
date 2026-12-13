#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:../.lake/build/lib/lean"
python3 provenance.py
python3 vocabulary.py
python3 readmission.py
python3 slot.py -o "$tmp/Vacuum.olean" Vacuum.lean >"$tmp/proofs"
for theorem in exactCycle combined directRepayment repeatExact boundary guards; do
 grep -Fx "'HistoricalVacuum.$theorem' does not depend on any axioms" "$tmp/proofs"
done
python3 slot.py -o "$tmp/FastHash.olean" FastHash.lean
python3 slot.py --run VacuumProgram.lean >"$tmp/rows"
python3 slot.py --run VacuumValidation.lean "$tmp/rows" >"$tmp/validation"
python3 compare_vacuum.py "$tmp/rows" "$tmp/validation"
cp "$tmp/proofs" vacuum-expanded.log
shasum -a 256 Vacuum.lean FastHash.lean VacuumProgram.lean VacuumValidation.lean vocabulary.py vocabulary.json provenance.py provenance.json readmission.py readmission.json compare_vacuum.py vacuum-comparison-expanded.json vacuum-expanded.log > vacuum-expanded.sha256
