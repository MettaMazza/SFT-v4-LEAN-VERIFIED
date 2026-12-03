from pathlib import Path
import subprocess,time,json,sys
w=Path('work')
for kind in ['Grammar','Evidence','Analysis','Experiment','Validation']:
 p=w/f'ElectroanalyticalResponse{kind}2043_audit.json'
 while not p.exists():time.sleep(5)
 assert json.loads(p.read_text())['status']=='PASS'
subprocess.run([sys.executable,'work/audit_electroanalytical2044_full.py'],check=True)
program=subprocess.Popen([sys.executable,'work/build_electroanalytical2043_program_native.py'],stdout=(w/'electroanalytical2043_program_build.log').open('w'),stderr=subprocess.STDOUT)
resolved=subprocess.Popen([sys.executable,'work/build_electroanalytical2044_resolved_native.py'],stdout=(w/'electroanalytical2044_resolved_build.log').open('w'),stderr=subprocess.STDOUT)
assert program.wait()==0
with(w/'electroanalytical2043_program_check.log').open('w')as f:subprocess.run([sys.executable,'work/check_electroanalytical2043_program.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
assert resolved.wait()==0
with(w/'electroanalytical2044_resolved_check.log').open('w')as f:subprocess.run([sys.executable,'work/check_electroanalytical2044_resolved.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
print('PASS current programme/full empirical comparisons',flush=True)
