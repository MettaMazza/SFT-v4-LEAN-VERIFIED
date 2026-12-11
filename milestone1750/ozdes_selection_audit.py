"""Cross the original and full field selections with three tracer selections."""
from pathlib import Path
import collections
import csv
from decimal import Decimal
import gzip
import hashlib
import json
from ozdes_seams import CENTRES, angle, vector
from seam_regions import SCALE, compare

ROOT = Path(__file__).resolve().parent
GALAXY = set("SN_host SN_host_faint SN_free_host Cooke_host LRG ELG RedMaGiC BrightGalaxy RadioGalaxy_I RadioGalaxy_II ClusterGalaxy_I ClusterGalaxy_II".split())

def audit():
    baseline=json.loads((ROOT/"ozdes-seam-results.json").read_text())
    raw=gzip.decompress((ROOT/"ozdes-dr2-catalogue.tsv.gz").read_bytes())
    assert hashlib.sha256(raw).hexdigest()==baseline["source_sha256"]
    centres={k:vector(*v) for k,v in CENTRES.items()}
    groups=collections.defaultdict(list)
    ids=set()
    maximum=collections.defaultdict(float)
    for row in csv.DictReader((l for l in raw.decode().splitlines() if l and not l.startswith("#")),delimiter="\t"):
        if row["q_z"].strip() not in {"3","4"}:continue
        z=Decimal(row["z"].strip())
        if z<=0:continue
        point=vector(float(row["RAJ2000"]),float(row["DEJ2000"]))
        distance, field=min((angle(v,point),k) for k,v in centres.items())
        evidence=baseline["fields"][field]
        if not evidence["eligible"] or distance>1.1:continue
        assert min(evidence["boss_centre_distance_lower_deg"], evidence["gama_centre_distance_lower_deg"])>1.100001
        ident=row["ID"].strip()
        assert ident and ident not in ids,ident
        ids.add(ident)
        maximum[field]=max(maximum[field],distance)
        n,d=z.as_integer_ratio()
        assert SCALE%d==0
        tags={v.strip() for v in row["Type"].split(",")}
        for label,keep in [("all",True),("galaxy",bool(tags & GALAXY)),("host","SN_host" in tags)]:
            if keep:
                groups[field,"full",label].append(n*(SCALE//d))
                if distance<=0.70:groups[field,"core",label].append(n*(SCALE//d))
    fields={}
    for (field,area,tracer),zs in sorted(groups.items()):
        ref=baseline["fields"][field]
        if (area,tracer)==("core","host"):
            assert len(zs)==ref["rows"]
            res={k:ref[k] for k in ("rows","counts","excess","p","exceedances","preregistered_joint_pass")}
        else:
            res=compare(zs)
            res.pop("followup_joint_and_both_positive")
        res["z_range"]=[min(zs)/SCALE,max(zs)/SCALE]
        fields.setdefault(field,{})[area+"_"+tracer]=res
    assert len(fields)==5 and all(len(x)==6 for x in fields.values())
    return dict(source_sha256=baseline["source_sha256"],max_distance_deg=maximum,fields=fields)

if __name__=="__main__":
    print(json.dumps(audit(),indent=2))
