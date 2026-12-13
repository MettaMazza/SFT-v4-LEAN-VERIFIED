from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned_analytical2029/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
PHOSPHORESCENCE_SPEC=SPECS_BY_NUMBER["019"]
STATE_SYMMETRY_SPEC=PHOSPHORESCENCE_SPEC''').replace('statesymmetry1100','electrophoretic2041')
(w/'chromatography_spec2041.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','chromatography').replace('StateSymmetry','ElectrophoreticMobilitySeparation').replace('1100','2041')
 (w/('chromatography_'+kind+'2041.py')).write_text(s);exec(s,{})
s=(w/'ElectrophoreticMobilitySeparationGrammar2041.lean').read_text().replace('import «work».ElectrophoreticMobilitySeparationCarrier2041','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.ElectrophoreticMobilitySeparationGrammar','SFT.Chemistry.ElectrophoreticMobilitySeparationGrammar')
(r/'ElectrophoreticMobilitySeparationGrammar.lean').write_text(s)
s=(w/'ElectrophoreticMobilitySeparationEvidence2041.lean').read_text().replace('import «work».ElectrophoreticMobilitySeparationGrammar2041','import SFT.Chemistry.ElectrophoreticMobilitySeparationGrammar').replace('SFT.Physics.ElectrophoreticMobilitySeparationEvidence','SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'ElectrophoreticMobilitySeparationEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','ElectrophoreticMobilitySeparation').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')
