from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'DissipativeCycleEntryEvidence2140_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_cycle2140_native.py'],check=True)
subprocess.run(['python3','work/run_cycle2140_program.py'],check=True)
r=json.load(open(w/'cycle2140_entry_program_native_build.json'));out=w/'cycle2140_science_output.json'
with out.open('w')as f, (w/'cycle2140_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'cycle2140_ledger.json'));assert a==b
(w/'cycle2140_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/SocialCollectiveSystems/DissipativeCycle.lean').read_bytes()).hexdigest(),comparison='Complete original five-field period-two cycle: states, images, partition, balance and One membership.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
