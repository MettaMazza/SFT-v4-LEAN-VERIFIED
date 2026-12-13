from pathlib import Path
import subprocess,json,sys
w=Path('work')
assert json.load(open(w/'DegreeOfPolymerizationAnalysis2075_audit.json'))['axiom_dependencies']==[]
for script in ['build_polymer2075_analysis_native.py','build_polymer2075_bindings.py','build_polymer2075_custody_native.py']:
 with (w/(script[:-3]+'_final.log')).open('w')as f:subprocess.run([sys.executable,str(w/script)],stdout=f,stderr=subprocess.STDOUT,check=True)
# Launch exactly the two already prepared independent executables, bounded by the existing gate.
children=[]
for kind in ['analysis','custody']:
 out=(w/f'polymer2075_{kind}_output.json').open('w');err=(w/f'polymer2075_{kind}_run.log').open('w')
 p=subprocess.Popen([sys.executable,str(w/f'build_polymer2075_{kind}_native.py'),'--execute'],stdout=out,stderr=err);children.append((kind,p,out,err))
 print('START',kind,p.pid,flush=True)
for kind,p,out,err in children:
 rc=p.wait();out.close();err.close();assert rc==0,(kind,rc)
 path=w/f'polymer2075_{kind}_output.json';raw=path.read_text();actual=json.loads(raw.splitlines()[0]);path.write_text(json.dumps(actual,indent=2)+'\n')
 if kind=='analysis':
  summary,checks=json.load(open(w/'polymer2075_original_analysis.json'));assert actual['surface']==summary and actual['checks']==checks and actual['omission_rejected']
 else:
  assert actual['validator']==json.load(open(w/'polymer2075_validator_expected.json'))
  x=json.load(open(w/'graph2075_experiment_expected.json'));assert actual['program']==x['program']and actual['registration']==x['registration']
 (w/f'polymer2075_{kind}_report.json').write_text(json.dumps({'status':'PASS','comparison':'Full original pinned source output; current native Lean executable','fields':len(actual)},indent=2)+'\n');print('PASS',kind,flush=True)
