from pathlib import Path
import os,re,subprocess,hashlib,json
w=Path('work');r=w/'turn1064_recovery';mods=['Retrosynthesis','RetrosynthesisGrammar','RetrosynthesisEvidence','RetrosynthesisAnalysis','RetrosynthesisExperiment','RetrosynthesisValidation','RetrosynthesisResult'];names=[];sources={}
for m in mods:
 p=r/f'SFT/Chemistry/{m}.lean';s=p.read_text();sources[str(p.relative_to(r))]=hashlib.sha256(p.read_bytes()).hexdigest();names += [f'SFT.Chemistry.{m}.'+n for n in re.findall(r'^\s*(?:def|theorem) ([\w.]+)',s,re.M)]
a=w/'ProtectingFullAudit2011.lean';a.write_text(''.join('import SFT.Chemistry.'+m+'\n' for m in mods)+''.join('#print axioms '+n+'\n' for n in names));tc=Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0';env=dict(os.environ,LEAN_PATH=f'{tc}/lib/lean:{r.resolve()}:/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean');log=w/'retrosynthetic2011_full_audit.log'
with log.open('w') as f:p=subprocess.run(['python3','work/run_lean_guarded.py',str(tc/'bin/lean'),'-j1','-M8192',str(a)],env=env,stdout=f,stderr=subprocess.STDOUT)
s=log.read_text();assert p.returncode==0 and s.count('does not depend on any axioms')==len(names),s
for rel,h in sources.items():assert hashlib.sha256((r/rel).read_bytes()).hexdigest()==h
out=dict(status='PASS',declarations=names,count=len(names),axiom_dependencies=[],source_sha256=sources,kernel_witness_equality='SFT.Chemistry.Retrosynthesis.originalTenWitnesses');(w/'retrosynthetic2011_full_audit_report.json').write_text(json.dumps(out,indent=2)+'\n');print('PASS',len(names),'public definitions/theorems across',len(mods),'modules')
