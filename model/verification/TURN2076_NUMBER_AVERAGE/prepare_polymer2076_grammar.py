from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned1312/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.polymer_chemistry_batch_v1 import SPEC_BY_NUMBER
STATE_SYMMETRY_SPEC=SPEC_BY_NUMBER['002']''').replace('statesymmetry1100','polymer2076')
(w/'conformer_spec2076.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','conformer').replace('StateSymmetry','PolymerNumberAverage').replace('1100','2076')
 (w/('conformer_'+kind+'2076.py')).write_text(s);exec(s,{})
s=(w/'PolymerNumberAverageGrammar2076.lean').read_text().replace('import «work».PolymerNumberAverageCarrier2076','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.PolymerNumberAverageGrammar','SFT.Chemistry.PolymerNumberAverageGrammar')
(r/'PolymerNumberAverageGrammar.lean').write_text(s)
s=(w/'PolymerNumberAverageEvidence2076.lean').read_text().replace('import «work».PolymerNumberAverageGrammar2076','import SFT.Chemistry.PolymerNumberAverageGrammar').replace('SFT.Physics.PolymerNumberAverageEvidence','SFT.Chemistry.PolymerNumberAverageEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'PolymerNumberAverageEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','PolymerNumberAverage').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')

p=r/'PolymerNumberAverageEvidence.lean'; p.write_text(p.read_text().replace('domain :=','chemistry :=').replace('carrier :=','chemistry :='))

import re
p=r/'PolymerNumberAverageGrammar.lean'
p.write_text(re.sub(r'("(?:[^"\\]|\\.)*")|\brepeat\b',lambda m:m[1] if m[1] else '«repeat»',p.read_text()).replace('«repeat» first','repeat first'))
p=r/'PolymerNumberAverageEvidence.lean';p.write_text(p.read_text().replace('chemistry :=','population :='))
