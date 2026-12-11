"""Run the predeclared coordinate exclusion and original two-seam statistic."""
import csv
import gzip
import hashlib
import io
import json
import sys
from collections import Counter
from decimal import Decimal
from pathlib import Path
import numpy as np
import pymangle
from ozdes_seams import GAMA
from seam_regions import SCALE, compare

FIELDS = ("00","01","03","09","11","15","22")
HERE = Path(__file__).resolve().parent

def audit(catalogue, mask_dir):
    raw = gzip.decompress(catalogue.read_bytes())
    records = list(csv.DictReader(io.StringIO(raw.decode())))
    assert len(records) == 225415
    names = [r["WiggleZ_Name"].strip() for r in records]
    assert len(set(names)) == len(records)
    assert set(n[1:3] for n in names) == set(FIELDS)
    assert set(n[0] for n in names) <= set("GRSXY")
    ra = np.array([float(r["RA"]) for r in records])
    dec = np.array([float(r["Dec"]) for r in records])
    assert np.all((ra>=0)&(ra<360)&(dec>=-90)&(dec<=90))
    mask_hashes = {}
    boss = np.zeros(len(records), dtype=bool)
    reference = json.loads((HERE/"ozdes-seam-results.json").read_text())
    for cap in ("North","South"):
        path = mask_dir / f"mask_DR12v5_CMASSLOWZTOT_{cap}.ply"
        mask_hashes[cap] = hashlib.sha256(path.read_bytes()).hexdigest()
        assert mask_hashes[cap] == reference["masks"][cap]["sha256"]
        mask = pymangle.Mangle(str(path))
        assert mask.npoly == reference["masks"][cap]["total"]
        boss |= mask.polyid(ra,dec) >= 0
    gama = np.zeros_like(boss)
    for left,right,bottom,top in GAMA.values():
        gama |= (ra>=left)&(ra<=right)&(dec>=bottom)&(dec<=top)
    counts = {f:Counter() for f in FIELDS}
    redshifts = {f:[] for f in FIELDS}
    for i,(name,r) in enumerate(zip(names,records)):
        f = name[1:3]
        tally = counts[f]
        tally["catalogue"] += 1
        if name[0]=="G" or int(r["Q"]) not in (3,4,5):
            continue
        z = Decimal(r["redshift"])
        if z<=0:
            continue
        tally["before_mask"] += 1
        if boss[i] or gama[i]:
            reason = "both" if boss[i] and gama[i] else ("boss_only" if boss[i] else "gama_only")
            tally[reason] += 1
            continue
        n,d = z.as_integer_ratio()
        assert SCALE%d==0
        redshifts[f].append(n*(SCALE//d))
    fields = {}
    for f,zs in redshifts.items():
        c = counts[f]
        assert c["before_mask"]==len(zs)+sum(c[k] for k in ("both","boss_only","gama_only"))
        result = dict(c,retained=len(zs))
        if zs:
            low,high = min(zs)/SCALE,max(zs)/SCALE
            result["range"] = [low,high]
            if low < 0.254921 and high > 0.592402:
                measured = compare(zs)
                measured.pop("followup_joint_and_both_positive")
                result.update(measured)
        fields[f] = result
    return dict(catalogue="Australian Data Central wigglez_final.WiggleZCat",
                csv_sha256=hashlib.sha256(raw).hexdigest(),boss_sha256=mask_hashes,
                pymangle_version=pymangle.__version__,fields=fields)

if __name__=="__main__":
    print(json.dumps(audit(Path(sys.argv[1]),Path(sys.argv[2])),indent=2))
