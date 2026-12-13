from pathlib import Path
import subprocess,time,json,sys
w=Path('work')
for kind in ['Grammar','Evidence','Analysis']:
 p=w/f'MultimodalMolecularIdentity{kind}2045_audit.json'
 while not p.exists():time.sleep(5)
 assert json.loads(p.read_text())['status']=='PASS'
with(w/'multimodal2045_rest_build.log').open('w')as f:subprocess.run([sys.executable,'work/build_multimodal2045_rest.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
subprocess.run([sys.executable,'work/audit_multimodal2046_full.py'],check=True)
program=subprocess.Popen([sys.executable,'work/build_multimodal2045_program_native.py'],stdout=(w/'multimodal2045_program_build.log').open('w'),stderr=subprocess.STDOUT)
resolved=subprocess.Popen([sys.executable,'work/build_multimodal2046_resolved_native.py'],stdout=(w/'multimodal2046_resolved_build.log').open('w'),stderr=subprocess.STDOUT)
assert program.wait()==0
with(w/'multimodal2045_program_check.log').open('w')as f:subprocess.run([sys.executable,'work/check_multimodal2045_program.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
assert resolved.wait()==0
with(w/'multimodal2046_resolved_check.log').open('w')as f:subprocess.run([sys.executable,'work/check_multimodal2046_resolved.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
print('PASS current programme/full empirical comparisons',flush=True)
