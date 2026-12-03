from pathlib import Path
import json,time,subprocess,sys
w=Path('work')
for name in ['sector2106_cases_check.json','sector2106_program_report.json','sector2106_native_independent_report.json']:
 p=w/name
 while not p.exists():time.sleep(3)
 assert json.load(open(p))['status']=='PASS'
subprocess.run([sys.executable,'work/register_sector2106.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_sector2106.py'],check=True)
