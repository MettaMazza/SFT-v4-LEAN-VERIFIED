from pathlib import Path
import sys,subprocess,json,time
w=Path('work')
while not (w/'tesla2092_validation_native_build.json').exists():time.sleep(5)
assert json.load(open(w/'tesla2092_validation_native_build.json'))['status']=='PASS'
with (w/'tesla2092_validation_output.json').open('w')as out:subprocess.run([sys.executable,'work/build_tesla2092_validation_native.py','--execute'],stdout=out,check=True)
subprocess.run([sys.executable,'work/check_tesla2092_validation.py'],check=True)
