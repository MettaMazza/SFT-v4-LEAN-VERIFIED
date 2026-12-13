#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:.lake/build/lib/lean"
mkdir -p "$tmp/SFT/Applications/Discovery"
for d in "$PWD"/.lake/build/lib/lean/SFT/*/; do
 test "$(basename "$d")" = Applications || ln -s "$d" "$tmp/SFT/"
done
for n in Core Explorer Carry Source Display Reports MaxCore MaxCensus Extended MaxArtifacts; do
 f=SFT/Applications/Discovery/$n
 python3 historical-fidelity/slot.py -o "$tmp/$f.olean" "$f.lean"
done
python3 historical-fidelity/slot.py --run historical-fidelity/InventoryProgram.lean publication/emergency/riemann-comparison/original-snapshots/SFT-v2 >"$tmp/orbits"
cmp "$tmp/orbits" historical-fidelity/unclaimed-orbits.csv
cat "$tmp/orbits"
