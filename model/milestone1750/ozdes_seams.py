"""Compare all ten main OzDES sightlines after certifying whole-aperture mask separation."""
import csv
import gzip
import hashlib
import itertools
import json
import math
import re
import sys
from collections import Counter
from decimal import Decimal
from pathlib import Path
from seam_regions import SCALE, compare

CENTRES = dict(C1=(54.2743,-27.1116), C2=(54.2743,-29.0884), C3=(52.6484,-28.1000),
               E1=(7.8744,-43.0096), E2=(9.5000,-43.9980), S1=(42.8200,0),
               S2=(41.1944,-0.9884), X1=(34.4757,-4.9295), X2=(35.6645,-6.4121),
               X3=(36.4500,-4.6000))
GAMA = dict(G02=(30.2,38.8,-10.25,-3.72),G09=(129,141,-2,3),G12=(174,186,-3,2),
            G15=(211.5,223.5,-2,3),G23=(339,351,-35,-30))
RADIUS = 0.70

def vector(ra, dec):
    a,d=map(math.radians,(ra,dec))
    return math.cos(a)*math.cos(d),math.sin(a)*math.cos(d),math.sin(d)

def angle(x,y):
    return math.degrees(math.acos(max(-1,min(1,sum(a*b for a,b in zip(x,y))))))

def boss_bounds(path):
    # An accepted point must lie inside every cap of its polygon. Its distance
    # from the field centre is at least the largest cap violation of that centre.
    vectors={k:vector(*v) for k,v in CENTRES.items()}
    lower=dict.fromkeys(CENTRES,180.)
    positive=0
    with path.open() as stream:
        total=int(next(stream).split()[0])
        for _ in range(3):next(stream)
        for index in range(total):
            header=next(stream)
            m=re.match(r'polygon\s+(\d+)\s+\(\s*(\d+) caps,\s*([-+.\dEe]+) weight',header)
            assert m and int(m[1])==index
            lines=[next(stream) for _ in range(int(m[2]))]
            if float(m[3])<=0:continue
            positive+=1
            caps=[]
            for line in lines:
                x,y,z,cm=map(float,line.split())
                # Complementary caps: invert the axis and complement the radius.
                norm=math.sqrt(x*x+y*y+z*z)
                sign=1 if cm>=0 else -1
                threshold=(1-abs(cm))*sign/norm
                caps.append(((sign*x/norm,sign*y/norm,sign*z/norm),math.degrees(math.acos(max(-1,min(1,threshold))))))
            for k,v in vectors.items():
                if lower[k]<=0:continue
                bound=max([0.]+[angle(axis,v)-radius for axis,radius in caps])
                lower[k]=min(lower[k],bound)
        assert not stream.read().strip()
    return dict(total=total,positive=positive,sha256=hashlib.sha256(path.read_bytes()).hexdigest(),centre_lower_bounds_deg=lower)

def run(source,north,south):
    masks={k:boss_bounds(v) for k,v in [('North',north),('South',south)]}
    sky={}
    for k,(a,d) in CENTRES.items():
        # Every rectangle fits inside the cap with radius half its RA span plus
        # half its Dec span (travel along a parallel and a meridian).
        g=min(angle(vector(a,d),vector((l+r)/2,(b+t)/2))-(r-l+t-b)/2 for l,r,b,t in GAMA.values())
        limits=[m['centre_lower_bounds_deg'][k] for m in masks.values()]
        sky[k]=dict(centre=[a,d],gama_centre_distance_lower_deg=max(0,g),
                    boss_centre_distance_lower_deg=min(limits),eligible=min(g,*limits)>RADIUS+1e-6)
    raw=gzip.decompress(source.read_bytes()) if source.suffix=='.gz' else source.read_bytes()
    records=list(csv.DictReader((line for line in raw.decode().splitlines() if line and not line.startswith('#')),delimiter='\t'))
    bins={k:[] for k in CENTRES}
    seen=set()
    for r in records:
        qual=r['q_z'].strip()
        if qual not in ('3','4'):continue
        if not re.search(r'(?i)\bsn[_ -]host\b',r['Type']):continue
        value=Decimal(r['z'].strip())
        if value<=0:continue
        point=vector(float(r['RAJ2000']),float(r['DEJ2000']))
        fields=[k for k in CENTRES if sky[k]['eligible'] and angle(vector(*CENTRES[k]),point)<=RADIUS]
        assert len(fields)<=1
        if fields:
            key=r['ID'].strip()
            assert key and key not in seen
            seen.add(key)
            n,d=value.as_integer_ratio();assert SCALE%d==0
            bins[fields[0]].append(n*(SCALE//d))
    for k,values in bins.items():
        if not sky[k]['eligible']:continue
        assert values, k
        low,high=min(values)/SCALE,max(values)/SCALE
        sky[k].update(rows=len(values),z_range=[low,high])
        if low>0.25492 or high<0.592402:continue
        res=compare(values)
        res.pop('followup_joint_and_both_positive')
        sky[k].update(res)
    return dict(aperture_radius_deg=RADIUS,source_sha256=hashlib.sha256(raw).hexdigest(),masks=masks,fields=sky)

if __name__=='__main__':
    print(json.dumps(run(*map(Path,sys.argv[1:])),indent=2))
