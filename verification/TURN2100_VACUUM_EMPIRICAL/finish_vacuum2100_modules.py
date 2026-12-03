from pathlib import Path
import time,subprocess,sys,json
w=Path('work')
p=w/'VacuumFamilyObservationEvidence2100_audit.json'
while not p.exists():time.sleep(3)
assert json.load(open(p))['status']=='PASS'
for script in ['build_vacuum2100_experiment.py','build_vacuum2100_validation.py']:subprocess.run([sys.executable,str(w/script)],check=True)
