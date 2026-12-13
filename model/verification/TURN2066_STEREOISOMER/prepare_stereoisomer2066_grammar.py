from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned1312/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.computational_chemistry_batch_v1 import SPECS_BY_NUMBER
STATE_SYMMETRY_SPEC=SPECS_BY_NUMBER['005']''').replace('statesymmetry1100','stereoisomer2066')
(w/'stereoisomer_spec2066.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','stereoisomer').replace('StateSymmetry','StereoisomerEnumeration').replace('1100','2066')
 (w/('stereoisomer_'+kind+'2066.py')).write_text(s);exec(s,{})
s=(w/'StereoisomerEnumerationGrammar2066.lean').read_text().replace('import «work».StereoisomerEnumerationCarrier2066','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.StereoisomerEnumerationGrammar','SFT.Chemistry.StereoisomerEnumerationGrammar')
(r/'StereoisomerEnumerationGrammar.lean').write_text(s)
s=(w/'StereoisomerEnumerationEvidence2066.lean').read_text().replace('import «work».StereoisomerEnumerationGrammar2066','import SFT.Chemistry.StereoisomerEnumerationGrammar').replace('SFT.Physics.StereoisomerEnumerationEvidence','SFT.Chemistry.StereoisomerEnumerationEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'StereoisomerEnumerationEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','StereoisomerEnumeration').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')

p=r/'StereoisomerEnumerationEvidence.lean'; p.write_text(p.read_text().replace('domain :=','constitution :=').replace('carrier :=','constitution :='))
