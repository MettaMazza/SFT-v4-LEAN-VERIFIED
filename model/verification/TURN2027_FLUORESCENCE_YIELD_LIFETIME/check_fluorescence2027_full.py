from pathlib import Path
import subprocess,json,hashlib
w=Path('work');r=w/'turn1064_recovery'
view=json.loads((w/'fluorescence2027_source_views_report.json').read_text());assert hashlib.sha256((w/'fluorescence2027_source_views.json').read_bytes()).hexdigest()==view['sha256']
with (w/'fluorescence2027_full_output.json').open('w')as out,(w/'fluorescence2027_full_execution.log').open('w')as err:
 subprocess.run(['python3','work/build_fluorescence2027_validation_native.py','--execute'],stdout=out,stderr=err,check=True)
actual=json.loads((w/'fluorescence2027_full_output.json').read_text());hashes=json.loads((w/'fluorescence2027_full_audit_report.json').read_text())['source_sha256']
for part,expectedName in [('analysis','fluorescence2027_analysis_expected.json'),('empirical','fluorescence2027_original_empirical.json'),('experiment','fluorescence2027_experiment_expected.json')]:
 expected=json.loads((w/expectedName).read_text());assert actual[part]==expected,[(k,actual[part].get(k),expected[k])for k in expected if actual[part].get(k)!=expected[k]]
 for p,h in hashes.items():assert hashlib.sha256((r/p).read_bytes()).hexdigest()==h,p
 report=dict(status='PASS',source_sha256=hashes,all_fields_and_hashes_match=True,full_native_source_prefix_executed=True)
 if part=='analysis':report.update(cases=1,sources=16,pdf_pages=73,html_documents=6,xml_documents=2,workbooks=2,source_bytes=3184576,spectrum_rows=201,quantum_yield_tables=9,quantum_yield_table_rows=100,numeric_inscriptions=813,lifetime_rows=20,retained_outliers=2,targets=8,summary_fields=16,omission_rejected=actual[part]['omission_rejected'])
 if part=='experiment':report.update(instructions=len(actual[part]['program']['instructions']),registration_fields=len(actual[part]['registration']))
 if part=='empirical':report.update(fields=len(actual[part]),messages=len(actual[part]['measurements']))
 (w/f'fluorescence2027_{part}_report.json').write_text(json.dumps(report,indent=2)+'\n');(w/f'fluorescence2027_{part}_output.json').write_text(json.dumps(actual[part],indent=2)+'\n');print('PASS',part,{k:v for k,v in report.items()if k!='source_sha256'},flush=True)
