"""Bind the cumulative review driver to the new native entries and their file inventories."""
import json,hashlib
from pathlib import Path
review=Path('milestone2500/review')
def read(n):return json.loads((review/n).read_bytes())
def ident(v):return 'sha256:'+hashlib.sha256(json.dumps(v,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()).hexdigest()
entries=read('translation-order.json')['entries']
base=Path('milestone2250/review/Run.lean').read_text()
body=base[base.index('import Lean.Data.Json'):].replace('Translation2250','Translation2500').replace('wrong mathematics manifest','wrong milestone source manifest')
inv=[];select=[]
for row in entries:
 pos=row['position'];cid=row['claim'];tag=row['module'][:-9].split('.')[-1]
 cfg=read(f'{pos}-runtime.json');src=read(f'{pos}-source.json')
 assert [x['path'] for x in cfg['runtime_inventory']]==cfg['runtime_paths']
 args=['source',cid[-3:],src['execution'],ident(cfg['runtime_inventory']),ident(cfg['runtime_paths'])]
 inv.append(' | '+json.dumps(cid)+' => pure ⟨'+','.join(map(json.dumps,args))+'⟩')
 native=tag+('NativeBound' if pos<=2258 else 'Native')
 select.append(f' | {json.dumps(cid)} => pure ⟨{tag}Execution.specification, {tag}Execution.binding, {native}.beginExecution⟩')
def cases(src,name,lines):
 start=src.index('\n | "',src.index('def '+name+' :'))
 end=src.index('\n | _ => throw',start)
 return src[:start]+'\n'+'\n'.join(lines)+src[end:]
body=cases(body,'inventory',inv)
body=cases(body,'archivedValidator',(review/'validator-cases.txt').read_text().splitlines())
body=cases(body,'selectEntry',select)
(review/'inventory_cases.txt').write_text('\n'.join(inv)+'\n')
(review/'Run.lean').write_text(''.join('import '+row['module'][:-9]+('NativeBound\n' if row['position']<=2258 else 'Native\n') for row in entries)+body)
