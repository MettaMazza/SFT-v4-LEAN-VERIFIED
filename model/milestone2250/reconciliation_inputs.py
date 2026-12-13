"""Retain the additional immutable files opened by the two repository validators."""
from pin import raw,sha
from pathlib import Path
import json
d=Path('milestone2250/review')
rec='census/information_science_discipline_current_reconciliation_v18.json'
families=json.loads(raw(rec))['completed_families']
def scalar(x):return json.dumps(x,ensure_ascii=False)
proj=[]
extra=[]
for name,rows in families.items():
 vals=[]
 for row in rows:
  folder='claims/'+row['claim_id']+'/'
  cert,controls=[folder+n+'.json' for n in ('certificate','controls')]
  extra.extend([cert,controls])
  vals.append([row['receipt_hash'],json.loads(raw(cert))['engine_receipt_hash'],len(json.loads(raw(controls))['controls'])])
 proj.append([name,vals])
(d/'validation-receipt-projection.json').write_text(json.dumps(proj,indent=1)+'\n')
for i in [2229,2230,*range(2231,2237)]:
 p=d/f'{i}-runtime.json';r=json.loads(p.read_bytes());known={m['path'] for m in r['manifest']+r['runtime_inventory']}
 for path in extra if i<=2230 else ['census/information_science_discipline_obligations.json']:
  if path in known:continue
  known.add(path);r['runtime_inventory'].append({'path':path,'content_hash':sha(raw(path))});r['runtime_paths'].append(path)
 p.write_text(json.dumps(r,indent=2,ensure_ascii=False)+'\n')
