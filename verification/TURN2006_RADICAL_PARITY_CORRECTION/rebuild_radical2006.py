from pathlib import Path
import os,subprocess
w=Path('work');r=(w/'turn1064_recovery').resolve();tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';env=dict(os.environ,LEAN_PATH=f'{tc}/lib/lean:{r}:/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean')
for m in ['RadicalNetworkGrammar','RadicalNetworkEvidence','RadicalNetworkExperiment','RadicalNetworkValidation']:
 p=r/f'SFT/Chemistry/{m}.lean'
 with (w/f'{m}2006_rebuild.log').open('w') as f:subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192','-o',str(p.with_suffix('.olean')),str(p)],env=env,stdout=f,stderr=subprocess.STDOUT,check=True)
 print('BUILT',m,flush=True)
subprocess.run(['python3','work/audit_radical2004_full.py'],check=True)
subprocess.run(['python3','work/build_radical2006_program_native.py'],check=True)
subprocess.run(['python3','work/check_radical2006_program.py'],check=True)
