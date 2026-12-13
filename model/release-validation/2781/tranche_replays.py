"""Run source-bound tranche drivers with recorded historical metadata and preserve their outputs."""
import json,time
from pathlib import Path
from full_build import imports,store
from paranoid import guarded,lean,digest

run=Path(__file__).resolve().parent
pinned=Path('milestone1500/pinned')
inv=json.loads((run/'module-inventory.json').read_bytes())
dest=run/'tranche-replays'
dest.mkdir(exist_ok=True)
plan=[]
for milestone in (1750,2000,2250,2500,2781):
    review=Path(f'milestone{milestone}/review')
    driver=review/('QuantumRun.lean' if milestone==2781 else 'Run.lean')
    configfiles=sorted(p for p in review.glob('*-runtime.json') if p.name.split('-')[0].isdigit() and '-published-' not in p.name)
    for config in configfiles:
        cfg=json.loads(config.read_bytes())
        pos=int(config.name.split('-')[0])
        cid=cfg['id']
        empirical=pinned/'claims'/cid/'empirical_validation.json'
        plan.append(dict(position=pos,claim=cid,driver=str(driver),configuration=str(config),empirical=str(empirical)))
store(dest/'plan.json',plan)
for row in plan:
    pos=row['position']
    report=dest/f'{pos}.json'
    driver=Path(row['driver']);cfg=Path(row['configuration'])
    deps=[m for m in imports(driver.read_text()) if m in inv]
    missing=set(deps)
    while missing:
        for m in list(missing):
            r=run/'results'/('normal-'+m+'.json')
            if r.exists():
                if json.loads(r.read_bytes())['exit']!=0:
                    raise RuntimeError('Required compilation failed: '+m)
                missing.remove(m)
        if missing:
            if (run/'normal-summary.json').exists():raise RuntimeError('Required imports missing: '+str(missing))
            time.sleep(30)
    emp=Path(row['empirical'])
    if not emp.is_file():
        store(report,{**row,'executed':False,'reason':'original empirical metadata unavailable at registered path'})
        continue
    empirical=json.loads(emp.read_bytes())
    cert=empirical.get('isolation_certificate') or {}
    host=cert.get('host_platform');impl=cert.get('python_implementation')
    if not isinstance(host,str) or not isinstance(impl,str):
        store(report,{**row,'executed':False,'reason':'original host or implementation label unavailable'})
        continue
    out=dest/f'{pos}.out'
    code=guarded([lean,'-j1','-M32768','--run',driver,pinned,cfg,host,impl],out,dest/f'{pos}.err')
    observed=json.loads(out.read_bytes()) if code==0 else {}
    orig=json.loads((emp.parent/'certificate.json').read_bytes())
    store(report,{**row,'executed':True,'exit':code,'historical_host':host,'historical_implementation':impl,'configuration_sha256':digest(cfg),'driver_sha256':digest(driver),'output_sha256':digest(out),'halt':observed.get('halt'),'violations':observed.get('violations'),'native_certificate_matches_historical':observed.get('native_certificate_matches_historical'),'empirical_hash_expected':orig.get('empirical_validation_hash'),'empirical_hash_observed':observed.get('empirical_validation_hash')})
    print(pos,code,observed.get('halt'),flush=True)
