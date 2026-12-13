"""Collect the archived V3 evidence for the final review without executing V3."""
from collections import defaultdict
from pin import root,tree,raw,sha,pin,read,dump,P

review=root/'milestone2781/review'
order=read('historical-fidelity/assembly/dependency-order.json')['plan'][-281:]
owners={r['id'] for r in order}
paths=defaultdict(list)
for name in tree:
    if name.startswith('receipts/engine/') and name.endswith('.json'):
        owner=P(name).stem.rsplit('-',1)[0]
        if owner in owners:paths[owner].append(name)

files={};entries=[]
def keep(path):
    if path not in files:files[path]=sha(raw(path))
    return path
for r in order:
    i=r['position'];k=r['id'];folder='claims/'+k+'/'
    lineage=read(review/f'{i}-lineage.json')['entry']
    cert=read(root/'milestone1500/pinned'/lineage['certificate'])
    selected=cert['engine_receipt_path']
    history=[]
    for path in sorted(set(paths[k]+[selected])):
        keep(path)
        a=read(root/'milestone1500/pinned'/path)
        assert a['claim_id']==k
        if path==selected:assert a['receipt_hash']==cert['engine_receipt_hash']
        history.append(dict(path=path,selected=path==selected,**{key:a.get(key) for key in ['receipt_hash','model_admitted','closure_status','external_status','halted_stage','violations']}))
    docs=[keep(folder+n) for n in ['WHY_DERIVATION_CHECK.md','STATUS.md','controls.json','candidate_census.json','elimination_receipt.json','independent_verification.json','correspondence_certificate.json','dependency_trace.json','engine_sealed_boundary_artifacts_v1.json','boundary_verification_view_v1.json'] if folder+n in tree]
    emp=folder+'empirical_validation.json'
    record=dict(position=i,claim=k,certificate=keep(lineage['certificate']),documents=docs,engine_history=history)
    if emp in tree:
        keep(emp)
        evidence=read(root/'milestone1500/pinned'/emp)
        record['empirical_record']={key:evidence.get(key) for key in ('passed','all_rows_preserved','measurements')}
    else:
        record['empirical_record']=None
    entries.append(record)
out=review/'historical-outcomes.json'
tmp=out.with_suffix('.collecting')
tmp.write_text(dump(dict(pin=pin,scope='All archived engine receipts for the 281 claims, including superseded outcomes. Empirical records are linked where present.',files=files,entries=entries)))
tmp.replace(out)
print(len(entries),'claims',len(files),'archived evidence files')
