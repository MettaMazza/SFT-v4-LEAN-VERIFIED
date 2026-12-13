from pathlib import Path
import subprocess,time,json,sys
w=Path('work')
for kind in ['Grammar','Evidence','Analysis']:
 p=w/f'AnalyticalPerformanceBudget{kind}2047_audit.json'
 while not p.exists():time.sleep(5)
 assert json.loads(p.read_text())['status']=='PASS'
with(w/'performance2047_rest_build.log').open('w')as f:subprocess.run([sys.executable,'work/build_performance2047_rest.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
subprocess.run([sys.executable,'work/audit_performance2048_full.py'],check=True)
program=subprocess.Popen([sys.executable,'work/build_performance2047_program_native.py'],stdout=(w/'performance2047_program_build.log').open('w'),stderr=subprocess.STDOUT)
resolved=subprocess.Popen([sys.executable,'work/build_performance2048_resolved_native.py'],stdout=(w/'performance2048_resolved_build.log').open('w'),stderr=subprocess.STDOUT)
assert program.wait()==0
with(w/'performance2047_program_check.log').open('w')as f:subprocess.run([sys.executable,'work/check_performance2047_program.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
assert resolved.wait()==0
with(w/'performance2048_resolved_check.log').open('w')as f:subprocess.run([sys.executable,'work/check_performance2048_resolved.py'],stdout=f,stderr=subprocess.STDOUT,check=True)
print('PASS current programme/full empirical comparisons',flush=True)
