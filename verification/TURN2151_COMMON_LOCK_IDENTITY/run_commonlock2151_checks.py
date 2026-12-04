from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'CommonLockIdentityEntryEvidence2151_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_commonlock2151_native.py'],check=True)
subprocess.run(['python3','work/run_commonlock2151_program.py'],check=True)
r=json.load(open(w/'commonlock2151_entry_program_native_build.json'));out=w/'commonlock2151_science_output.json'
with out.open('w')as f, (w/'commonlock2151_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'commonlock2151_ledger.json'));assert a==b
(w/'commonlock2151_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/CrossBranchSynthesis/CommonLockIdentity.lean').read_bytes()).hexdigest(),comparison='Complete original four-field lock identity: preimages, common image, partition and substance-identity flag.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
