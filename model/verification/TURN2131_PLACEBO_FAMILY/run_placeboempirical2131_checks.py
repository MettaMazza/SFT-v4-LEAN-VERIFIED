from pathlib import Path
import json,time,subprocess
w=Path('work');p=w/'PlaceboFamilyEntryEvidence2131_audit.json'
while not p.exists():time.sleep(3)
assert json.load(open(p))['status']=='PASS'
subprocess.run(['python3','work/build_placeboempirical2131_native.py'],check=True)
subprocess.run(['python3','work/run_placeboempirical2131_program.py'],check=True)
