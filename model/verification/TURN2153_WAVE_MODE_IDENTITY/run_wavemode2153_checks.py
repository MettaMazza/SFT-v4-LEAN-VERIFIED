from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'WaveModeIdentityEntryEvidence2153_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_wavemode2153_native.py'],check=True)
subprocess.run(['python3','work/run_wavemode2153_program.py'],check=True)
r=json.load(open(w/'wavemode2153_entry_program_native_build.json'));out=w/'wavemode2153_science_output.json'
with out.open('w')as f, (w/'wavemode2153_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'wavemode2153_ledger.json'));assert a==b
(w/'wavemode2153_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/CrossBranchSynthesis/WaveModeIdentity.lean').read_bytes()).hexdigest(),comparison='Complete original five-field wave-mode identity: source recurrence, longitudinal/transverse/complete role counts and distinct-substances flag.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
