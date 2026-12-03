from pathlib import Path
import json,time,subprocess,sys
w=Path('work')
for name in ['sector2108_cases_check.json','sector2108_program_report.json','sector2108_native_independent_report.json']:
 p=w/name
 while not p.exists():time.sleep(3)
 assert json.load(open(p))['status']=='PASS'
subprocess.run([sys.executable,'work/register_sector2108.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_sector2108.py'],check=True)
