from pathlib import Path
import subprocess,time,json
w=Path('work');pid=52876
while True:
 p=subprocess.run(['ps','-p',str(pid),'-o','command='],capture_output=True,text=True)
 if p.returncode!=0 or 'finalize_property2072_connectivity.py'not in p.stdout:break
 time.sleep(3)
report=json.loads((w/'property2072_cases_report.json').read_text());assert report['status']=='PASS'and report['explicit_well_founded_equations']
for script in ['check_property2072.py','register_property2072.py','checkpoint_property2072.py']:
 subprocess.run(['python3',str(w/script)],check=True)
print('Verified scientific checkpoint2072 frozen and ready for GitHub upload',flush=True)
