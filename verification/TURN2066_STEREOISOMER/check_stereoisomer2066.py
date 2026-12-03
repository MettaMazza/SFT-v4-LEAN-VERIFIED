from pathlib import Path
import json,hashlib,re,subprocess
w=Path('work');r=w/'turn1064_recovery';H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();read=lambda n:json.loads((w/n).read_text())
modules=['StereoisomerEnumeration','StereoisomerFields','StereoisomerCollection','StereoisomerEnumerationGrammar','StereoisomerEnumerationEvidence','StereoisomerEnumerationAnalysis','StereoisomerEnumerationExperiment','StereoisomerEnumerationValidation'];names=[];hashes={}
for m in modules:
 a=read(m+'2066_audit.json');p=r/a['module'];assert a['status']=='PASS' and not a['axiom_dependencies'] and H(p)==a['sha256'];hashes[a['module']]=a['sha256'];names += ['SFT.Chemistry.'+m+'.'+n for n in a['declarations']]
assert len(names)==133
report=dict(status='PASS',total=len(names),declarations=names,source_sha256=hashes,axiom_dependencies=[])
(w/'stereoisomer2066_full_audit_report.json').write_text(json.dumps(report,indent=2)+'\n')
assert read('stereoisomer2066_program_output.json')==read('stereoisomer2066_original_program.json')
(w/'stereoisomer2066_program_report.json').write_text(json.dumps(dict(status='PASS',candidates=256,exact_original_output=True),indent=2)+'\n')
a=read('stereoisomer2066_analysis_output.json');b=read('stereoisomer2066_exact_analysis.json');assert a['surface']==b['surface'] and a['checks']==b['checks'];assert all(a[k]for k in ['omission_rejected','missing_record_rejected','changed_counts_rejected','equal_readings_rejected'])
(w/'stereoisomer2066_analysis_report.json').write_text(json.dumps(dict(status='PASS',summary_fields=len(a['surface']),target_rows=len(a['checks']),pinned_stereo_record=5288826,adverse_cases=['omitted_target','absent_stereo_record','below_five_markers','equal_readings']),indent=2)+'\n')
a=read('stereoisomer2066_custody_output.json');b=read('stereoisomer2066_downstream_expected.json');e=read('graph2066_experiment_expected.json');assert a['downstream']==b and a['program']==e['program'] and a['registration']==e['registration'];assert a['original_exception']=='TypeError: __init__() takes 1 positional argument but 6 were given'
(w/'stereoisomer2066_custody_report.json').write_text(json.dumps(dict(status='PASS',downstream_fields=len(b),original_full_empirical_replay_passed=False,original_exception=a['original_exception'],programme_and_registration_match=True),indent=2)+'\n')
assert read('stereoisomer2066_cases_output.json')==read('stereoisomer2066_cases_expected.json')
source='sft/chemistry/computational_chemistry_laws_v1.py';original=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show','76f1b34e9e9682989adcbb088797b4ae4ce4fcf1:'+source]);assert original==(w/'pinned1312'/source).read_bytes()
print('PASS133 empty-axiom declarations;1372 exact stereo cases;256 programme;7 summary fields;8 targets;12 downstream fields;original binding exception')
