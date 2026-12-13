from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Physics';spec=json.load(open(w/'tesla2092_spec.json'));q=lambda x:json.dumps(x,ensure_ascii=False)
s=(r/'GrandLockObservationExperiment.lean').read_text().replace('GrandLockObservation','TeslaFamilyObservation')
props={'claimId':spec['claim_id'],'experimentId':spec['experiment_id'],'expectedLabel':spec['expected_observation_label'],'frozenRelation':spec['exact_result'],'sourcePath':spec['source_snapshot_path'],'snapshotHash':spec['source_snapshot_hash'],'falsification':spec['falsification_condition']}
for k,v in props.items():s='\n'.join('def '+k+' : String := '+q(v)if l.startswith('def '+k+' :')else l for l in s.splitlines())+'\n'
s='\n'.join('def targetRows : List TargetRow := ['+','.join('⟨'+','.join(q(x[k])for k in ['target_id','source_id','source_locator','observed_label'])+'⟩'for x in spec['target_rows'])+']'if l.startswith('def targetRows :')else l for l in s.splitlines())+'\n'
s=s.replace('targetRows.length = 1','targetRows.length = 5').replace('= [expectedLabel]','= ['+','.join(['expectedLabel']*5)+']')
a=s.index('def specDependencies');b=s.index('def uniqueNames',a)
s=s[:a]+'def specDependencies : List String := '+q(spec['dependencies'])+'\ndef specDimensions : List (String × List Bool) := ['+','.join('('+q(d['key'])+',[false,true])'for d in spec['dimensions'])+']\n\n'+s[b:]
(r/'TeslaFamilyObservationExperiment.lean').write_text(s)
s=(r/'GrandLockObservationBaseValidation.lean').read_text().replace('GrandLockObservation','TeslaFamilyObservation');(r/'TeslaFamilyObservationBaseValidation.lean').write_text(s)
s=(w/'build_tesla2092_witnesses.py').read_text().replace("['TeslaFamilyObservationWitnesses']","['TeslaFamilyObservationExperiment','TeslaFamilyObservationBaseValidation']");(w/'build_tesla2092_experiment.py').write_text(s)
print('Prepared original five-target observation prediction and sealed custody validation')
