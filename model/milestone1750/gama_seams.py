"""Apply the existing exact regional statistic to the five specified GAMA fields."""
import gzip
import hashlib
import json
from decimal import Decimal
from pathlib import Path
import sys
from seam_regions import compare, SCALE

FIELDS = {
    "G02": (30.2, 38.8, -10.25, -3.72),
    "G09": (129, 141, -2, 3),
    "G12": (174, 186, -3, 2),
    "G15": (211.5, 223.5, -2, 3),
    "G23": (339, 351, -35, -30),
}

def assess(path):
    raw = gzip.decompress(path.read_bytes()) if path.suffix == ".gz" else path.read_bytes()
    groups = {field: [] for field in FIELDS}
    seen = set()
    outside = 0
    for line in raw.decode().splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        cells = [cell.strip() for cell in line.split("\t")]
        if not cells[0].isdigit():
            assert cells[0] in ("CataId", "") or set(cells[0]) == {"-"}, cells
            continue
        ident, ra, dec, z, quality, survey, best = cells
        assert ident not in seen and int(ident)>0 and survey=="GAMA" and best=="1" and int(quality)>=3
        seen.add(ident)
        z = Decimal(z)
        assert z>Decimal("0.002")
        n,d = z.as_integer_ratio()
        assert SCALE%d==0
        for field,(left,right,bottom,top) in FIELDS.items():
            if left<=float(ra)<right and bottom<=float(dec)<top:
                groups[field].append(n*(SCALE//d))
                break
        else:
            outside += 1
    fields = {}
    for field,values in groups.items():
        low,high = min(values)/SCALE,max(values)/SCALE
        if low>=0.254921 or high<=0.592402:
            fields[field] = dict(rows=len(values),z_range=[low,high],insufficient_coverage=True)
        else:
            fields[field] = dict(z_range=[low,high],**compare(values))
    return dict(catalogue="J/MNRAS/513/439/gamadr4",tsv_sha256=hashlib.sha256(raw).hexdigest(),
                selected_spectra=len(seen),outside_footprints=outside,fields=fields)

if __name__=="__main__":
    print(json.dumps(assess(Path(sys.argv[1])),indent=2))
