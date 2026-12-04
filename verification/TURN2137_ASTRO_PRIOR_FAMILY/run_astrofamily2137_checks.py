from pathlib import Path
import json,time,subprocess
w=Path('work');p=w/'PriorReturnFamilyEntryEvidence2137_audit.json'
while not p.exists():time.sleep(3)
assert json.load(open(p))['status']=='PASS'
subprocess.run(['python3','work/build_astrofamily2137_native.py'],check=True)
subprocess.run(['python3','work/run_astrofamily2137_program.py'],check=True)
