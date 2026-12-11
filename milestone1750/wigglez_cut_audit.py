"""Post-result sensitivity audit. Compare fixed selections without changing the joint test."""
import csv
import gzip
import hashlib
import io
import json
from decimal import Decimal
from pathlib import Path
import numpy as np
import pymangle
from wigglez_seams import FIELDS, GAMA, HERE
from seam_regions import SCALE, compare

def audit():
    saved=json.loads((HERE/'wigglez-seam-results.json').read_bytes())
    raw=gzip.decompress((HERE/'wigglez-final.csv.gz').read_bytes())
    assert hashlib.sha256(raw).hexdigest()==saved['csv_sha256']
    rows=list(csv.DictReader(io.StringIO(raw.decode())))
    ra=np.array([float(r['RA']) for r in rows])
    dec=np.array([float(r['Dec']) for r in rows])
    q=np.array([int(r['Q']) for r in rows])
    fields=np.array([r['WiggleZ_Name'][1:3] for r in rows])
    galaxy=np.array([r['WiggleZ_Name'][0]!='G' for r in rows])
    # Released redshifts have at most five decimal places.
    zs=np.array([int(Decimal(r['redshift'])*100000) for r in rows])
    assert all(Decimal(int(z))/100000==Decimal(r['redshift']) for z,r in zip(zs,rows))
    any_boss=np.zeros(len(rows),bool)
    active_boss=any_boss.copy()
    for cap in ('North','South'):
        p=Path.home()/'Library/Caches/sft-restored-lean/ozdes'/f'mask_DR12v5_CMASSLOWZTOT_{cap}.ply'
        assert hashlib.sha256(p.read_bytes()).hexdigest()==saved['boss_sha256'][cap]
        m=pymangle.Mangle(str(p))
        inside=m.polyid(ra,dec)>=0
        any_boss |= inside
        active_boss |= inside & (m.weight(ra,dec)>0)
    gama=np.zeros(len(rows),bool)
    for l,r,b,t in GAMA.values():gama|=(ra>=l)&(ra<=r)&(dec>=b)&(dec<=t)
    allrows=np.ones(len(rows),bool)
    sky={'no_mask':allrows,'gama_only':~gama,'boss_active_only':~active_boss,
         'boss_any_only':~any_boss,'active_and_gama':~(active_boss|gama),'original':~(any_boss|gama)}
    quality=np.isin(q,[3,4,5])
    radial={'original':galaxy & quality & (zs>0),'no_z_cut':galaxy & quality,
            'no_quality_cut':galaxy & (zs>0),'all_target_classes':quality & (zs>0),
            'all_released_values':allrows}
    output={}
    for field in FIELDS:
        output[field]={}
        cache={}
        for mask,space in sky.items():
            for cut,sample in radial.items():
                if mask not in ('no_mask','active_and_gama','original') and cut!='original':continue
                idx=np.flatnonzero((fields==field)&space&sample)
                key=idx.tobytes()
                if key not in cache:
                    z=zs[idx]
                    if mask=='original' and cut=='original':
                        r=saved['fields'][field]
                        assert r['retained']==len(idx)
                        result={k:r[k] for k in ('range','counts','exceedances','p') if k in r}
                    else:
                        result={}
                        if len(z):
                            result['range']=[int(z.min())/1e5,int(z.max())/1e5]
                            if z.min()<=25492 and z.max()>=59241:
                                obs=compare([int(v)*(SCALE//100000) for v in z])
                                result.update({k:obs[k] for k in ('counts','exceedances','p')})
                    cache[key]=dict(rows=len(idx),**result)
                output[field][mask+'/'+cut]=cache[key]
    return output

if __name__=='__main__':
    print(json.dumps(audit(),indent=2))
