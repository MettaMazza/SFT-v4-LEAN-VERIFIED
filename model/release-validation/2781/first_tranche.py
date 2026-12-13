"""Re-execute the thirteen source-bound chemistry and crystal review entries."""
import hashlib,json,time
from pathlib import Path
from full_build import imports,store
from paranoid import guarded,lean,digest

def ident(v):
    raw=json.dumps(v,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()
    return 'sha256:'+hashlib.sha256(raw).hexdigest()

run=Path(__file__).resolve().parent
d=Path('milestone1500')
pin=d/'pinned'
driver=d/'review/Run.lean'
dest=run/'first-tranche'
dest.mkdir(exist_ok=True)
order=json.loads((d/'review/translation-order.json').read_bytes())['entries']
cfgs={}
for f in sorted([*d.glob('hand[0-9][0-9][0-9].json'),*d.glob('crys[0-9][0-9][0-9].json')]):
    c=json.loads(f.read_bytes())
    assert c['id'] not in cfgs
    cfgs[c['id']]=(f,c)
plan=[]
for row in order:
    path,cfg=cfgs[row['claim']]
    cert=json.loads((pin/row['certificate']).read_bytes())
    emp=pin/'claims'/row['claim']/'empirical_validation.json'
    historical=json.loads(emp.read_bytes())
    assert cfg['execution']==row['source'] and cfg['validator']==row['validator']
    assert ident(cfg['manifest'])==cert['source_manifest_hash']
    meta=historical['isolation_certificate']
    plan.append(dict(position=row['position'],claim=row['claim'],config=str(path),metadata_source=str(emp),host=meta['host_platform'],implementation=meta['python_implementation'],manifest=cert['source_manifest_hash'],empirical_hash=cert['empirical_validation_hash'],independent_hash=cert['independent_certificate_hash']))
assert [r['position'] for r in plan]==list(range(1488,1501))
store(dest/'plan.json',plan)
inv=json.loads((run/'module-inventory.json').read_bytes())
deps=[m for m in imports(driver.read_text()) if m in inv]
while True:
    missing=False
    for m in deps:
        r=run/'results'/('normal-'+m+'.json')
        if not r.exists():
            missing=True
        elif json.loads(r.read_bytes())['exit']:
            raise RuntimeError('Required compilation failed for '+m)
    if not missing: break
    if (run/'normal-summary.json').exists():raise RuntimeError('Fresh build completed with missing imports')
    time.sleep(30)
for row in plan:
    pos=row['position']
    out=dest/f'{pos}.out'
    target=dest/f'{pos}.json'
    if target.is_file():continue
    code=guarded([lean,'-j1','-M32768','--run',driver,pin,row['config'],row['host'],row['implementation']],out,dest/f'{pos}.err')
    result=json.loads(out.read_bytes()) if code==0 else {}
    empirical=result.get('empirical',{})
    independent=result.get('independent',{})
    store(target,dict(position=pos,claim=row['claim'],compiler_exit=code,output_sha256=digest(out),driver_sha256=digest(driver),manifest=row['manifest'],sealed_claim=result.get('sealed',{}).get('claim_id'),empirical_passed=empirical.get('passed'),empirical_record_matches=ident(empirical)==row['empirical_hash'] if empirical else None,independent_passed=independent.get('passed'),historical_independent_certificate_matches=independent.get('certificate_hash')==row['independent_hash'] if independent else None))
