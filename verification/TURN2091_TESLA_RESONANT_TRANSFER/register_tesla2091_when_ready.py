from pathlib import Path
import json,time,subprocess,sys
w=Path('work');required=['cases_check','program_report','native_independent_report']
while not all((w/f'tesla2091_{x}.json').exists()for x in required):time.sleep(5)
for x in required:assert json.load(open(w/f'tesla2091_{x}.json'))['status']=='PASS'
assert json.load(open(w/'tesla2091_predecessor_final_bindings.json'))['status']=='PASS'
subprocess.run([sys.executable,'work/register_tesla2091.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_tesla2091.py'],check=True)
print('Registered, documented and frozen2091; upload required',flush=True)
