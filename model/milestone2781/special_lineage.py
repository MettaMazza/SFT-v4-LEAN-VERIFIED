"""Link original derivations for non-family rows independently of compilation state."""
from pin import *
from collections import deque
review=root/'milestone2781/review'
earlier=read('historical-fidelity/assembly/earlier-links.json')['entries']
plan=read('historical-fidelity/assembly/dependency-order.json')['plan'][-27:]
for row in plan:
 pos=row['position'];cid=row['id'];out=review/f'{pos}-lineage.json'
 if out.exists():continue
 parents={};todo=deque([cid]);links=[]
 while todo:
  k=todo.popleft()
  for dep in by[k]['v3_registration']['dependencies']:
   if dep!=cid and dep not in parents:parents[dep]=k;todo.append(dep)
 for name,e in earlier.items():
  targets=set(e['observation_links'])
  for branch in e['branch_links']:targets.update(branch.get('claims') or [])
  hits=sorted(targets.intersection({cid}|parents.keys()))
  if hits:links.append(dict(source=name,source_hash=e['source_hash'],direct=cid in hits,targets=hits))
 known=review/f'{pos}-source.json';cfg=read(known) if known.exists() else read(review/f'{pos}-manifest-difference.json')
 entry=dict(position=pos,claim=cid,dependencies=row['dependencies'],source=cfg.get('execution',cfg.get('wrapper')),certificate=cfg['certificate'],direct=[l['source'] for l in links if l['direct']],inherited={v:sum(l['source'].startswith(v+' ') and not l['direct'] for l in links) for v in ['V1','V2']})
 out.write_text(dump(dict(entry=entry,links=links,dependency_parent=parents)))
 print(pos,len(links),flush=True)
