from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Physics'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC',"import sft.physics\nsft.physics.__path__=[str(Path('work/pinned1312/sft/physics').resolve())]+list(sft.physics.__path__)\nfrom sft.physics.new_sector_complete_family_empirical_v1 import SPEC as STATE_SYMMETRY_SPEC").replace('statesymmetry1100','sector2109')
(w/'sector_spec2109.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','sector').replace('StateSymmetry','NewSectorObservation').replace('1100','2109');(w/('sector_'+kind+'2109.py')).write_text(s);exec(s,{})
s=(w/'NewSectorObservationGrammar2109.lean').read_text().replace('import «work».NewSectorObservationCarrier2109','import SFT.Foundation.CommonRefinement');(r/'NewSectorObservationGrammar.lean').write_text(s)
s=(w/'NewSectorObservationEvidence2109.lean').read_text().replace('import «work».NewSectorObservationGrammar2109','import SFT.Physics.NewSectorObservationGrammar\nimport SFT.Physics.NewSectorObservationWitnesses')
a=s.index('def onePairWitness');b=s.index('def claimId',a);s=s[:a]+'''def witnesses : Value := .array (NewSectorObservationWitnesses.witnesses.map fun w=>
 .array [.text w.name,.text w.statement,.boolean w.passed])
'''+s[b:];(r/'NewSectorObservationEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/Physics').replace('ConjugatedSupport','NewSectorObservation').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
p=r/'NewSectorObservationGrammar.lean';p.write_text(p.read_text().replace('set_option maxRecDepth 20000','set_option maxRecDepth 20000\nset_option maxHeartbeats 20000000'))
s=(w/'build_sector2109_witnesses.py').read_text().replace("['NewSectorObservationWitnesses']","['NewSectorObservationGrammar','NewSectorObservationEvidence']");(w/'build_sector2109_entry.py').write_text(s)
print('Prepared exact observational256 grammar and source programme evidence')
