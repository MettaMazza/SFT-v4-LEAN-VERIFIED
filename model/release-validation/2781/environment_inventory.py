"""Inspect the actual compiled SFT declarations using the repository's Lean environment auditor."""
import gzip,hashlib,json,os,time
from pathlib import Path
from collections import Counter
import paranoid
from full_build import store

run=Path(__file__).resolve().parent
dest=run/'elaborated-environment';dest.mkdir(exist_ok=True)
work=paranoid.cache/'elaborated-environment';work.mkdir(exist_ok=True)
support=work/'lib/verification/EnvironmentAudit.olean'
support.parent.mkdir(parents=True,exist_ok=True)
paranoid.env['LEAN_PATH']=os.pathsep.join([str(work/'lib'),str(paranoid.cache/'lib')])
source=Path('verification/EnvironmentAudit.lean')
local_source=work/'verification/EnvironmentAudit.lean'
local_source.parent.mkdir(exist_ok=True)
local_source.write_bytes(source.read_bytes())
args=[paranoid.lean,'-j1','-M32768','-R',work]
if paranoid.guarded([*args,'-o',support,local_source],work/'support.out',work/'support.err'):
    raise RuntimeError('EnvironmentAudit support compile failed')
inv=json.loads((run/'module-inventory.json').read_bytes())
pending={m for m in inv if m.startswith('SFT.')}
def inspect(mods):
    serial=hashlib.sha256('\n'.join(mods).encode()).hexdigest()[:20]
    driver=work/(serial+'.lean')
    out=work/(serial+'.json')
    receipt=dest/(serial+'.json')
    if receipt.exists() and json.loads(receipt.read_bytes()).get('inventoried'):
        return
    driver.write_text('import verification.EnvironmentAudit\n'+''.join('import '+m+'\n' for m in mods)+'run_cmd do\n let rows ← auditModuleDeclarations #['+','.join('`'+m for m in mods)+']\n IO.FS.writeFile '+json.dumps(str(out))+' rows.compress\n')
    log=work/(serial+'.out')
    code=paranoid.guarded([*args,driver],log,work/(serial+'.err'))
    if code!=0 and len(mods)>1:
        midpoint=len(mods)//2
        inspect(mods[:midpoint]);inspect(mods[midpoint:]);return
    data=dict(modules=mods,exit=code,inventoried=False)
    if code==0:
        rows=json.loads(out.read_bytes())
        assert all(x['module'] in mods for x in rows)
        assert len(rows)==len({x['name'] for x in rows})
        selected=[x for x in rows if not x['generated_auxiliary']]
        counted=[x for x in selected if x['kind'] in ('definition','theorem','opaque')]
        flags=Counter(a for x in counted for a in x['axioms'])
        raw=dest/(serial+'.json.gz')
        with gzip.open(raw,'wb') as f:f.write(out.read_bytes())
        data.update(inventoried=True,all_constants=len(rows),definitions_and_theorems=len(counted),empty_axiom_dependencies=sum(not x['axioms'] for x in counted),axiom_frequencies=dict(flags),unsafe=sum(x['unsafe'] for x in selected),partial=sum(x['partial'] for x in selected),raw_report_sha256=paranoid.digest(raw))
        out.unlink()
    store(receipt,data)
    print(len(mods),serial,code,data.get('all_constants'),flush=True)
while pending:
    available=[]
    for m in sorted(pending):
        p=run/'results'/('normal-'+m+'.json')
        if p.is_file() and json.loads(p.read_bytes())['exit']==0:
            available.append(m)
            if len(available)==32:break
    if available:
        inspect(available)
        pending.difference_update(available)
    else:
        if (run/'normal-summary.json').exists():raise RuntimeError('Missing normal build inputs')
        time.sleep(30)
