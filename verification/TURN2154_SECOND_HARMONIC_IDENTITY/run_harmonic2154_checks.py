from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'SecondHarmonicIdentityEntryEvidence2154_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_harmonic2154_native.py'],check=True)
subprocess.run(['python3','work/run_harmonic2154_program.py'],check=True)
r=json.load(open(w/'harmonic2154_entry_program_native_build.json'));out=w/'harmonic2154_science_output.json'
with out.open('w')as f, (w/'harmonic2154_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science'],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'harmonic2154_ledger.json'));assert a==b
(w/'harmonic2154_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/CrossBranchSynthesis/SecondHarmonicIdentity.lean').read_bytes()).hexdigest(),comparison='Complete original three-field second-harmonic identity: four original triples, full doubling check and two-copy count.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
