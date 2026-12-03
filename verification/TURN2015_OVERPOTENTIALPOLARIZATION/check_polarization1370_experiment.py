from pathlib import Path
import os,subprocess,json,hashlib,time
w=Path('work');r=w/'turn1064_recovery'
a=json.loads((w/'polarization1370_full_audit_report.json').read_text());assert 'SFT/Chemistry/OverpotentialPolarizationExperiment.lean' in a['source_sha256']
for p,h in a['source_sha256'].items():assert hashlib.sha256((r/p).read_bytes()).hexdigest()==h
env=dict(os.environ,LEAN_PATH='/Users/dolltrading/.elan/toolchains/leanprover--lean4---v4.35.0/lib/lean:'+str(r.resolve())+':/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean')
p=subprocess.run(['python3','work/run_lean_guarded.py','/Users/dolltrading/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean','-j1','-M8192','--run','work/OverpotentialPolarizationExperiment1370.lean'],env=env,capture_output=True,text=True)
(w/'polarization1370_experiment_execution.log').write_text(p.stdout+p.stderr);assert p.returncode==0,p.stdout[-1800:]+p.stderr[-500:]
actual=json.loads(p.stdout);expected=json.loads((w/'polarization1370_experiment_expected.json').read_text());assert actual==expected
(w/'polarization1370_experiment_output.json').write_text(json.dumps(actual,indent=2)+'\n')
(w/'polarization1370_experiment_report.json').write_text(json.dumps(dict(status='PASS',instructions=len(actual["program"]["instructions"]),registration_fields=len(actual["registration"]),source_sha256=a['source_sha256']),indent=2)+'\n');print('PASS full prediction instructions and registration',flush=True)
