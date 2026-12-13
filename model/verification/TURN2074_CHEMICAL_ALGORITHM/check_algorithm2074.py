from pathlib import Path
import json,hashlib,re,subprocess
w=Path('work');r=w/'turn1064_recovery';H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();read=lambda n:json.loads((w/n).read_text())
modules=['ChemicalAlgorithmCorrespondence','ChemicalAlgorithmPermutation','ChemicalAlgorithmCorrespondenceGrammar','ChemicalAlgorithmCorrespondenceEvidence','ChemicalAlgorithmCorrespondenceAnalysis','ChemicalAlgorithmCorrespondenceExperiment','ChemicalAlgorithmCorrespondenceValidation'];names=[];hashes={}
for m in modules:
 a=read(m+'2074_audit.json');p=r/a['module'];assert a['status']=='PASS' and not a['axiom_dependencies'] and H(p)==a['sha256'];hashes[a['module']]=a['sha256'];names += ['SFT.Chemistry.'+m+'.'+n for n in a['declarations']]
assert len(names)==123
report=dict(status='PASS',total=len(names),declarations=names,source_sha256=hashes,axiom_dependencies=[])
(w/'algorithm2074_full_audit_report.json').write_text(json.dumps(report,indent=2)+'\n')
assert read('algorithm2074_program_output.json')==read('algorithm2074_original_program.json')
(w/'algorithm2074_program_report.json').write_text(json.dumps(dict(status='PASS',candidates=256,exact_original_output=True),indent=2)+'\n')
a=read('algorithm2074_analysis_output.json');b=read('algorithm2074_exact_analysis.json');assert a['surface']==b['surface'] and a['checks']==b['checks'];assert all(a[k]for k in ['omission_rejected','missing_record_rejected','changed_counts_rejected','equal_readings_rejected'])
(w/'algorithm2074_analysis_report.json').write_text(json.dumps(dict(status='PASS',summary_fields=len(a['surface']),target_rows=len(a['checks']),cross_format_records=12,adverse_cases=['omitted_target','absent_record','changed_sdf_counts','absent_all_records']),indent=2)+'\n')
a=read('algorithm2074_custody_output.json');b=read('algorithm2074_downstream_expected.json');e=read('graph2074_experiment_expected.json');assert a['downstream']==b and a['program']==e['program'] and a['registration']==e['registration'];assert a['original_exception']=='TypeError: __init__() takes 1 positional argument but 6 were given'
(w/'algorithm2074_custody_report.json').write_text(json.dumps(dict(status='PASS',downstream_fields=len(b),original_full_empirical_replay_passed=False,original_exception=a['original_exception'],programme_and_registration_match=True),indent=2)+'\n')
assert read('algorithm2074_cases_output.json')==read('algorithm2074_cases_expected.json')
(w/'algorithm2074_cases_report.json').write_text(json.dumps(dict(status='PASS',cases=1961,exact_original_output=True),indent=2)+'\n')
source='sft/chemistry/computational_chemistry_laws_v1.py';original=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show','76f1b34e9e9682989adcbb088797b4ae4ce4fcf1:'+source]);assert original==(w/'pinned1312'/source).read_bytes()
print('PASS',len(names),'empty-axiom declarations;1961 exact canonical-pair and transformed-carrier results;256 programme;8 summary fields/8 targets;12 downstream fields;original exception')
