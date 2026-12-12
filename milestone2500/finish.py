"""Freeze the local cumulative edition after the new integration driver compiles."""
from datetime import datetime, timezone
from pathlib import Path
import json,re
from compile_new import root,stage,sha,check
from package import main as package

d=root/'milestone2500'
def read(p):return json.loads(p.read_bytes())
def write(p,x):
 tmp=p.with_suffix('.pending');tmp.write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n');tmp.replace(p)
def main():
 statePath=root/'CONTINUATION_STATE.json';state=read(statePath);cur=state['translation_cursor']
 assert cur['position']==2500 and cur['next_position']==2501 and cur['next_milestone']==2500
 run=d/'review/Run.lean';imports=re.findall(r'(?m)^import (SFT\.\S+)',run.read_text())
 assert len(set(m for m in imports if m.endswith(('Native','NativeBound'))))==250
 refs={m:sha(stage/(m.replace('.','/')+'.olean')) for m in imports}
 check('Review2500Run',run,refs,[run])
 paper=root/'ZENODO_PAPER_DRAFT.txt';body=paper.read_text()
 first='Edition 0.10 · 12 December 2026 · DOI 10.5281/zenodo.25115111'
 heading='Cumulative manuscript through position 2,500'
 if heading not in body[:1300]:
  assert first in body[:500] and body.count('Cumulative manuscript through position 2,250')==1
  body=body.replace(first,'Local milestone edition 0.11 · 12 December 2026',1).replace('Cumulative manuscript through position 2,250',heading+'\n\nPublished edition 0.10 · 12 December 2026 · DOI 10.5281/zenodo.25115111',1)
  body=body.replace('The next position is 2,251.','Sections 2512–2761 translate positions 2,251–2,500. The next position is 2,501.',1)
  # Typeset the cardinalities of the restricted hypothesis families.
  body=body.replace(r'|\mathcal H|_{P_1}|=2,\qquad |\mathcal H|_{P_3}|<8.',r'|\{h|_{P_1}:h\in\mathcal H\}|=2,\qquad |\{h|_{P_3}:h\in\mathcal H\}|<8.')
  tmp=paper.with_suffix('.milestone-stage');tmp.write_text(body);tmp.replace(paper)
 for n in range(2512,2762):
  assert len(re.findall(r'(?m)^'+str(n)+r'\.1\. Candidate grammar and controls$',body))==1,n
 state['authorized_action']='Paused at 2,500. Await author instruction before position 2,501 or publication.'
 state['translation_milestone_2500']=dict(state='paused',start=2251,end=2500,previous_receipt='milestone2250/package-receipt.json',review='milestone2500/review')
 write(statePath,state)
 with (root/'TIMELINE.txt').open('a') as f:
  f.write('\n'+datetime.now(timezone.utc).isoformat()+f" Reached translation position 2,500, {cur['completed']}. Sections 2512–2761 are in the cumulative manuscript. The new integrated review driver compiled. Paused before 2,501, {cur['next']}.\n")
 write(d/'review/translation-state.json',dict(translation_position=2500,next_position=2501,next=cur['next'],previous_edition='10.5281/zenodo.25115111',coverage=read(root/'COVERAGE.json')['summary'],earlier_sources=read(d/'review/earlier-evidence.json')['summary']))
 package()
if __name__=='__main__':main()
