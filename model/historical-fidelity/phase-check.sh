#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:../.lake/build/lib/lean"
shasum -a 256 -c phase-sources.sha256
python3 slot.py -o "$tmp/HostIdentity.olean" HostIdentity.lean >"$tmp/host"
python3 slot.py -o "$tmp/Phase.olean" Phase.lean >"$tmp/phase"
for t in phases residual periods contact cancellation preserved signalTable coprimeRepeat; do
 grep -Fx "'HistoricalPhase.$t' does not depend on any axioms" "$tmp/phase"
done
python3 slot.py --run Network.lean >"$tmp/network"
python3 slot.py --run Temporal.lean >"$tmp/temporal"
for t in forcing oddPreimage rejoin pastBarrier steeringReturn steeringCount steeringForAll; do
 grep -Fx "'Temporal.$t' does not depend on any axioms" "$tmp/temporal"
done
python3 slot.py --run RationalCheck.lean >"$tmp/rational"
for n in phase network temporal rational; do cmp "$tmp/$n" "$n.log"; done
python3 phase_compare.py
shasum -a 256 Phase.lean Network.lean Temporal.lean RationalCheck.lean phase.log network.log temporal.log rational.log phase_compare.py phase-comparison.json >phase.sha256
