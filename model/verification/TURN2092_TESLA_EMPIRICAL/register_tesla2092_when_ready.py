from pathlib import Path
import json,time,subprocess,sys
w=Path('work')
while not (w/'tesla2092_direct_output.json').exists() or not (w/'tesla2092_direct_output.json').stat().st_size:time.sleep(5)
subprocess.run(['work/nuchem1108_env/bin/python','work/check_tesla2092_direct.py'],check=True)
required=['program_report','native_independent_report','direct_check','validation_check']
while not all((w/f'tesla2092_{x}.json').exists()for x in required):time.sleep(5)
for x in required:assert json.load(open(w/f'tesla2092_{x}.json'))['status']=='PASS'
subprocess.run([sys.executable,'work/register_tesla2092.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_tesla2092.py'],check=True)
print('Registered, documented and frozen2092; upload required',flush=True)
