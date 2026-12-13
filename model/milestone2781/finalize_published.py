"""Freeze the final edition once the published-source registrations exist."""
from pathlib import Path
from collections import Counter
import json,re,subprocess,sys
from register_final import save,read,d,review,sha
from datetime import datetime,timezone
s=read('CONTINUATION_STATE.json');cov=read('COVERAGE.json')
assert s['translation_cursor']['position']==2781 and cov['summary']['translated_entries']==2781
assert cov['summary']['pending']==0
paper=Path('ZENODO_PAPER_DRAFT.txt');body=paper.read_text()
ordered=read('historical-fidelity/assembly/dependency-order.json')['plan'][-281:]
grammar_sections=Counter(re.findall(r'(?m)^(\d+)\.1\. Candidate grammar and controls$',body))
for r in ordered:
    i=r['position'];e=read(d/f'{i}.json');assert e['claim']==r['id'] and e['section']==i+261
    assert grammar_sections[str(i+261)]==1,(i,grammar_sections[str(i+261)])
old='Local working manuscript through position 2,756, with supporting derivations through 2,781.'
new='Local cumulative manuscript through position 2,781'
if old in body:
    body=body.replace(old,new,1).replace('The next ordered registration is 2,757.','Sections 2762–3042 cover positions 2,501–2,781.',1).replace('The next position is 2,501.','The following sections continue from 2,501.',1)
    tmp=paper.with_suffix('.edition');tmp.write_text(body);tmp.replace(paper)
assert new in body[:900]
s['authorized_action']='Paused at 2781. Published-source translation registration is complete. Historical manifest differences for twelve V3 certificates remain documented.'
save('CONTINUATION_STATE.json',s)
subprocess.run([sys.executable,'milestone2781/review_index.py'],check=True)
index=read(review/'work-index.json')
assert index['counts']=={'compiled':281}
summary={'registered':2781,'new_positions':281,'historical_manifest_exceptions':list(range(2757,2769)),'scopes':cov['summary'],'manuscript_sha256':sha(paper)}
save(review/'final-milestone.json',summary)
with open('TIMELINE.txt','a') as f:f.write('\n'+datetime.now(timezone.utc).isoformat()+' Paused at translation milestone 2781. Sections 2762–3042 and all 281 final tranche receipts are present. Published bindings and historical certificate comparisons are retained separately.\n')
(d/'SFT-2781-cumulative-manuscript.txt').write_bytes(paper.read_bytes())
(d/'TIMELINE-through-2781.txt').write_bytes(Path('TIMELINE.txt').read_bytes())
subprocess.run([sys.executable,'milestone2781/checkpoint_package.py'],check=True)
