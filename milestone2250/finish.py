"""Freeze the 2,250 manuscript and review after the last native wrapper compiles."""
import json,re
from datetime import datetime,timezone
from pathlib import Path
from compile_new import root,stage,sha,check
from package import main as package
d=root/'milestone2250'
def read(p):return json.loads(p.read_bytes())
def write(p,x):
 t=p.with_suffix('.next');t.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n');t.replace(p)
def main():
 state=root/'CONTINUATION_STATE.json';s=read(state);cur=s['translation_cursor']
 assert cur['position']==2250 and cur['next_position']==2251
 src=d/'review/Run.lean'
 refs={m:sha(stage/(m.replace('.','/')+'.olean')) for m in re.findall(r'(?m)^import (SFT\.\S+)',src.read_text())}
 assert len([m for m in refs if m.endswith('Native')])==250
 check('Review2250Run',src,refs,[src])
 p=root/'ZENODO_PAPER_DRAFT.txt';body=p.read_text()
 old='Working manuscript toward position 2,250';new='Cumulative manuscript through position 2,250'
 if old in body:
  assert body.count(old)==1
  body=body.replace(old,new,1)
  body=body.replace('The current manuscript continues in dependency order from position 2,001 at section 2262. Each completed derivation has its own section and compilation receipt.','Sections 2262–2511 translate positions 2,001–2,250 in dependency order. The next position is 2,251. Each derivation has its own section and compilation receipt.',1)
  p.write_text(body)
 else:assert new in body
 if s['translation_milestone_2250']['state']!='paused':
  s['authorized_action']='Paused at 2,250. Await author instruction before entry 2,251 or publication.'
  s['translation_milestone_2250']['state']='paused'
  write(state,s)
  with (root/'TIMELINE.txt').open('a') as f:f.write('\n'+datetime.now(timezone.utc).isoformat()+' Reached position 2,250 and manuscript section 2511. The integrated review driver compiled. Paused before 2,251 for the milestone report.\n')
 write(d/'review/translation-state.json',dict(translation_position=2250,next_position=2251,next=cur['next'],baseline_edition='10.5281/zenodo.25108214',coverage=read(root/'COVERAGE.json')['summary'],earlier_sources=read(d/'review/earlier-evidence.json')['summary']))
 package()
if __name__=='__main__':main()
