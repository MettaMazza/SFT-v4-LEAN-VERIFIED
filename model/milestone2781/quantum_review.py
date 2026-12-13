"""Build the source-bound review entry point for the final 254 quantum translations."""
from pathlib import Path
import ast,hashlib,json

r=Path('milestone2781/review')
pin=Path('milestone1500/pinned')
def read(p):return json.loads(p.read_bytes())
def digest(x):return 'sha256:'+hashlib.sha256(json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()).hexdigest()
rows=sum((read(r/f'order-{span}.json')['entries'] for span in ['2501-2506','2507-2534','2535-2556','2557-2754']),[])
assert [x['position'] for x in rows]==list(range(2501,2755))
cases={'inventory':[],'archivedValidator':[],'selectEntry':[]}
imports=[]
for row in rows:
    i=row['position']; cid=row['claim']
    cfg=read(r/f'{i}-runtime.json');source=read(r/f'{i}-source.json')
    cert=read(pin/source['certificate']);validator=source['validator']
    exe,=[m['path'] for m in cfg['manifest'] if '_execution_v' in m['path']]
    tree=ast.parse((pin/exe).read_bytes())
    call,=[n for n in ast.walk(tree) if isinstance(n,ast.Call) and getattr(n.func,'id','')=='ExternalCommandValidator']
    validatorId=ast.literal_eval(call.args[0])
    assert digest([dict(path=Path(validator).name,content_hash=cfg['validator_hash'])])==cert['independent_implementation_hash']
    prefix=' | '+json.dumps(cid)+' => pure ⟨'
    for key,args in [('inventory',['source',cid[-3:],source['execution'],digest(cfg['runtime_inventory']),digest(cfg['runtime_paths'])]),
                     ('archivedValidator',[validatorId,validator,Path(validator).name,cert['independent_implementation_hash'],cert['independent_certificate_hash']])]:
        cases[key].append(prefix+','.join(map(json.dumps,args))+'⟩')
    mod=row['module']
    stem=mod.rsplit('.',1)[1].removesuffix('Execution')
    imports.append('import '+mod.removesuffix('Execution')+'Native')
    cases['selectEntry'].append(prefix+stem+'Execution.specification,'+stem+'Execution.binding,'+stem+'Native.beginExecution⟩')
base=Path('milestone2500/review/Run.lean').read_text()
body=base[base.index('import Lean.Data.Json'):].replace('Translation2500','FinalQuantumReview')
for key,lines in cases.items():
    start=body.index('\n | "',body.index('def '+key+' :'))
    stop=body.index('\n | _ => throw',start)
    body=body[:start]+'\n'+'\n'.join(lines)+body[stop:]
(r/'QuantumRun.lean').write_text('\n'.join(imports)+'\n'+body)
