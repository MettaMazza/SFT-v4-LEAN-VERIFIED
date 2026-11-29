from pathlib import Path
import subprocess,os,re,json,hashlib
w=Path('work');r=w/'turn1064_recovery';tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';env=dict(os.environ,LEAN_PATH=':'.join([str(tc/'lib/lean'),str(r.resolve()),'/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean']))
mods=['StructuralModel','Source'];names=[]
for m in mods:
 p=r/'SFT/EngineeringTranslation'/f'{m}.lean'
 with(w/f'Engineering{m}1830_build.log').open('w')as f:subprocess.run(['python3',str(w/'run_lean_guarded.py'),str(tc/'bin/lean'),'-j1','-M8192','-o',str(p.with_suffix('.olean')),str(p)],env=env,stdout=f,stderr=subprocess.STDOUT,check=True)
 names+=['SFT.EngineeringTranslation.'+m+'.'+n for n in re.findall(r'^(?:def|theorem)\s+(\w+)',p.read_text(),re.M)]
 print(m,'compiled',flush=True)
p=w/'EngineeringSharedAudit1830.lean';p.write_text('\n'.join('import SFT.EngineeringTranslation.'+m for m in mods)+'\n'+'\n'.join('#print axioms '+n for n in names)+'\n')
with(w/'engineering1830_structural_entry_audit.log').open('w')as f:subprocess.run(['python3',str(w/'run_lean_guarded.py'),str(tc/'bin/lean'),'-j1','-M8192',str(p)],env=env,stdout=f,stderr=subprocess.STDOUT,check=True)
s=(w/'engineering1830_structural_entry_audit.log').read_text();assert s.count('does not depend on any axioms')==len(names) and 'depends on axioms'not in s
(w/'engineering1830_structural_entry_audit_report.json').write_text(json.dumps(dict(status='PASS',count=len(names),declarations=names,source_sha256={m:hashlib.sha256((r/'SFT/EngineeringTranslation'/f'{m}.lean').read_bytes()).hexdigest()for m in mods}),indent=2)+'\n');print('PASS',len(names),'empty-axiom declarations')
