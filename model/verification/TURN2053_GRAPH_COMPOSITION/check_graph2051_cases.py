from pathlib import Path
import json,subprocess,sys,hashlib
w=Path('work');r=w/'turn1064_recovery';a=json.loads((w/'MolecularGraphCanonical2051_audit.json').read_text());assert a['status']=='PASS'and a['axiom_dependencies']==[];assert hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256']
with(w/'graph2051_cases_output.json').open('w')as out,(w/'graph2051_cases_execution.log').open('w')as err:subprocess.run([sys.executable,'work/build_graph2051_native.py','--execute'],stdout=out,stderr=err,check=True)
actual=json.loads((w/'graph2051_cases_output.json').read_text());expected=json.loads((w/'graph2051_cases_expected.json').read_text());assert actual==expected,[(i,a,b)for i,(a,b)in enumerate(zip(actual,expected))if a!=b][:2]
report=dict(status='PASS',cases=len(actual),newly_executed='Complete source refinement iteration followed by original enumeration; native receives no source cells',source_sha256={a['module']:a['sha256']},scope=json.loads((w/'graph2051_case_scope.json').read_text()))
(w/'graph2051_cases_report.json').write_text(json.dumps(report,indent=2)+'\n');print('PASS162 complete refinement/enumeration cases; returned partitions computed natively, original resource outcomes preserved',flush=True)
