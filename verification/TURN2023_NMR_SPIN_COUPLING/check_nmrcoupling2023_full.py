from pathlib import Path
import subprocess,json,hashlib
w=Path('work');r=w/'turn1064_recovery'
with (w/'nmrcoupling2023_full_output.json').open('w')as out,(w/'nmrcoupling2023_full_execution.log').open('w')as err:
 subprocess.run(['python3','work/build_nmrcoupling2023_validation_native.py','--execute'],stdout=out,stderr=err,check=True)
actual=json.loads((w/'nmrcoupling2023_full_output.json').read_text());hashes=json.loads((w/'nmrcoupling2023_full_audit_report.json').read_text())['source_sha256']
for part,expectedName in [('analysis','nmrcoupling2023_analysis_expected.json'),('empirical','nmrcoupling2023_original_empirical.json'),('experiment','nmrcoupling2023_experiment_expected.json')]:
 expected=json.loads((w/expectedName).read_text());assert actual[part]==expected,[(k,actual[part].get(k),expected[k])for k in expected if actual[part].get(k)!=expected[k]]
 for p,h in hashes.items():assert hashlib.sha256((r/p).read_bytes()).hexdigest()==h,p
 report=dict(status='PASS',source_sha256=hashes,all_fields_and_hashes_match=True,full_native_source_prefix_executed=True)
 if part=='analysis':report.update(cases=1,sources=10,pdf_pages=24,html_documents=5,source_bytes=1527681,measured_rows=1633,coupling_rows=643,targets=8,summary_fields=14,omission_rejected=actual[part]['omission_rejected'])
 if part=='experiment':report.update(instructions=len(actual[part]['program']['instructions']),registration_fields=len(actual[part]['registration']))
 if part=='empirical':report.update(fields=len(actual[part]),messages=len(actual[part]['measurements']))
 (w/f'nmrcoupling2023_{part}_report.json').write_text(json.dumps(report,indent=2)+'\n');(w/f'nmrcoupling2023_{part}_output.json').write_text(json.dumps(actual[part],indent=2)+'\n');print('PASS',part,{k:v for k,v in report.items()if k!='source_sha256'},flush=True)
