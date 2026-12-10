"""Read-only reconciliation. Missing review logs never change a registration."""
import hashlib,json
from pathlib import Path
h=Path(__file__).resolve().parent
root=h.parent
def read(p):return json.loads(p.read_bytes())
def require(test,key):
 if not test:raise ValueError(key)
c={r['claim_id']:r for r in read(root/'COVERAGE.json')['claims']}
v=read(h/'return/versions.json')['claims']
seen=set()
flagged=changed=0
for line in (h/'return/physics.jsonl').read_text().splitlines():
 x=json.loads(line)['record'];k=x['claim_id'];r=c[k]
 require(k not in seen and r['lean_status']=='complete',k)
 seen.add(k)
 d=read(root/r['completion_evidence'])
 require(any(t.get('claim_id')==k and t.get('status')=='complete' for t in d.get('entries',[d])),k)
 require(r['registration_sha256'].removeprefix('sha256:')==x['registration_sha256'].removeprefix('sha256:'),k)
 require(x['receipt_hash']==v[k]['frozen_receipt'] and r['receipt_hash']==v[k]['registry_receipt'],k)
 changed+=x['receipt_hash']!=r['receipt_hash']
 flagged+=x['unfavorable_or_scope_boundary_retained']
require(seen==set(v),'scope changed')
print(len(seen),'completed physics entries with matching completion evidence, including',flagged,'flagged entries.')
print(changed,'receipt changes accounted for in the version history.')
parents=read(h/'return/parent-evidence.json')['parents']
print(sum(c[k]['lean_status']=='complete' for k in parents),'of',len(parents),'prerequisites registered complete.')
saved={r['claim']:r for r in read(h/'recurrence-evidence.json')}
for p in sorted(h.glob('VacuumRecurrence*.verified.json')):
 d=read(p);k=d['claim'];s=saved.pop(k)
 require(s['seal']==d['seal'] and s['saved_clean_declarations']==d['clean_declarations'],k)
 differences=[f for f,a in d['files'].items() if not (root/f).is_file() or hashlib.sha256((root/f).read_bytes()).hexdigest()!=a]
 print(k,'saved declarations',d['clean_declarations'],'registry',c[k]['lean_status'],'files differing since receipt',differences)
require(not saved,'missing recurrence receipt')
ledger=read(h/'return/proof-ledger.json')
mods={p for k in seen for p in c[k]['lean_modules']}
extra=[r['source'][0] for r in ledger['rows'].values() if r['evidence']=='open']
print(len(extra),'review queries without an indexed report across',len(set(extra)),'files.',len(mods.intersection(extra)),'of those files occur in the registered module lists for this physics set.')
