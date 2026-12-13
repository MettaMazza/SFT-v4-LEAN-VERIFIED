from pin import *
import ast
from collections import defaultdict
review=root/'milestone2000/review'
rows=[]
cases=[]
cache_hash={}
def digest(p):
 if p not in cache_hash:cache_hash[p]=sha(raw(p))
 return cache_hash[p]
for pos in range(1751,2001):
 e=read(review/f'{pos}-lineage.json')['entry'];s=read(review/f'{pos}-source.json')
 cfg=review/f'{pos}-runtime.json';v=read(cfg)
 assert (pos,e['claim'])==(e['position'],s['id']) and v['id']==e['claim']
 inventory=[dict(path=p,content_hash=digest(p)) for p in v['runtime_paths']]
 if 'runtime_inventory' not in v:
  v['runtime_inventory']=inventory;tmp=cfg.with_suffix('.tmp');tmp.write_text(dump(v));tmp.replace(cfg)
 assert v['runtime_inventory']==inventory
 rows.append(e)
 args=['source',e['claim'][-3:],s['execution'],identity(inventory),identity(v['runtime_paths'])]
 cases.append(' | '+json.dumps(e['claim'])+' => pure ⟨'+','.join(map(json.dumps,args))+'⟩')
(review/'inventory_cases.txt').write_text('\n'.join(cases)+'\n')
(review/'translation-order.json').write_text(dump(dict(entries=rows)))
