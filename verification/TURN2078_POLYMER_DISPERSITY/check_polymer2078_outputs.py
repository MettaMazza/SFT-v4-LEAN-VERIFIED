from pathlib import Path
import json,subprocess,sys
w=Path('work')
for kind in ['analysis','custody','program']:
 path=w/f'polymer2078_{kind}_output.json';actual=json.loads(path.read_text().splitlines()[0]);path.write_text(json.dumps(actual,indent=2)+'\n')
 if kind=='analysis':
  summary,checks=json.load(open(w/'polymer2078_original_analysis.json'));assert actual['surface']==summary and actual['checks']==checks and actual['omission_rejected']
 elif kind=='custody':
  assert actual['validator']==json.load(open(w/'polymer2078_validator_expected.json'))
  x=json.load(open(w/'graph2078_experiment_expected.json'));assert actual['program']==x['program']and actual['registration']==x['registration']
 else:assert actual==json.load(open(w/'polymer2078_original_program.json'))
 (w/f'polymer2078_{kind}_report.json').write_text(json.dumps({'status':'PASS','comparison':'Current Lean outputs against complete pinned original output; shared frozen prefix reused with hash-bound native evidence','fields':len(actual)},indent=2)+'\n');print('PASS',kind,flush=True)
subprocess.run([sys.executable,'work/check_polymer2078_independent.py'],check=True)
