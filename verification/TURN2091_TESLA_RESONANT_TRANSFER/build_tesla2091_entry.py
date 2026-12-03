from pathlib import Path
import os,subprocess,hashlib,re,json
w=Path('work');r=(w/'turn1064_recovery').resolve();tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';env=dict(os.environ,LEAN_PATH=f'{tc}/lib/lean:{r}:/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean');out=Path('/Volumes/One Touch/SFT native runtime/tesla2091_program_native');out.mkdir(exist_ok=True)
for m in ['TeslaResonantTransferEntryWitnesses','TeslaResonantTransferEntryGrammar','TeslaResonantTransferEntryControls','TeslaResonantTransferEntryEvidence']:
 src=r/f'SFT/Physics/{m}.lean';gen=out/f'SFT.Physics.{m}.c';log=w/f'{m}2091_build.log';h=hashlib.sha256(src.read_bytes()).hexdigest()
 with log.open('w') as f:subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192','-R',str(r),'-o',str(src.with_suffix('.olean')),'-c',str(gen.resolve()),str(src)],env=env,stdout=f,stderr=subprocess.STDOUT,check=True)
 assert hashlib.sha256(src.read_bytes()).hexdigest()==h
 (out/f'SFT.Physics.{m}.c.source.json').write_text(json.dumps(dict(source=h,generated=hashlib.sha256(gen.read_bytes()).hexdigest())))
 names=re.findall(r'^(?:def|theorem) (\w+)',src.read_text(),re.M);audit=w/f'{m}Audit2091.lean';audit.write_text(f'import SFT.Physics.{m}\n'+''.join(f'#print axioms SFT.Physics.{m}.{n}\n' for n in names));log=w/f'{m}2091_axioms.log'
 with log.open('w') as f:p=subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192',str(audit)],env=env,stdout=f,stderr=subprocess.STDOUT)
 s=log.read_text();assert p.returncode==0 and s.count('does not depend on any axioms')==len(names),s
 (w/f'{m}2091_audit.json').write_text(json.dumps(dict(status='PASS',module=str(src.relative_to(r)),sha256=h,declarations=names,axiom_dependencies=[]),indent=2)+'\n');print('PASS',m,len(names),'declarations;olean and C generated together',flush=True)
