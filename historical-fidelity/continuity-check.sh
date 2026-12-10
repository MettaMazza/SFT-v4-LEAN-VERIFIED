#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/SFT/Consciousness"
for d in "$PWD"/.lake/build/lib/lean/SFT/*/; do
 test "$(basename "$d")" = Consciousness || ln -s "$d" "$tmp/SFT/"
done
export LEAN_PATH="$tmp:.lake/build/lib/lean"
f=SFT/Consciousness/HistoricalContinuity
python3 historical-fidelity/slot.py -o "$tmp/$f.olean" "$f.lean"
python3 historical-fidelity/slot.py historical-fidelity/ContinuityAudit.lean >"$tmp/result"
cmp "$tmp/result" historical-fidelity/Continuity.axioms
