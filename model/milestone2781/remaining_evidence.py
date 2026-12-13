"""Index verified components separately from the dependency-ordered registration frontier."""
from pathlib import Path
import json,hashlib
from datetime import datetime,timezone
d=Path('milestone2781');review=d/'review';checks=Path('milestone1500/checks');pinned=Path('milestone1500/pinned')
read=lambda p:json.loads(p.read_bytes())
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
entries=[]
for pos in range(2757,2782):
    record=read(review/f'{pos}-lineage.json')['entry']
    cid=record['claim']; cert=read(pinned/record['certificate'])
    receipt=checks/(f'ObligationEntry{pos}.json' if pos<2781 else 'OnePresentationExecution.json')
    proof=read(receipt);assert proof['exit']==0 and sha(Path(proof['spec']['src']))==proof['spec']['source']
    local=review/f'{pos}-source.json'
    doc={'position':pos,'claim':cid,'compiler_receipt':str(receipt),'compiler_receipt_sha256':sha(receipt),'source_manifest_required':cert['source_manifest_hash'],'source_manifest_matched':local.exists()}
    if pos<2781:
        specPath=pinned/'claims'/cid/('derivation_spec_v1.json' if pos<2769 else 'derivation_spec_v2.json')
        s=read(specPath)
        doc.update(exact_result=cert['exact_result'],steps=s['steps'],checks=s['checks'],specification=str(specPath),scope='Lean checks the registered dependency graph and each finite predicate on its original inputs.')
    else:
        doc.update(exact_result=cert['exact_result'],scope='Lean proves that the 192 candidate identifiers are distinct and precisely the recorded identifier survives. The experimental target is a post-seal comparison with V2.')
    if local.exists(): doc['source_evidence']=str(local)
    else:
        diff=review/f'{pos}-manifest-difference.json';doc['source_evidence']=str(diff);doc['source_manifest_observed']=read(diff)['observed']
    entries.append(doc)
out=review/'remaining-components.json'
out.write_text(json.dumps(entries,indent=2,ensure_ascii=False)+'\n')
paper=Path('ZENODO_PAPER_DRAFT.txt')
heading='Supporting derivations for dependency positions 2,757–2,781'
if heading not in paper.read_text():
    body=[heading,'The following results record compiled components in dependency order. Registration is tracked separately in COVERAGE.json. The twelve reconstruction certificates at positions 2,757–2,768 bind a different source manifest from the recovered execution inputs. Each pair of digests and its path list is retained in the review.']
    for e in entries:
        body.extend([f"Position {e['position']} · {e['claim']}",'Registered result',e['exact_result'],'Lean correspondence',e['scope']])
        if 'steps' in e:
            body.append('Registered derivation')
            for step in e['steps']:
                inputs=step['premises']+step['dependency_claims']+step['check_ids']
                body.append(step['step_id']+' ('+step['rule']+'). '+', '.join(inputs)+' → '+step['conclusion'])
            body.append('Exact checks')
            body.extend(json.dumps(c,ensure_ascii=False,sort_keys=True) for c in e['checks'])
        else:
            body.append('The coverage coordinate has three values. Each of the six differentiation coordinates has two. The 3 × 2⁶ = 192 distinct candidate identifiers contain exactly one survivor, with complete presentation and all six coordinates undifferentiated. V1 supplies the question and semantic language. The separate V2 target compares the sealed result with the three registered observation features.')
        body.extend(['Source correspondence',e['source_evidence'],e['compiler_receipt']])
    with paper.open('a') as f:f.write('\n\n'+'\n\n'.join(body)+'\n')
    with Path('TIMELINE.txt').open('a') as f:f.write('\n'+datetime.now(timezone.utc).isoformat()+' Added supporting derivations for positions 2757–2781 and the per-entry source and Lean evidence index. The ordered registrar keeps its existing frontier.\n')
