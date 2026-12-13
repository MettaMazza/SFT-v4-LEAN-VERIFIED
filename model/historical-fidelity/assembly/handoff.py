import re,json,hashlib,subprocess as sp,collections,heapq,os
from pathlib import Path as P
d=P(__file__).resolve().parent;os.chdir(d.parents[1])
c=json.load(open('COVERAGE.json'));pin=c['source_commit'];by={r['claim_id']:r for r in c['claims']}
def git(*a):return sp.check_output(['git','-C','../ernos-labs-sft-platform',*a])
def raw(f):return git('show',pin+':'+f)
def read(f):return json.loads(raw(f))
def save(f,x):(d/f).write_text(json.dumps(x,indent=1)+'\n')
order={k:i for i,k in enumerate(by)}
deps={k:set(r['v3_registration']['dependencies']) for k,r in by.items()}
done={k for k,r in by.items() if r['lean_status']=='complete'}
waiting={k:v-done for k,v in deps.items() if k not in done}
edges=collections.defaultdict(list)
for k,v in waiting.items():
 for t in v:edges[t].append(k)
q=[(order[k],k) for k,v in waiting.items() if not v];heapq.heapify(q)
ready=[k for i,k in sorted(q)];plan=[]
while q:
 i,k=heapq.heappop(q);plan.append(dict(position=len(done)+1+len(plan),id=k,title=by[k]['title'],ready_now=k in ready,dependencies=sorted(deps[k])))
 for t in edges[k]:
  waiting[t].remove(k)
  if not waiting[t]:heapq.heappush(q,(order[t],t))
assert len(plan)==1295 and plan[0]['id']==json.load(open('CONTINUATION_STATE.json'))['scientific_cursor']['next']
save('dependency-order.json',dict(pin=pin,rule='First eligible entry in saved COVERAGE order. Later positions assume each preceding registration succeeds.',ready_now=ready,plan=plan))
rank={x['id']:x['position'] for x in plan}
entries={};index={}
for v,file,key,ident,hashkey in [('V1','v1_theorem_manifest_observation_census','rows','v1_claim_id','source_row_sha256'),('V2','v2_407_step_observation_census','steps','step','source_block_sha256')]:
 for i,x in enumerate(read('audits/'+file+'.json')[key],1):
  k=v+' '+str(x[ident]);assert k not in entries
  entries[k]=dict(ordinal=i,observation=x['prior_result_observation'],source_hash=x[hashkey],observation_links=x['explicit_v3_claim_ids'],branch_links=[])
  index.setdefault(x[hashkey],[]).append(k)
def visit(x,f):
 if isinstance(x,list):
  for y in x:visit(y,f)
 elif isinstance(x,dict):
  for k in index.get(x.get('source_hash',''),[]):
   mentions=sorted(set(re.findall(r'SFT-[A-Z0-9-]+',json.dumps(x))).intersection(by))
   if mentions:entries[k].setdefault('other_references',[]).append(dict(path=f,ids=mentions))
   for field,atoms in x.items():
    if not field.endswith('_atoms') or not isinstance(atoms,list):continue
    for a in atoms:
     if isinstance(a,dict) and a.get('current_v3_claim_ids'):entries[k]['branch_links'].append(dict(path=f,atom=a.get('atom_id'),claims=a['current_v3_claim_ids'],same_strength=a.get('same_strength_closed')))
   for a in x.get('atomic_obligations',[]):
    if isinstance(a,dict):entries[k]['branch_links'].append(dict(path=f,atom=a.get('atomic_obligation_id'),claims=a.get('v3_claim_ids',[]),disposition=a.get('disposition'),resolution=a.get('resolution_kind')))
  for y in x.values():visit(y,f)
for f in git('ls-tree','-r','--name-only',pin,'census','audits').decode().splitlines():
 if f.endswith('_prior_obligations.json') or ('v1_v2' in f and 'atomic' in f and f.endswith('.json')):visit(read(f),f)
for k,x in entries.items():
 ids=set(x['observation_links'])
 for a in x['branch_links']:ids.update(a['claims'] or [])
 x['registry']={i:dict(status=by.get(i,{}).get('lean_status','unmatched'),position=rank.get(i),receipt=by.get(i,{}).get('completion_evidence')) for i in sorted(ids)}
for v in ['V1','V2']:
 rows=[(k,x) for k,x in entries.items() if k.startswith(v)]
 print(v,len(rows),sum(bool(x['registry']) for k,x in rows),'first without these links',next((k for k,x in rows if not x['registry']),None))
 print('first pending',next(((k,i,y['position']) for k,x in rows for i,y in x['registry'].items() if y['position']),None))
save('earlier-links.json',dict(pin=pin,scope='Lookup only. Includes explicit observation IDs and branch atomic obligations joined by exact source hash where the ledger exposes source_hash and atomic_obligations or current_v3_claim_ids on branch atoms. Other references are leads only and can include rejected candidates. An absent link can exist in other records. A registered link does not certify identical statement strength or every original operation.',entries=entries))
print(ready)
