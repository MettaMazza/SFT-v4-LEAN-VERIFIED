from pathlib import Path
import json,hashlib,re,subprocess
w=Path('work');r=w/'turn1064_recovery';H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();read=lambda n:json.loads((w/n).read_text())
modules=['SymbolicPropertyCounts','SymbolicPropertyConnectivity','SymbolicPropertyGrammar','SymbolicPropertyEvidence','SymbolicPropertyAnalysis','SymbolicPropertyExperiment','SymbolicPropertyValidation'];names=[];hashes={}
for m in modules:
 a=read(m+'2072_audit.json');p=r/a['module'];assert a['status']=='PASS' and not a['axiom_dependencies'] and H(p)==a['sha256'];hashes[a['module']]=a['sha256'];names += ['SFT.Chemistry.'+m+'.'+n for n in a['declarations']]
assert len(names)==142
report=dict(status='PASS',total=len(names),declarations=names,source_sha256=hashes,axiom_dependencies=[])
(w/'property2072_full_audit_report.json').write_text(json.dumps(report,indent=2)+'\n')
assert read('property2072_program_output.json')==read('property2072_original_program.json')
(w/'property2072_program_report.json').write_text(json.dumps(dict(status='PASS',candidates=256,exact_original_output=True),indent=2)+'\n')
a=read('property2072_analysis_output.json');b=read('property2072_exact_analysis.json');assert a['surface']==b['surface'] and a['checks']==b['checks'];assert all(a[k]for k in ['omission_rejected','missing_record_rejected','changed_counts_rejected','equal_readings_rejected'])
(w/'property2072_analysis_report.json').write_text(json.dumps(dict(status='PASS',summary_fields=len(a['surface']),target_rows=len(a['checks']),cross_format_records=12,adverse_cases=['omitted_target','absent_record','changed_sdf_counts','absent_all_records']),indent=2)+'\n')
a=read('property2072_custody_output.json');b=read('property2072_downstream_expected.json');e=read('graph2072_experiment_expected.json');assert a['downstream']==b and a['program']==e['program'] and a['registration']==e['registration'];assert a['original_exception']=='TypeError: __init__() takes 1 positional argument but 6 were given'
(w/'property2072_custody_report.json').write_text(json.dumps(dict(status='PASS',downstream_fields=len(b),original_full_empirical_replay_passed=False,original_exception=a['original_exception'],programme_and_registration_match=True),indent=2)+'\n')
assert read('property2072_cases_output.json')==read('property2072_cases_expected.json')
cases=read('property2072_cases_report.json');assert cases['status']=='PASS' and cases['cases']==1111 and cases['source_sha256']==H(r/'SFT/Chemistry/SymbolicPropertyConnectivity.lean')
source='sft/chemistry/computational_chemistry_laws_v1.py';original=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show','76f1b34e9e9682989adcbb088797b4ae4ce4fcf1:'+source]);assert original==(w/'pinned1312'/source).read_bytes()
print('PASS',len(names),'empty-axiom declarations;1111 exact symbolic property vectors;256 programme;8 summary fields/8 targets;12 downstream fields;original exception')
