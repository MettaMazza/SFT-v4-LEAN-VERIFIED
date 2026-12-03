from pathlib import Path
import json,time,subprocess,sys
w=Path('work')
for name in ['vacuum2096_cases_check.json','vacuum2096_program_report.json','vacuum2096_native_independent_report.json']:
 p=w/name
 while not p.exists():time.sleep(3)
 assert json.loads(p.read_text())['status']=='PASS'
subprocess.run([sys.executable,'work/register_vacuum2096.py'],check=True)
subprocess.run([sys.executable,'work/checkpoint_vacuum2096.py'],check=True)
print('Registered1412andfrozen2096;GitHubuploadrequired',flush=True)
