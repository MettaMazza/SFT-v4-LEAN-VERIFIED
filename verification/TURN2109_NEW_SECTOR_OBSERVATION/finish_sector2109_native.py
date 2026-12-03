from pathlib import Path
import json,time,subprocess,sys
w=Path('work')
for name in ['sector2109_direct_native_build.json','sector2109_original_full_validation.json']:
 p=w/name
 while not p.exists():time.sleep(3)
for kind in ['direct','validation']:
 if kind=='validation':subprocess.run([sys.executable,'work/build_sector2109_validation_native.py'],check=True)
 with(w/f'sector2109_{kind}_output.json').open('w')as f:subprocess.run([sys.executable,f'work/build_sector2109_{kind}_native.py','--execute'],stdout=f,check=True)
 subprocess.run([sys.executable,f'work/check_sector2109_{kind}.py'],check=True)
