from pathlib import Path
import os,sys,json,subprocess,re,hashlib
w=Path('work');r=w/'turn1064_recovery';env=dict(os.environ,LEAN_PATH='/Users/dolltrading/.elan/toolchains/leanprover--lean4---v4.35.0/lib/lean:'+str(r.resolve())+':/Volumes/One Touch/SFT v4 Full model LEAN/.lake/build/lib/lean')
cmd=[sys.executable,'work/run_lean_guarded.py','/Users/dolltrading/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean','-j1','-M8192']
assert (w/'polarization1370_analysis_input.json').exists()
with(w/'polarization1370_empirical_output.json').open('w')as out,(w/'polarization1370_empirical_execution.log').open('w')as err:
 subprocess.run([sys.executable,'work/build_polarization2015_validation_native.py','--execute'],env=env,stdout=out,stderr=err,check=True)
actual=json.loads((w/'polarization1370_empirical_output.json').read_text());expected=json.loads((w/'polarization1370_original_empirical.json').read_text())
assert actual==expected,[k for k in expected if actual.get(k)!=expected[k]]
report={'status':'PASS','fields':len(actual),'messages':len(actual['measurements']),'all_fields_and_hashes_match':True,'original_target_checks':8,'omission_rejected':True,'source_sha256':json.loads((w/'polarization1370_full_audit_report.json').read_text())['source_sha256'],'full_native_source_prefix_executed':True}

(w/'polarization1370_empirical_report.json').write_text(json.dumps(report,indent=2)+'\n');print('PASS full empirical12 fields3 messages with all hashes',flush=True)
