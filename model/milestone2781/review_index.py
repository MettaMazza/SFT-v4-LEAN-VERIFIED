"""Write a dated review index from the registrar's durable cursor and per-entry receipts."""
from collections import Counter
from datetime import datetime, timezone
import json
from pathlib import Path

def read(p):return json.loads(Path(p).read_bytes())
dest=Path('milestone2781');review=dest/'review'
cursor=read('CONTINUATION_STATE.json')['translation_cursor']
order=read('historical-fidelity/assembly/dependency-order.json')['plan'][-281:]
components={e['position']:e for e in read(review/'remaining-components.json')} if (review/'remaining-components.json').exists() else {}
entries=[]
for r in order:
    pos=r['position'];claim=r['id']
    src=review/f'{pos}-source.json';diff=review/f'{pos}-manifest-difference.json'
    lineage=review/f'{pos}-lineage.json'
    row=dict(position=pos,claim=claim,dependencies=r['dependencies'],lineage=str(lineage))
    if src.is_file():row['source_manifest']=str(src)
    elif diff.is_file():row['source_manifest_difference']=str(diff)
    if pos<=cursor['position']:
        receipt=dest/f'{pos}.json'
        evidence=read(receipt)
        assert evidence['position']==pos and evidence['claim']==claim
        row.update(state='compiled',receipt=str(receipt),section=evidence['section'])
    elif pos==cursor.get('next_position'):
        row['state']='next'
    else:row['state']='pending'
    if pos>=2757 and (review/'remaining-components.json').exists():
        detail=components[pos]
        row['compiled_component_receipt']=detail['compiler_receipt']
        row['source_manifest_matched']=detail['source_manifest_matched']
        if pos>cursor['position']:
            row['ordered_next']=pos==cursor.get('next_position')
            row['state']='awaiting prior registration' if detail['source_manifest_matched'] else 'source manifest discrepancy'
    entries.append(row)
out=review/'work-index.json'
tmp=out.with_suffix('.new')
tmp.write_text(json.dumps(dict(as_of=datetime.now(timezone.utc).isoformat(),milestone=2781,cursor=cursor,
    counts=dict(Counter(r['state'] for r in entries)),entries=entries),indent=2,ensure_ascii=False)+'\n')
tmp.replace(out)
