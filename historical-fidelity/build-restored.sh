#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
mkdir -p "$out/SFT/Historical"
for dir in "$PWD"/.lake/build/lib/lean/SFT/*/; do test "$(basename "$dir")" = Historical || ln -s "$dir" "$out/SFT/"; done
export LEAN_PATH="$out:.lake/build/lib/lean"
for name in LoopReturn LoopBound PhysicsReturn HostIdentity Retrieval Coupling Nested Phase Temporal Vacuum Correspondence Prediction Conduit TransientLoop Gates GateTables Derivation Approximation Intervals Search Generated Bidirectional DarkSectors Market DrawData Draws Frontier Wright Collapse NumberProblems Tape Relations; do
 f=SFT/Historical/$name
 python3 historical-fidelity/slot.py -o "$out/$f.olean" "$f.lean"
done
python3 historical-fidelity/slot.py -o "$out/SFT/Historical.olean" SFT/Historical.lean
python3 historical-fidelity/slot.py historical-fidelity/RestoredAudit.lean >"$out/audit"
test "$(grep -c 'does not depend on any axioms$' "$out/audit")" = "$(grep -c '^#print axioms ' historical-fidelity/RestoredAudit.lean)"
cp "$out/audit" historical-fidelity/restored.log
python3 historical-fidelity/slot.py --run historical-fidelity/CircleProgram.lean >"$out/circle"
cmp "$out/circle" historical-fidelity/circle.log
python3 historical-fidelity/slot.py --run historical-fidelity/GateTablesProgram.lean >"$out/tables"
cmp "$out/tables" historical-fidelity/gate-tables.log
sh historical-fidelity/generated-check.sh
python3 historical-fidelity/slot.py --run historical-fidelity/DarkProgram.lean >"$out/dark"
cmp "$out/dark" historical-fidelity/dark.log
python3 historical-fidelity/slot.py --run historical-fidelity/MarketProgram.lean >"$out/market"
cmp "$out/market" historical-fidelity/market.log
python3 historical-fidelity/draw-data.py
python3 historical-fidelity/slot.py --run historical-fidelity/DrawProgram.lean >"$out/draws"
cmp "$out/draws" historical-fidelity/draws.log
python3 historical-fidelity/slot.py --run historical-fidelity/FrontierProgram.lean
python3 historical-fidelity/slot.py --run historical-fidelity/WrightProgram.lean >"$out/wright"
cmp "$out/wright" historical-fidelity/wright.log
python3 historical-fidelity/slot.py --run historical-fidelity/NumberProgram.lean >"$out/numbers"
cmp "$out/numbers" historical-fidelity/numbers.log
python3 historical-fidelity/slot.py --run historical-fidelity/TapeProgram.lean >"$out/tape"
cmp "$out/tape" historical-fidelity/tape.log
python3 historical-fidelity/slot.py --run historical-fidelity/RelationsProgram.lean >"$out/relations"
cmp "$out/relations" historical-fidelity/relations.log
python3 historical-fidelity/slot.py historical-fidelity/return/PhysicsAudit.lean >"$out/physics"
cmp "$out/physics" historical-fidelity/return/physics-axioms.log
python3 historical-fidelity/restore-index.py
python3 - <<'PY'
from pathlib import Path as P
import hashlib,json
for row in json.loads(P("historical-fidelity/recovered-imports.json").read_text()):
 assert hashlib.sha256(P(row["path"]).read_bytes()).hexdigest()==row["sha256"],row["path"]
expected=P('historical-fidelity/RestoredAudit.lean').read_text().splitlines()[1:]
assert len(set(expected))==len(expected)
assert set(expected)<=set(P('Audit.lean').read_text().splitlines())
assert 'import SFT.Historical' in P('SFT.lean').read_text().splitlines()
actual=P('historical-fidelity/restored.log').read_text().splitlines()
assert actual==["'"+x.split()[-1]+"' does not depend on any axioms" for x in expected]
print(len(actual),'distinct declarations verified')
PY
shasum -a 256 SFT/Historical.lean SFT/Historical/*.lean historical-fidelity/RestoredAudit.lean historical-fidelity/restored.log historical-fidelity/CircleProgram.lean historical-fidelity/circle.log historical-fidelity/DerivationProgram.lean historical-fidelity/derivations.log historical-fidelity/GateProgram.lean historical-fidelity/ast_events.py historical-fidelity/generated-check.sh historical-fidelity/ReadGenerated.lean historical-fidelity/encoded_events.py historical-fidelity/DarkProgram.lean historical-fidelity/dark.log historical-fidelity/MarketProgram.lean historical-fidelity/market.log historical-fidelity/DrawProgram.lean historical-fidelity/draw-data.py historical-fidelity/draws.log historical-fidelity/FrontierProgram.lean historical-fidelity/InventoryProgram.lean historical-fidelity/unclaimed-orbits.csv historical-fidelity/WrightProgram.lean historical-fidelity/wright.log historical-fidelity/recovered-imports.json historical-fidelity/NumberProgram.lean historical-fidelity/numbers.log historical-fidelity/TapeProgram.lean historical-fidelity/tape.log historical-fidelity/restoration.json historical-fidelity/Restored.html historical-fidelity/RelationsProgram.lean historical-fidelity/relations.log historical-fidelity/slot.py historical-fidelity/GateTablesProgram.lean historical-fidelity/gate-tables.log historical-fidelity/inventory-check.sh >historical-fidelity/restored.sha256
