from pathlib import Path
import json,time,subprocess,sys
w=Path('work');p=w/'vacuum2100_direct_streaming_native_build.json'
while not p.exists():time.sleep(3)
assert json.load(open(p))['status']=='PASS'
for kind,receipt in [('validation_streaming','vacuum2100_validation_streaming_native_build.json'),('entry','vacuum2100_entry_program_native_build.json')]:
 if not (w/receipt).exists():subprocess.run([sys.executable,f'work/build_vacuum2100_{kind}_native.py'],check=True)
for kind in ['direct','validation']:
 with(w/f'vacuum2100_{kind}_output.json').open('w')as f:subprocess.run([sys.executable,f'work/build_vacuum2100_{kind}_streaming_native.py','--execute'],stdout=f,check=True)
 subprocess.run(['work/nuchem1108_env/bin/python',f'work/check_vacuum2100_{kind}.py',f'work/vacuum2100_{kind}_output.json'],check=True)
subprocess.run([sys.executable,'work/check_vacuum2100_entry_current.py'],check=True)
print('PASS all native operational, custody and programme comparisons',flush=True)
