#!/bin/sh
set -eu
cd "$(dirname "$0")/../.."
d=historical-fidelity/adverse-review
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
export LEAN_PATH=.lake/build/lib/lean
pin=76f1b34e9e9682989adcbb088797b4ae4ce4fcf1
git -C ../ernos-labs-sft-platform show "$pin:experiments/external_sources/physics/snapshots/physics-grand-lock-empirical-reconciliation-record.json" >"$t/g"
python3 "$d/inspect_records.py"
for name in Check Compare Proton; do
 case $name in
 Check) set -- "$t/g";;
 Compare) set -- "$d/chronometers.txt";;
 Proton) set --;;
 esac
 python3 historical-fidelity/slot.py --run "$d/$name.lean" "$@" >"$t/$name"
 cmp "$t/$name" "$d/$(echo "$name" | tr A-Z a-z).log"
done
