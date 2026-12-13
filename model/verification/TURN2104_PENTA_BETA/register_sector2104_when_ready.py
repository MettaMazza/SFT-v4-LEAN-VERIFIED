from pathlib import Path
import json,time,subprocess,sys
w=Path('work')
for name in ['sector2104_cases_check.json','sector2104_program_report.json','sector2104_native_independent_report.json']:
 p=w/name
 while not p.exists():time.sleep(3)
 assert json.load(open(p))['status']=='PASS'
subprocess.run([sys.executable,'work/register_sector2104.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_sector2104.py'],check=True)
