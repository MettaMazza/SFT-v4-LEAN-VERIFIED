from pathlib import Path
import os,subprocess,json,hashlib,re
w=Path('work');src=w/'RamanExternalReplay2026.lean';audit=w/'RamanExternalReplayAudit2026.lean';audit.write_text(src.read_text()+'\n#print axioms replay\n#print axioms fromBits\n#print axioms SFT.Applications.Discovery.FloatText.repr\n')
tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';env=dict(os.environ,LEAN_PATH=str(tc/'lib/lean')+':'+str((w/'turn1064_recovery').resolve())+':/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean')
p=subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192',str(audit)],env=env,capture_output=True,text=True);(w/'raman2026_external_axioms.log').write_text(p.stdout+p.stderr);assert p.returncode==0,p.stdout+p.stderr
result={}
for name,deps in re.findall(r"'([^']+)' depends on axioms: \[([^]]*)\]",p.stdout):result[name]=[s.strip()for s in deps.split(',')]
for name in re.findall(r"'([^']+)' does not depend on any axioms",p.stdout):result[name]=[]
assert 'replay'in result
(w/'raman2026_external_audit.json').write_text(json.dumps(dict(status='PASS',scope='Actual dependencies of downstream numerical host-library calls; not an axiom-free mathematical derivation',source_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),declarations=result),indent=2)+'\n');print(json.dumps(result),flush=True)
