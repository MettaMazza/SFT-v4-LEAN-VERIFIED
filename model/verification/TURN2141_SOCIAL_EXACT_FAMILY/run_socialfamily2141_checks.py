from pathlib import Path
import json,time,subprocess
w=Path('work');p=w/'ExactSocialFamilyEntryEvidence2141_audit.json'
while not p.exists():time.sleep(3)
assert json.load(open(p))['status']=='PASS'
subprocess.run(['python3','work/build_socialfamily2141_native.py'],check=True)
subprocess.run(['python3','work/run_socialfamily2141_program.py'],check=True)
