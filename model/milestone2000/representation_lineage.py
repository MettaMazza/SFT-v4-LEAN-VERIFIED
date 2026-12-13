from pathlib import Path
from collections import deque
import json
r=Path('milestone2000/review')
h=Path('historical-fidelity/assembly')
def read(p):return json.loads(Path(p).read_text())
order=read(h/'dependency-order.json')['plan'][500:514]
earlier=read(h/'earlier-links.json')['entries']
claims={x['claim_id']:x['v3_registration']['dependencies'] for x in read('COVERAGE.json')['claims']}
index={'entries': []}
entries=[]

for n,row in enumerate(order,1987):
 k=row['id']
 assert row['position']==n
 path=r/f'{n}-lineage.json'
 if not path.exists():
  src=read(r/f'{n}-source.json')
  assert src['id']==k
  parents={};q=deque([k])
  while q:
   x=q.popleft()
   for y in claims[x]:
    if y!=k and y not in parents:parents[y]=x;q.append(y)
  links=[]
  for key,e in earlier.items():
   targets=set(e['observation_links'])
   for b in e['branch_links']:targets.update(b.get('claims') or [])
   overlap=sorted(targets.intersection(set(parents)|{k}))
   if overlap:links.append(dict(source=key,source_hash=e['source_hash'],direct=k in overlap,targets=overlap))
  entry=dict(position=n,claim=k,dependencies=claims[k],module=f"SFT.MathematicsTranslation.Representation{n-1986:03}Execution",source=src['execution'],certificate=src['certificate'],validator=src['validator'],direct=[x['source'] for x in links if x['direct']],inherited={v:sum(x['source'].startswith(v+' ') and not x['direct'] for x in links) for v in ['V1','V2']})
  with path.open('x') as f:json.dump(dict(entry=entry,links=links,dependency_parent=parents),f,indent=2,ensure_ascii=False);f.write('\n')
 e=read(path)['entry'];assert e['claim']==k
 entries.append(e)
 if e['direct']:print(n,len(e['direct']))
assert entries[-1]['position']==2000
index['entries']=entries
tmp=r/'representation-order.new'
tmp.write_text(json.dumps(index,indent=2,ensure_ascii=False)+'\n')
tmp.replace(r/'representation-order.json')
