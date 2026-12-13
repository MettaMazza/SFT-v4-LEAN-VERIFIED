"""Register published-source translations in dependency order and retain both provenance identities."""
import hashlib,json
from pathlib import Path
from datetime import datetime,timezone
d=Path('milestone2781');review=d/'review';pin=Path('milestone1500/pinned')
def read(p):return json.loads(Path(p).read_bytes())
def save(p,data):
    p=Path(p);tmp=p.with_suffix('.register-new')
    tmp.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n');tmp.replace(p)
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def append(p,content):
    with Path(p).open('a') as f:f.write(content)
def register(e,order):
    i=e['position'];cid=e['claim'];state=read('CONTINUATION_STATE.json')
    if state['translation_cursor']['position']>=i:return True
    assert state['translation_cursor']['next_position']==i
    published=i<2769
    run=review/f'{i}-published-run.json'
    manifest=read(e['source_evidence'])
    cert=read(pin/manifest['certificate'])
    reg=read(pin/'claims'/cid/'registration.json')
    assert e['source_manifest_required']==cert['source_manifest_hash']
    evidence=[Path(e['compiler_receipt'])]
    if published:
        evidence.append(Path('milestone1500/checks/PublishedReconstruction.json'))
        assert read(review/'execution-source-selection.json')['registration_source_expression']=='self.source_hash'
        pinned=Path('SFT/MathematicsTranslation/PublishedReconstruction.lean').read_text()
        binding=f'| {i} => some {{ ObligationEntry{i}.binding with expectedManifest := "{manifest["observed"]}" }}'
        assert binding in pinned
        if run.is_file():
            result=read(run)
            assert result['published_manifest']==manifest['observed'] and result['independent_passed']
            assert result['certificate_hash']==cert['independent_certificate_hash'],(i,result)
    refs={};paths=[]
    for p in evidence:
        r=read(p);src=Path(r['spec']['src'])
        assert r['exit']==0 and sha(src)==r['spec']['source']
        refs[str(p)]=sha(p);paths.append(str(src))
    cov=read('COVERAGE.json');index={r['claim_id']:r for r in cov['claims']}
    assert all(index[k]['lean_status']!='pending' for k in reg['dependencies'])
    nextId=order[i+1] if i<2781 else None
    sec=i+261;title=f"{sec}. {reg['title']}"
    grammar=reg['candidate_grammar']
    pieces=[title,cid,reg['statement'],e['exact_result'],f'{sec}.1. Candidate grammar and controls',grammar['generator'],grammar['boundary'],
        f"The registered census has {cert['candidate_count']} candidates and {cert['unique_survivor_count']} survivor. The control types are "+', '.join(reg['required_controls'])+'.',
        f'{sec}.2. Independent reconstruction',e['scope']]
    if i<2781:
        pieces.append('The supporting derivation for position '+str(i)+' records all '+str(len(e['steps']))+' steps and '+str(len(e['checks']))+' exact executable checks with their inputs.')
    if published:
        pieces.append('The published V3 factory passes the digest of its declared files into the program. The compiled V4 entry selects that published manifest. The retained V3 independent certificate hash is '+cert['independent_certificate_hash']+'. The historical execution certificate identifies '+manifest['required']+'. The published source manifest identifies '+manifest['observed']+'.')
    if i==2781:
        obs=read(review/'2781-lineage.json')['direct_observational_provenance']
        for ver in ['V1','V2']:
            a=obs[ver];pieces.append(ver+' '+a['artifact']+' at '+a['commit']+' — '+a['role']+'. Registered features: '+', '.join(a['registered_features'])+'.')
    pieces.extend(['Registered dependencies','\n'.join(reg['dependencies']),'Source correspondence',e['source_evidence'],str(review/f'{i}-lineage.json'),*paths,'V3 derivation seal',cert['derivation_seal_hash']])
    content='\n\n'.join(pieces)+'\n'
    paper=Path('ZENODO_PAPER_DRAFT.txt');body=paper.read_text()
    if '\n'+title+'\n' in body:assert content in body
    else:append(paper,'\n\n'+content)
    receipt=d/f'{i}.json'
    save(receipt,dict(position=i,claim=cid,compiled=refs,manifest=e['source_evidence'],section=sec,next=nextId,
        scope=e['scope'],historical_manifest_matches_published=e['source_manifest_matched'],published_execution=str(run) if published and run.is_file() else None))
    row=index[cid];row.update(lean_status='compiled',lean_modules=paths,translation_position=i,translation_evidence=str(receipt))
    sts=[r['lean_status'] for r in index.values()];stamp=datetime.now(timezone.utc).isoformat()
    cov['summary'].update(compiled_translation_only=sts.count('compiled'),pending=sts.count('pending'),translated_entries=i,translation_through_position=i)
    cov['updated_at']=stamp;save('COVERAGE.json',cov)
    state['translation_cursor']=dict(position=i,completed=cid,next=nextId,next_position=i+1 if nextId else None,next_milestone=2781,receipt=str(receipt))
    state['final_source_correspondence'].update(through=i,current=i+1 if nextId else None,next_action='Continue published-source registrations in order.' if nextId else 'Pause at 2781. Historical certificate inputs are retained as an open provenance question.')
    save('CONTINUATION_STATE.json',state)
    append('TIMELINE.txt',f'\n{stamp} Registered published-source translation {i}, {cid}. Manuscript section {sec}. '+(f'Next {i+1}, {nextId}.' if nextId else 'Reached the 2781 milestone.')+'\n')
    print('Registered',i,flush=True)
    return True
if __name__=='__main__':
    order={r['position']:r['id'] for r in read('historical-fidelity/assembly/dependency-order.json')['plan']}
    for e in read(review/'remaining-components.json'):
        if not register(e,order):break
