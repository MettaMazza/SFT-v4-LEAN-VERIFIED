from pathlib import Path
import json,time,subprocess,sys
w=Path('work')
for name in ['sector2101_cases_check.json','sector2101_program_report.json','sector2101_native_independent_report.json']:
 p=w/name
 while not p.exists():time.sleep(3)
 assert json.load(open(p))['status']=='PASS'
subprocess.run([sys.executable,'work/register_sector2101.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_sector2101.py'],check=True)
