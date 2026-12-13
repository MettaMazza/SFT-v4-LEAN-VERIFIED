from pin import *
from collections import defaultdict,Counter
review=root/'milestone2500/review'
rows=read(review/'translation-order.json')['entries']
ids={e['claim'] for e in rows}
receipts=defaultdict(list)
for p in tree:
 if p.startswith('receipts/engine/') and p.endswith('.json'):
  k=P(p).stem.rsplit('-',1)[0]
  if k in ids:receipts[k].append(p)
records=[];files={};statuses=Counter()
for e in rows:
 cid=e['claim'];folder='claims/'+cid+'/'
 c=get(e['certificate']);current=c['engine_receipt_path']
 variants=sorted(set(receipts[cid]+[current]))
 history=[]
 for path in variants:
  rawbytes=raw(path);a=json.loads(rawbytes);assert a['claim_id']==cid
  files[path]=sha(rawbytes)
  statuses[str(a.get('model_admitted'))]+=1
  history.append(dict(path=path,selected=path==current,**{k:a.get(k) for k in ['receipt_hash','model_admitted','closure_status','external_status','halted_stage','violations']}))
 docs=[]
 for name in ['WHY_DERIVATION_CHECK.md','STATUS.md']:
  path=folder+name
  if path in tree:files[path]=sha(raw(path));docs.append(path)
 ev=get(folder+'empirical_validation.json')
 controls=get(folder+'controls.json')['controls']
 records.append(dict(position=e['position'],claim=cid,certificate=e['certificate'],documents=docs,engine_history=history,archived_empirical_passed=ev['passed'],all_rows_preserved=ev['all_rows_preserved'],measurement_count=len(ev['measurements']),controls=[dict(kind=x['kind'],passed=x['passed']) for x in controls]))
(review/'historical-outcomes.json').write_text(dump(dict(scope='Archived records at the pinned commit. Selection follows the certificate. All matching engine receipt filenames are retained regardless of outcome. Aggregate admission does not classify individual measurements.',pin=pin,files=files,entries=records)))
print(len(records),len(files),statuses)
