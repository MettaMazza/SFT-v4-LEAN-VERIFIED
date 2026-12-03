from pathlib import Path
import json,time,subprocess,sys
w=Path('work')
required=['cases_check','program_report','native_independent_report','analysis_report','custody_report','prefix_reuse']
while not all((w/f'polymer2081_{x}.json').exists()for x in required):time.sleep(5)
for x in required:assert json.load(open(w/f'polymer2081_{x}.json'))['status']=='PASS'
subprocess.run([sys.executable,'work/register_polymer2081.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_polymer2081.py'],check=True)
print('Registered, documented and frozen2081; upload required',flush=True)
