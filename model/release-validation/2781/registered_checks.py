"""Map each registered source to this release build and check supplemental readers."""
import json
from pathlib import Path
import time
from full_build import imports, store
from paranoid import guarded, lean, digest, cache

root = Path.cwd()
run = Path(__file__).resolve().parent
inventory = json.loads((run/'module-inventory.json').read_bytes())
model = {v['source'] for v in inventory.values()}
claims = json.loads((root/'COVERAGE.json').read_bytes())['claims']
rows = {c['claim_id']:c['lean_modules'] for c in claims}
assert len(rows) == len(claims) == 2781
sources = {p for paths in rows.values() for p in paths}
extra = sorted(sources-model)
assert all((root/p).is_file() for p in extra)
store(run/'claim-source-map.json',{'claims':rows,'registered_distinct_sources':len(sources),'outside_primary_build':extra})
checks = [(Path(n),[],None) for n in extra]
history = Path('historical-fidelity')
for key,name in [('Circle','circle'),('GateTables','gate-tables'),('Dark','dark'),('Market','market'),('Draw','draws'),('Frontier',None),('Wright','wright'),('Number','numbers'),('Tape','tape'),('Relations','relations')]:
    checks.append((history/(key+'Program.lean'),['--run'],history/(name+'.log') if name else None))
checks.extend([(history/'return/PhysicsAudit.lean',[],history/'return/physics-axioms.log'),(history/'RestoredAudit.lean',[],history/'restored.log')])
dest=run/'supplemental'
dest.mkdir(exist_ok=True)
while checks:
    prior=len(checks)
    for test in checks.copy():
        path,flags,expected=test
        deps=[m for m in imports(path.read_text()) if m in inventory]
        if not all((run/'results'/('normal-'+m+'.json')).exists() and json.loads((run/'results'/('normal-'+m+'.json')).read_bytes())['exit']==0 for m in deps):
            continue
        key=path.stem
        out=dest/(key+'.out')
        command=[lean,'-j1','-M32768',*flags,path]
        rc=guarded(command,out,dest/(key+'.err'))
        matches=(digest(out)==digest(expected)) if expected else None
        store(dest/(key+'.json'),dict(source=str(path),source_sha256=digest(path),imports=deps,exit=rc,output_sha256=digest(out),expected=str(expected) if expected else None,expected_sha256=digest(expected) if expected else None,output_matches=matches))
        print(path,rc,matches,flush=True)
        checks.remove(test)
    if len(checks)==prior:
        if (run/'normal-summary.json').exists():
            raise RuntimeError('Remaining checks have unavailable imports: '+str(checks))
        time.sleep(15)
