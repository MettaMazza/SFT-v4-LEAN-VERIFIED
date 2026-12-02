from pathlib import Path
import subprocess,time,json,sys
w=Path('work');r=w/'turn1064_recovery';cid='SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012'
while True:
 command=subprocess.run(['ps','-p','76489','-o','command='],capture_output=True,text=True).stdout
 if 'work/engineering_after_social1830.py'not in command:break
 time.sleep(10)
assert 'Engineering sequence complete' in(w/'engineering_after_social1830.log').read_text(),'Inspect actual terminal Engineering outcome; preserve completed work'
s=json.loads((r/'CONTINUATION_STATE.json').read_text());c=json.loads((r/'COVERAGE.json').read_text());e=next(x for x in c['claims']if x['claim_id']==cid)
if e['lean_status']=='complete':print('Pericyclic already registered; no repeat',flush=True);sys.exit(0)
assert s['scientific_cursor']['next']==cid,'Continue actual recorded cursor; no inferred registration'
subprocess.run([sys.executable,'work/register_pericyclic1945.py'],check=True)
print('Pericyclic registered using retained complete verification; continue actual next source toward1500',flush=True)
