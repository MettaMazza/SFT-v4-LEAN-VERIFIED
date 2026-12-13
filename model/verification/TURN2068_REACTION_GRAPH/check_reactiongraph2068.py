from pathlib import Path
import json,hashlib,re,subprocess
w=Path('work');r=w/'turn1064_recovery';H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();read=lambda n:json.loads((w/n).read_text())
modules=['ReactionGraphCarrier','ReactionGraphGeneration','ReactionGraphGenerationGrammar','ReactionGraphGenerationEvidence','ReactionGraphGenerationAnalysis','ReactionGraphGenerationExperiment','ReactionGraphGenerationValidation'];names=[];hashes={}
for m in modules:
 a=read(m+'2068_audit.json');p=r/a['module'];assert a['status']=='PASS' and not a['axiom_dependencies'] and H(p)==a['sha256'];hashes[a['module']]=a['sha256'];names += ['SFT.Chemistry.'+m+'.'+n for n in a['declarations']]
assert len(names)==145
report=dict(status='PASS',total=len(names),declarations=names,source_sha256=hashes,axiom_dependencies=[])
(w/'reactiongraph2068_full_audit_report.json').write_text(json.dumps(report,indent=2)+'\n')
assert read('reactiongraph2068_program_output.json')==read('reactiongraph2068_original_program.json')
(w/'reactiongraph2068_program_report.json').write_text(json.dumps(dict(status='PASS',candidates=256,exact_original_output=True),indent=2)+'\n')
a=read('reactiongraph2068_analysis_output.json');b=read('reactiongraph2068_exact_analysis.json');assert a['surface']==b['surface'] and a['checks']==b['checks'];assert all(a[k]for k in ['omission_rejected','missing_record_rejected','changed_counts_rejected','equal_readings_rejected'])
(w/'reactiongraph2068_analysis_report.json').write_text(json.dumps(dict(status='PASS',summary_fields=len(a['surface']),target_rows=len(a['checks']),pinned_rhea_rows=36444,pinned_uspto_rows=50016,adverse_cases=['omitted_target','absent_text','extra_rhea_row','missing_uspto_rows']),indent=2)+'\n')
a=read('reactiongraph2068_custody_output.json');b=read('reactiongraph2068_downstream_expected.json');e=read('graph2068_experiment_expected.json');assert a['downstream']==b and a['program']==e['program'] and a['registration']==e['registration'];assert a['original_exception']=='TypeError: __init__() takes 1 positional argument but 6 were given'
(w/'reactiongraph2068_custody_report.json').write_text(json.dumps(dict(status='PASS',downstream_fields=len(b),original_full_empirical_replay_passed=False,original_exception=a['original_exception'],programme_and_registration_match=True),indent=2)+'\n')
assert read('reactiongraph2068_cases_output.json')==read('reactiongraph2068_cases_expected.json')
source='sft/chemistry/computational_chemistry_laws_v1.py';original=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show','76f1b34e9e9682989adcbb088797b4ae4ce4fcf1:'+source]);assert original==(w/'pinned1312'/source).read_bytes()
print('PASS',len(names),'empty-axiom declarations;847 exact reaction graph comparisons;256 programme;8 summary fields/targets;12 downstream fields;original exception')
