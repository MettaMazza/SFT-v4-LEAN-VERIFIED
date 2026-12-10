#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
LEAN_PATH=../.lake/build/lib/lean python3 slot.py HostIdentity.lean >"$tmp" 2>&1 || { cat "$tmp"; exit 1; }
for theorem in hosts disjoint invariant reachesOneExactly fiveEndpoints permanent; do
 grep -Fx "'HistoricalFidelity.$theorem' does not depend on any axioms" "$tmp"
done
cp "$tmp" host.log
LEAN_PATH=../.lake/build/lib/lean python3 slot.py Retrieval.lean >"$tmp" 2>&1 || { cat "$tmp"; exit 1; }
for theorem in retrieve collision wrongAtOne archivedExample recover threeRoundTrips; do
 grep -Fx "'HistoricalRetrieval.$theorem' does not depend on any axioms" "$tmp"
done
cp "$tmp" retrieval.log
LEAN_PATH=../.lake/build/lib/lean python3 slot.py Coupling.lean >"$tmp" 2>&1 || { cat "$tmp"; exit 1; }
for theorem in stabilize exampleBridge injective mediators stabilizationExamples bandwidth; do
 grep -Fx "'HistoricalCoupling.$theorem' does not depend on any axioms" "$tmp" || { cat "$tmp"; exit 1; }
done
cp "$tmp" coupling.log
LEAN_PATH=../.lake/build/lib/lean python3 slot.py --run Census.lean >"$tmp" 2>&1 || { cat "$tmp"; exit 1; }
cmp census.log "$tmp"
LEAN_PATH=../.lake/build/lib/lean python3 slot.py --run Cycles.lean >"$tmp" 2>&1 || { cat "$tmp"; exit 1; }
cmp cycles.log "$tmp"
shasum -a 256 -c numerical-sources.sha256 retrieval-sources.sha256
LEAN_PATH=../.lake/build/lib/lean python3 slot.py Nested.lean >"$tmp" 2>&1 || { cat "$tmp"; exit 1; }
for theorem in exactGap limitHalf returnsToHalf; do
 grep -Fx "'HistoricalNested.$theorem' does not depend on any axioms" "$tmp" || { cat "$tmp"; exit 1; }
done
cp "$tmp" nested.log
shasum -a 256 HostIdentity.lean Retrieval.lean Coupling.lean Nested.lean Census.lean Cycles.lean host.log retrieval.log coupling.log nested.log census.log cycles.log > proof.sha256
