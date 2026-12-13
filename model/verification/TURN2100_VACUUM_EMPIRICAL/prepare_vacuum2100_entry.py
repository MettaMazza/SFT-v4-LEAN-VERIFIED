from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Physics'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC',"import sft.physics\nsft.physics.__path__=[str(Path('work/pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)\nfrom sft.physics.vacuum_inertia_drive_family_empirical_v1 import SPEC as STATE_SYMMETRY_SPEC").replace('statesymmetry1100','vacuum2100')
(w/'vacuum_spec2100.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','vacuum').replace('StateSymmetry','VacuumFamilyObservation').replace('1100','2100');(w/('vacuum_'+kind+'2100.py')).write_text(s);exec(s,{})
s=(w/'VacuumFamilyObservationGrammar2100.lean').read_text().replace('import «work».VacuumFamilyObservationCarrier2100','import SFT.Foundation.CommonRefinement');(r/'VacuumFamilyObservationGrammar.lean').write_text(s)
s=(w/'VacuumFamilyObservationEvidence2100.lean').read_text().replace('import «work».VacuumFamilyObservationGrammar2100','import SFT.Physics.VacuumFamilyObservationGrammar\nimport SFT.Physics.VacuumFamilyObservationWitnesses')
a=s.index('def onePairWitness');b=s.index('def claimId',a);s=s[:a]+'''def witnesses : Value := .array (VacuumFamilyObservationWitnesses.witnesses.map fun w=>
 .array [.text w.name,.text w.statement,.boolean w.passed])
'''+s[b:];(r/'VacuumFamilyObservationEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/Physics').replace('ConjugatedSupport','VacuumFamilyObservation').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
p=r/'VacuumFamilyObservationGrammar.lean';p.write_text(p.read_text().replace('set_option maxRecDepth 20000','set_option maxRecDepth 20000\nset_option maxHeartbeats 20000000'))
s=(w/'build_vacuum2100_witnesses.py').read_text().replace("['VacuumFamilyObservationWitnesses']","['VacuumFamilyObservationGrammar','VacuumFamilyObservationEvidence']");(w/'build_vacuum2100_entry.py').write_text(s)
print('Prepared exact observational256 grammar and source programme evidence')
