from pathlib import Path
import subprocess,time,json
w=Path('work');r=w/'turn1064_recovery'
while True:
 command=subprocess.run(['ps','-p','38192','-o','command='],capture_output=True,text=True).stdout
 if 'work/continue_social_to1273.py'not in command:break
 time.sleep(10)
assert 'Social branch complete at1273' in(w/'continue_social_to1273.py.log').read_text(),'Inspect actual retained Social log; no automatic restart'
c=json.loads((r/'COVERAGE.json').read_text());assert 1273 <= c['summary']['fully_reconstructed_claims'] < 1345
with(w/'continue_engineering_to1345.py.log').open('w')as f:subprocess.run(['python3',str(w/'continue_engineering_to1345.py')],stdout=f,stderr=subprocess.STDOUT,check=True)
print('Engineering sequence complete; continue source dependencies toward1500, no publication pause here.',flush=True)
