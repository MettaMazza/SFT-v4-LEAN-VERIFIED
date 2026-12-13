"""Run the twelve distinct published-source comparisons using their sealed configurations."""
from pathlib import Path
import hashlib,json,time
from paranoid import guarded,lean,digest
from full_build import imports,store

run=Path(__file__).resolve().parent
review=Path('milestone2781/review')
pinned=Path('milestone1500/pinned')
driver=review/'PublishedRun.lean'
dest=run/'published-replays'
dest.mkdir(exist_ok=True)
inventory=json.loads((run/'module-inventory.json').read_bytes())
deps=[m for m in imports(driver.read_text()) if m in inventory]
assert deps
for i in range(2757,2769):
    cfg=review/f'{i}-published-runtime.json'
    diff=json.loads((review/f'{i}-manifest-difference.json').read_bytes())
    assert str(i)==json.loads(cfg.read_bytes())['position']
    for name in json.loads(cfg.read_bytes())['paths']:
        assert (pinned/name).is_file(),(i,name)
while True:
    missing=[]
    for mod in deps:
        p=run/'results'/('normal-'+mod+'.json')
        if not p.exists():
            missing.append(mod)
        elif json.loads(p.read_bytes())['exit']!=0:
            raise RuntimeError('Required fresh compilation failed for '+mod)
    if not missing:
        break
    if (run/'normal-summary.json').exists():
        raise RuntimeError('Missing required compiled imports '+str(missing))
    time.sleep(30)
for i in range(2757,2769):
    cfg=review/f'{i}-published-runtime.json'
    diff=json.loads((review/f'{i}-manifest-difference.json').read_bytes())
    out=dest/f'{i}.out'
    code=guarded([lean,'-j1','-M32768','--run',driver,pinned,cfg],out,dest/f'{i}.err')
    result=json.loads(out.read_bytes()) if code==0 else {}
    matched=result.get('published_manifest')==diff['observed']
    passed=result.get('independent_passed') is True
    store(dest/f'{i}.json',dict(position=i,claim=diff['claim'],source=digest(driver),configuration=digest(cfg),exit=code,output_sha256=digest(out),published_manifest_matches=matched,independent_passed=passed,historical_manifest_sha256=diff['required'],published_manifest_sha256=diff['observed']))
    print(i,'exit',code,'published match',matched,'independent',passed,flush=True)
