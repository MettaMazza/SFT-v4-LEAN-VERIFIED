"""Evaluate the two outstanding BOSS regional comparisons with the frozen SeamSurvey arithmetic."""
from bisect import bisect_left
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
META = json.loads((ROOT / "historical-fidelity/return/survey-columns.json").read_text())
SCALE = 2**149 * 2**65 * 10**15
MASK = 2**64 - 1

def draws():
    state = 20261206
    while True:
        state = (state + 0x9e3779b97f4a7c15) & MASK
        word = ((state ^ (state >> 30)) * 0xbf58476d1ce4e5b9) & MASK
        word = ((word ^ (word >> 27)) * 0x94d049bb133111eb) & MASK
        yield word ^ (word >> 31)

def compare(values):
    values.sort()
    lo, hi = values[0], values[-1]
    def window(center, half):
        left, right = center-half, center+half
        return (bisect_left(values, right)-bisect_left(values,left),
                min(right,hi)-max(left,lo))
    def bin_result(center):
        count, width = window(center, SCALE//200)
        wide, span = window(center, SCALE//20)
        expected = Fraction(99*wide*width*(hi-lo)+len(values)*width*span,100*span*(hi-lo))
        return count, expected, count/expected-1
    results = []
    for cube, rounded in [(2,259921049894873),(4,587401051968199)]:
        center = rounded*(SCALE//10**15)
        error = SCALE//(2*10**15)
        assert (SCALE+center-error)**3 < cube*SCALE**3 < (SCALE+center+error)**3
        for offset in [SCALE//200,-SCALE//200,SCALE//20,-SCALE//20]:
            edge = center+offset
            assert bisect_left(values,edge-error)==bisect_left(values,edge+error+1)
        results.append(bin_result(center))
    statistic = sum(r[2] for r in results)
    sample = (lo+(hi-lo)//2**65*(2*u+1) for u in draws())
    exceeds = sum(bin_result(next(sample))[2]+bin_result(next(sample))[2]>=statistic for _ in range(10000))
    return dict(rows=len(values),counts=[r[0] for r in results],expected=[str(r[1]) for r in results],
                excess=[float(r[2]) for r in results],exceedances=exceeds,p=exceeds/10000,
                preregistered_joint_pass=exceeds<100, both_positive=all(r[2]>0 for r in results),
                followup_joint_and_both_positive=exceeds<100 and all(r[2]>0 for r in results))

if __name__ == "__main__":
    results = {}
    with Path(sys.argv[1]).open("rb") as stream:
        for region in ("North","South"):
            meta = META["regions"][region]
            digest = hashlib.sha256()
            values = []
            for _ in range(meta["included"]):
                line = stream.readline()
                digest.update(line)
                values.append(int(line)*2**65*10**15)
            assert digest.hexdigest()==meta["redshifts_sha256"]
            results[region] = dict(redshifts_sha256=digest.hexdigest(),**compare(values))
        assert not stream.read(1)
    print(json.dumps(results,indent=2))
