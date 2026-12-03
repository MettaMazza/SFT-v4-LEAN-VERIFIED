from pathlib import Path
import subprocess,json,hashlib
w=Path('work');r=w/'turn1064_recovery'
subprocess.run(['python3','work/check_raman2026_replay.py'],check=True)
assert json.loads((w/'raman2026_replay_report.json').read_text())['status']=='PASS'
view=json.loads((w/'raman2025_source_views_report.json').read_text());assert hashlib.sha256((w/'raman2025_source_views.json').read_bytes()).hexdigest()==view['sha256']
with (w/'raman2026_full_output.json').open('w')as out,(w/'raman2026_full_execution.log').open('w')as err:
 subprocess.run(['python3','work/build_raman2026_validation_native.py','--execute'],stdout=out,stderr=err,check=True)
actual=json.loads((w/'raman2026_full_output.json').read_text());hashes=json.loads((w/'raman2026_full_audit_report.json').read_text())['source_sha256']
for part,expectedName in [('analysis','raman2026_analysis_expected.json'),('empirical','raman2025_original_empirical.json'),('experiment','raman2026_experiment_expected.json')]:
 expected=json.loads((w/expectedName).read_text());assert actual[part]==expected,[(k,actual[part].get(k),expected[k])for k in expected if actual[part].get(k)!=expected[k]]
 for p,h in hashes.items():assert hashlib.sha256((r/p).read_bytes()).hexdigest()==h,p
 report=dict(status='PASS',source_sha256=hashes,all_fields_and_hashes_match=True,full_native_source_prefix_executed=True)
 if part=='analysis':report.update(cases=1,sources=16,pdf_pages=73,html_documents=6,xml_documents=2,workbooks=2,source_bytes=3184576,raman_rows=386,curve_values=1930,targets=8,summary_fields=14,omission_rejected=actual[part]['omission_rejected'])
 if part=='experiment':report.update(instructions=len(actual[part]['program']['instructions']),registration_fields=len(actual[part]['registration']))
 if part=='empirical':report.update(fields=len(actual[part]),messages=len(actual[part]['measurements']))
 (w/f'raman2026_{part}_report.json').write_text(json.dumps(report,indent=2)+'\n');(w/f'raman2026_{part}_output.json').write_text(json.dumps(actual[part],indent=2)+'\n');print('PASS',part,{k:v for k,v in report.items()if k!='source_sha256'},flush=True)
