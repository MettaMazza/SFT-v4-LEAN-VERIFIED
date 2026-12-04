from pathlib import Path
import os,subprocess,hashlib,re,json
w=Path('work');r=(w/'turn1064_recovery').resolve();tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';env=dict(os.environ,LEAN_PATH=f'{tc}/lib/lean:{r}:/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean');out=Path('/Volumes/One Touch/SFT native runtime/smithprotocol2146_native');out.mkdir(exist_ok=True)
for m in ['SmithiumIdentificationProtocolEntryWitnesses','SmithiumIdentificationProtocolEntryGrammar','SmithiumIdentificationProtocolEntryControls','SmithiumIdentificationProtocolEntryEvidence']:
 src=r/f'SFT/EngineeringTranslation/{m}.lean';gen=out/f'SFT.EngineeringTranslation.{m}.c';log=w/f'{m}2146_build.log';h=hashlib.sha256(src.read_bytes()).hexdigest()
 with log.open('w') as f:subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192','-R',str(src.resolve().parents[2]),'-o',str(src.with_suffix('.olean')),'-c',str(gen.resolve()),str(src)],env=env,stdout=f,stderr=subprocess.STDOUT,check=True)
 assert hashlib.sha256(src.read_bytes()).hexdigest()==h
 (out/f'SFT.EngineeringTranslation.{m}.c.source.json').write_text(json.dumps(dict(source=h,generated=hashlib.sha256(gen.read_bytes()).hexdigest())))

 for ext in ['.olean','.olean.private','.olean.server','.ir']:
  artifact=src.with_suffix(ext);target=Path('/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean/SFT/EngineeringTranslation')/artifact.name
  target.parent.mkdir(parents=True,exist_ok=True)
  if artifact.exists() and not target.exists():target.symlink_to(artifact.resolve())
 names=re.findall(r'^(?:def|theorem) (\w+)',src.read_text(),re.M);audit=w/f'{m}Audit2146.lean';audit.write_text(f'import SFT.EngineeringTranslation.{m}\n'+''.join(f'#print axioms SFT.EngineeringTranslation.{m}.{n}\n' for n in names));log=w/f'{m}2146_axioms.log'
 with log.open('w') as f:p=subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192',str(audit)],env=env,stdout=f,stderr=subprocess.STDOUT)
 s=log.read_text();assert p.returncode==0 and s.count('does not depend on any axioms')==len(names),s
 (w/f'{m}2146_audit.json').write_text(json.dumps(dict(status='PASS',module=str(src.relative_to(r)),sha256=h,declarations=names,axiom_dependencies=[]),indent=2)+'\n');print('PASS',m,len(names),'declarations;olean and C generated together',flush=True)
