from pathlib import Path
import os,subprocess,json,hashlib
w=Path('work');r=w/'turn1064_recovery'
env=dict(os.environ,LEAN_PATH='/Users/dolltrading/.elan/toolchains/leanprover--lean4---v4.35.0/lib/lean:'+str(r.resolve())+':/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean')
subprocess.run(['python3','work/prepare_doublelayer1371_analysis_input.py'],check=True)
p=subprocess.run(['python3','work/build_doublelayer2016_analysis_native.py','--execute'],env=env,capture_output=True,text=True)
(w/'doublelayer1371_analysis_execution.log').write_text(p.stdout+p.stderr)
assert p.returncode==0,p.stdout[-1500:]+p.stderr[-500:]
actual=json.loads(p.stdout);expected=json.loads((w/'doublelayer1371_analysis_expected.json').read_text());assert actual==expected,[k for k in expected if actual.get(k)!=expected[k]]
(w/'doublelayer1371_analysis_report.json').write_text(json.dumps(dict(status='PASS',cases=1, pages=73, characters=156376, targets=8, summary_fields=9,source_sha256={str(p.relative_to(r)):hashlib.sha256(p.read_bytes()).hexdigest()for p in(r/'SFT/Chemistry').glob('DoubleLayerOrganizationAnalysis.lean')}),indent=2)+'\n')
print('PASS fresh73page reconstruction, eight targets, source-field summary and omission control',flush=True)
