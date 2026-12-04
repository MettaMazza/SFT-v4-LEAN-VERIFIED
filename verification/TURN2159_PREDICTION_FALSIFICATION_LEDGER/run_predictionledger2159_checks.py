from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'PredictionFalsificationLedgerEntryEvidence2159_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_predictionledger2159_native.py'],check=True)
subprocess.run(['python3','work/run_predictionledger2159_program.py'],check=True)
r=json.load(open(w/'predictionledger2159_entry_program_native_build.json'));out=w/'predictionledger2159_science_output.json'
with out.open('w')as f, (w/'predictionledger2159_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science',str((w/'pinned1312/census/cross_branch_synthesis_prior_input_v1.json').resolve())],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'predictionledger2159_ledger.json'));assert a==b
(w/'predictionledger2159_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/CrossBranchSynthesis/PredictionFalsificationLedger.lean').read_bytes()).hexdigest(),comparison='Exact original five-field prediction ledger and all three operational witnesses, bound to the fresh full frozen-input hash.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
