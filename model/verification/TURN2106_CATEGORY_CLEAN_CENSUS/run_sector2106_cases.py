from pathlib import Path
import os,subprocess,json,hashlib
w=Path('work');r=(w/'turn1064_recovery').resolve();tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';env=dict(os.environ,LEAN_PATH=f'{tc}/lib/lean:{r}:/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean')
with (w/'sector2106_cases_native.json').open('w')as out,(w/'sector2106_cases_run.log').open('w')as err:
 p=subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192','--run',str(r/'SectorProgram2106.lean')],env=env,stdout=out,stderr=err)
assert p.returncode==0,(w/'sector2106_cases_native.json').read_text()[:2000]
# The guard writes a final resource-receipt line after the Lean output.
raw=(w/'sector2106_cases_native.json').read_text();actual=json.loads(next(line for line in raw.splitlines() if line.startswith("[{")));expected=json.loads((w/'sector2106_cases_expected.json').read_text());assert actual==expected
(w/'sector2106_cases_check.json').write_text(json.dumps({'status':'PASS','cases':len(expected),'source_sha256':hashlib.sha256((r/'SFT/Physics/CategoryCleanParticleCensus.lean').read_bytes()).hexdigest(),'method':'current Lean program, exact output against pinned V3'},indent=2)+'\n');print('PASS',len(expected),'exact Lean/V3 outcomes')
