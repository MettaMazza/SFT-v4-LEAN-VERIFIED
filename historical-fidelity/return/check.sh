#!/bin/sh
set -eu
cd "$(dirname "$0")/../.."
d=historical-fidelity/return
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/SFT/Historical" "$tmp/SFT/Physics"
# Lean resolves a top-level namespace in one directory. Link unchanged
# dependencies into the temporary tree without replacing project objects.
python3 - "$tmp" <<'PY'
import sys,os,hashlib,json
from pathlib import Path as P
out=P(sys.argv[1]);root=P('.lake/build/lib/lean').resolve()
for sub in ['SFT','SFT/Historical','SFT/Physics']:
 for p in (root/sub).iterdir():
  if p.name.startswith('._') or p.stem in ['LoopReturn','LoopBound','RecurrenceRecords','PhysicsReturn','RestoredComparisons','HistoricalScale','HistoricalIntervals','MemoryRegister','RotationReturn','TemporalAccess','HistoricalCKM','HistoricalCKMChecks']:continue
  dest=out/sub/p.name
  if not dest.exists():dest.symlink_to(p)
b=P('historical-fidelity/return/market.csv').read_bytes()
assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==json.load(open('historical-fidelity/lineage/SFT-v1-audit.json'))['blobs']['secondary_investigation/market_tracking_log.csv']
PY
export LEAN_PATH="$tmp:.lake/build/lib/lean" SFT_SMALL_CHECK=1
run(){ python3 historical-fidelity/slot.py "$@"; }
for f in SFT/Historical/LoopReturn SFT/Historical/LoopBound SFT/Historical/RecurrenceRecords SFT/Historical/PhysicsReturn SFT/Physics/RestoredComparisons SFT/Physics/HistoricalScale SFT/Physics/HistoricalIntervals SFT/Historical/MemoryRegister SFT/Historical/RotationReturn SFT/Historical/TemporalAccess SFT/Physics/HistoricalCKM; do
 run -o "$tmp/$f.olean" "$f.lean"
done
run --run "$d/CKMReadings.lean" >"$tmp/ckm"
cat "$tmp/ckm"
run --run "$d/CKMControls.lean" >"$tmp/controls"
cat "$tmp/controls"
python3 -B "$d/selection.py" "$tmp/ckm"
python3 -B "$d/selection.py" --controls "$tmp/controls"
run -o "$tmp/SFT/Physics/HistoricalCKMChecks.olean" SFT/Physics/HistoricalCKMChecks.lean
for f in LoopAudit PhysicsAudit Audit RecordsAudit Scale IntervalsAudit HeliumAudit MemoryAudit RotationAudit AccessAudit CKMAudit; do
 run "$d/$f.lean" >"$tmp/$f"
 python3 - "$d/$f.lean" "$tmp/$f" <<'PY'
import sys,pathlib
a,b=map(pathlib.Path,sys.argv[1:])
expected=["'"+x.split()[-1]+"' does not depend on any axioms" for x in a.read_text().splitlines() if x.startswith('#print axioms ')]
assert expected and b.read_text().splitlines()==expected
if a.name!='HeliumAudit.lean':assert all('#print axioms '+x.split("'")[1] in pathlib.Path('Audit.lean').read_text() for x in expected)
print(len(expected),'clean declarations',a)
PY
done
run --run "$d/CouplingProgram.lean" >"$tmp/temporal"
grep -v "^'" historical-fidelity/temporal.log >"$tmp/expected"
cmp "$tmp/expected" "$tmp/temporal"
run --run historical-fidelity/RationalCheck.lean >"$tmp/rational"
cmp historical-fidelity/rational.log "$tmp/rational"
run --run "$d/WholeLists.lean" >"$tmp/lists"
python3 -B historical-fidelity/coupling_evidence.py "$tmp/lists"
run --run "$d/AccessPaths.lean" >"$tmp/paths"
python3 -B historical-fidelity/access_evidence.py "$tmp/paths"
cat "$tmp/paths"
python3 "$d/check-records.py"
cmp "$tmp/Scale" "$d/scale.log"
cmp "$tmp/RecordsAudit" "$d/records-axioms.log"
cmp "$tmp/PhysicsAudit" "$d/physics-axioms.log"
cmp "$tmp/Audit" "$d/axioms.log"
python3 "$d/census.py" "$tmp/reference"
cmp "$tmp/reference.seals" "$d/seals.json"
cmp "$tmp/reference.versions" "$d/versions.json"
run --run "$d/Residuals.lean" historical-fidelity/adverse-review/chronometers.txt >"$tmp/residuals"
cmp "$tmp/residuals" "$d/residuals.log"
run --run "$d/Readings.lean" "$tmp/reference" "$d/physics.jsonl" >"$tmp/readings"
cmp "$tmp/readings" "$d/readings.log"
run --run "$d/MarketLog.lean" "$d/market.csv" >"$tmp/market"
cmp "$tmp/market" "$d/market.log"
shasum -a 256 -c historical-fidelity/seam-method.sha256
if test "$#" -gt 0; then
 python3 historical-fidelity/survey-input.py "$1" >"$tmp/survey.json"
 cmp "$tmp/survey.json" "$d/survey.json"
 python3 -B "$d/survey_review.py" --compare-fits "$1" --replay
else
 python3 -B "$d/survey_review.py" --replay
fi
python3 "$d/present.py"
echo 'Restored comparison checks passed'
