#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
export LEAN_PATH="${LEAN_PATH:-.lake/build/lib/lean}"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
python3 historical-fidelity/slot.py --run historical-fidelity/DerivationProgram.lean "$d/source" >"$d/results"
cmp "$d/results" historical-fidelity/derivations.log
test "$(grep -c '^def derived_proof' "$d/source")" = 43
check() {
 python3 historical-fidelity/ast_events.py "$d/source" >"$d/events"
 python3 historical-fidelity/slot.py --run historical-fidelity/GateProgram.lean "$d/events" "$1" "$2"
}
check generated.py true
python3 historical-fidelity/encoded_events.py "$d/source" >"$d/ops"
python3 historical-fidelity/slot.py --run historical-fidelity/ReadGenerated.lean "$d/ops"
awk '$0=="load ONE" && !changed {print "number 1"; print "number 2"; print "call Fraction 2"; changed=1; next} {print}' "$d/ops" >"$d/changed"
if python3 historical-fidelity/slot.py --run historical-fidelity/ReadGenerated.lean "$d/changed" >"$d/error" 2>&1; then exit 1; fi
grep -q 'generated values differ' "$d/error"
printf 'x = False\ny = 10\n' >"$d/source"
check generated.py true
printf 'x = -1\n' >"$d/source"
check generated.py false
check core.py true
printf 'x = 0.0\n' >"$d/source"
check core.py false
printf 'from math.tools import f\n' >"$d/source"
check generated.py false
printf 'obj.fold = 1\n' >"$d/source"
check generated.py false
printf 'obj.eval(x)\n' >"$d/source"
check proof.py false
printf 'def (\n' >"$d/source"
if python3 historical-fidelity/ast_events.py "$d/source" >"$d/events" 2>"$d/error"; then exit 1; fi
grep -q SyntaxError "$d/error"
