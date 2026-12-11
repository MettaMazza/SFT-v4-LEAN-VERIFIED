"""Resume only at the saved dependency cursor and stop at 2,000."""
import os,sys,time,subprocess,fcntl,json
from datetime import datetime,timezone
from pathlib import Path
d=Path(__file__).resolve().parent;root=d.parent
os.chdir(root)
def read(p):return json.loads(p.read_bytes())
def save(p,x):
 t=p.with_suffix('.next');t.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n');t.replace(p)
def note(s):
 with (root/'TIMELINE.txt').open('a') as f:f.write('\n'+datetime.now(timezone.utc).isoformat()+' '+s+'\n')
def cursor():return read(root/'CONTINUATION_STATE.json')['translation_cursor']['next_position']
families=[(1828,'calc'),(1844,'anal'),(1856,'eqn'),(1866,'meas'),(1882,'prob'),(1898,'opt'),(1910,'dyn'),(1926,'logic'),(1938,'cat'),(1950,'num'),(1960,'symb'),(1968,'xint'),(1980,'valid'),(1986,'hand'),(2000,'representation')]
def main():
 lock=(d/'continuation.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
 if cursor()<1817:raise RuntimeError('The preceding registered range must finish first.')
 from manuscript import upgrade_existing
 upgrade_existing()
 for high,fam in families:
  if cursor()>high:continue
  log=d/(fam+'-continuation.log')
  with log.open('a') as f:
   subprocess.run([sys.executable,str(d/(fam+'_record.py'))],stdout=f,stderr=subprocess.STDOUT,check=True)
  assert cursor()==high+1,(fam,cursor())
 assert cursor()==2001
 from compile_new import out,stage,sha,check
 import re
 src=d/'review/Run.lean';refs={m:sha(stage/(m.replace('.','/')+'.olean')) for m in re.findall(r'(?m)^import (SFT\.\S+)',src.read_text())}
 assert len(refs)==259
 check('Review2000Run',src,refs,[src])
 p=root/'ZENODO_PAPER_DRAFT.txt';body=p.read_text();old='Edition 0.8 covers positions 1–1,750 of 2,781. The working manuscript continues from position 1,751 in section 2012.'
 new='The current manuscript translates positions 1–2,000 of 2,781. Sections 2012–2261 extend the corrected 1,750 edition. Entry 2,001 is the next dependency-order position.'
 if old in body:
  assert body.count(old)==1
  p.write_text(body.replace(old,new,1))
 else:assert new in body
 statePath=root/'CONTINUATION_STATE.json';s=read(statePath)
 if s['translation_milestone_2000']['state']!='paused':
  s['authorized_action']='Pause at 2,000. Await author instruction before entry 2,001 or publication.'
  s['translation_milestone_2000']['state']='paused'
  save(statePath,s)
  note('The cumulative manuscript reaches section 2261. Entry 2,000 and the integrated Lean review driver compiled. Scientific continuation pauses before position 2,001.')
 save(d/'review/translation-state.json',dict(translation_position=2000,next_position=2001,next=s['translation_cursor']['next'],baseline_edition='10.5281/zenodo.25092277',coverage=read(root/'COVERAGE.json')['summary'],earlier_sources=read(d/'review/earlier-evidence.json')['summary']))
 from package import main as package
 package()
if __name__=='__main__':main()
