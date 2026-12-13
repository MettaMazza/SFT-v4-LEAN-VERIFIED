from pathlib import Path
import json,hashlib,subprocess,sys
w=Path('work');r=w/'turn1064_recovery';reuse=json.loads((w/'infraredline2032_reused_source_evidence.json').read_text());assert reuse['status']=='PASS';H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for rel,h in reuse['same_native_source'].items():assert H(r/rel)==h
for x in reuse['same_source_files']:assert H(w/'pinned_analytical2029'/x['path'])==x['sha256']
assert H(w/'xray1163_empirical_output.json')==reuse['prior_actual_native_output_sha256']
audit=json.loads((w/'infraredline2030_full_audit_report.json').read_text());hashes=audit['source_sha256']
for rel,h in hashes.items():assert H(r/rel)==h
with(w/'infraredline2032_resolved_output.json').open('w')as out,(w/'infraredline2032_resolved_execution.log').open('w')as err:
 subprocess.run([sys.executable,'work/build_infraredline2032_resolved_native.py','--execute'],stdout=out,stderr=err,check=True)
a=json.loads((w/'infraredline2032_resolved_output.json').read_text());expected=json.loads((w/'infraredline2030_analysis_expected.json').read_text());assert {k:a[k]for k in expected}==expected
emp=json.loads((w/'infraredline2030_original_empirical.json').read_text());assert a['empirical']==emp,[k for k in emp if a['empirical'].get(k)!=emp[k]]
exp=json.loads((w/'infraredline2030_experiment_expected.json').read_text());assert {k:a[k]for k in exp}==exp
for scope,metrics in [('analysis',dict(summary_fields=9,targets=8,omission_rejected=a['omission_rejected'],infrared_records=63)),('empirical',dict(fields=len(emp),messages=len(emp['measurements']))),('experiment',dict(instructions=len(exp['program']['instructions']),registration_fields=len(exp['registration'])))]:
 report=dict(status='PASS',source_sha256=hashes,all_fields_and_hashes_match=True,full_native_source_prefix_executed=False,unchanged_verified_native_prefix_reused=True,reuse_evidence_sha256=H(w/'infraredline2032_reused_source_evidence.json'),fresh_entry_specific_native_execution=True,**metrics);(w/f'infraredline2032_{scope}_report.json').write_text(json.dumps(report,indent=2)+'\n');print('PASS',scope,metrics,flush=True)
(w/'infraredline2032_resolved_report.json').write_text(json.dumps(dict(status='PASS',source_sha256=hashes,reused_prefix=True,fresh_infrared_specific=True),indent=2)+'\n')
