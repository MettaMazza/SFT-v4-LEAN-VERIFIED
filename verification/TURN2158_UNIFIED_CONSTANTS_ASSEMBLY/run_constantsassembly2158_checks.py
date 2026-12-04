from pathlib import Path
import json,subprocess,time,hashlib
w=Path('work');p=w/'UnifiedConstantsAssemblyEntryEvidence2158_audit.json'
while not p.exists():
 time.sleep(3)
a=json.loads(p.read_text());assert a['status']=='PASS'
subprocess.run(['python3','work/build_constantsassembly2158_native.py'],check=True)
subprocess.run(['python3','work/run_constantsassembly2158_program.py'],check=True)
r=json.load(open(w/'constantsassembly2158_entry_program_native_build.json'));out=w/'constantsassembly2158_science_output.json'
with out.open('w')as f, (w/'constantsassembly2158_science_run.log').open('w')as log:subprocess.run(['python3','work/run_lean_guarded.py',r['executable'],'science',str((w/'pinned1312/census/cross_branch_synthesis_prior_input_v1.json').resolve())],stdout=f,stderr=log,check=True)
a=json.loads(out.read_text());b=json.load(open(w/'constantsassembly2158_ledger.json'));assert a==b
(w/'constantsassembly2158_science_report.json').write_text(json.dumps(dict(status='PASS',cases=1,source_sha256=hashlib.sha256((w/'turn1064_recovery/SFT/CrossBranchSynthesis/UnifiedConstantsAssembly.lean').read_bytes()).hexdigest(),comparison='Exact original Unified Constants synthesis witnesses, freshly bound frozen-input hash and retained complete original constant-object checks.'),indent=2)+'\n');print('PASS exact ignition source operations',len(a),flush=True)
