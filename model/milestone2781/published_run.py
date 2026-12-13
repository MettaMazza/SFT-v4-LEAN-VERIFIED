from compile_new import slot,root,env
import json
from pathlib import Path
d=Path('milestone2781/review')
for pos in range(2757,2769):
    result=d/f'{pos}-published-run.json'
    if result.exists():continue
    temporary=result.with_suffix('.running')
    with temporary.open('w') as out:
        code=slot.main(['--run',d/'PublishedRun.lean',Path('milestone1500/pinned'),d/f'{pos}-published-runtime.json'],cwd=root,env=env,stdout=out,stderr=out)
    assert code==0,(pos,temporary.read_text()[-950:])
    r=json.loads(temporary.read_bytes())
    diff=json.loads((d/f'{pos}-manifest-difference.json').read_bytes())
    assert r['published_manifest']==diff['observed'] and r['independent_passed']
    temporary.replace(result)
    print(pos,flush=True)
