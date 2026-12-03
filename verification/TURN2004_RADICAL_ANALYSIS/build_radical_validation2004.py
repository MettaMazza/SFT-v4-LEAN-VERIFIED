from pathlib import Path
import os,subprocess,re,json,hashlib
w=Path('work/turn1064_recovery').resolve();tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';os.environ['LEAN_PATH']=str(tc/'lib/lean')+':'+str(w)+':/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean'
for mod in ['RadicalNetworkExperiment','RadicalNetworkValidation']:
 src=w/f'SFT/Chemistry/{mod}.lean';log=Path('work')/f'{mod}2004_build.log'
 with log.open('w') as f:p=subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192','-o',str(src.with_suffix('.olean')),str(src)],stdout=f,stderr=subprocess.STDOUT)
 if p.returncode:print(log.read_text());raise SystemExit(p.returncode)
 names=re.findall(r'^def (\w+)',src.read_text(),re.M);audit=Path('work')/f'{mod}Audit2004.lean';audit.write_text(f'import SFT.Chemistry.{mod}\n'+''.join(f'#print axioms SFT.Chemistry.{mod}.{n}\n' for n in names));log=Path('work')/f'{mod}2004_axioms.log'
 with log.open('w') as f:p=subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192',str(audit)],stdout=f,stderr=subprocess.STDOUT)
 s=log.read_text();assert p.returncode==0 and s.count('does not depend on any axioms')==len(names),s
 print(mod,'PASS',len(names),'axiom-free declarations',flush=True)
