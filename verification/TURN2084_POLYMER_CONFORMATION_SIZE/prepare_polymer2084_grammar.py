from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned1312/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.polymer_chemistry_batch_v1 import SPEC_BY_NUMBER
STATE_SYMMETRY_SPEC=SPEC_BY_NUMBER['010']''').replace('statesymmetry1100','polymer2084')
(w/'conformer_spec2084.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','conformer').replace('StateSymmetry','PolymerConformationSize').replace('1100','2084')
 (w/('conformer_'+kind+'2084.py')).write_text(s);exec(s,{})
s=(w/'PolymerConformationSizeGrammar2084.lean').read_text().replace('import «work».PolymerConformationSizeCarrier2084','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.PolymerConformationSizeGrammar','SFT.Chemistry.PolymerConformationSizeGrammar')
(r/'PolymerConformationSizeGrammar.lean').write_text(s)
s=(w/'PolymerConformationSizeEvidence2084.lean').read_text().replace('import «work».PolymerConformationSizeGrammar2084','import SFT.Chemistry.PolymerConformationSizeGrammar').replace('SFT.Physics.PolymerConformationSizeEvidence','SFT.Chemistry.PolymerConformationSizeEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'PolymerConformationSizeEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','PolymerConformationSize').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')

p=r/'PolymerConformationSizeEvidence.lean'; p.write_text(p.read_text().replace('domain :=','chemistry :=').replace('carrier :=','chemistry :='))

import re
p=r/'PolymerConformationSizeGrammar.lean'
p.write_text(re.sub(r'("(?:[^"\\]|\\.)*")|\brepeat\b',lambda m:m[1] if m[1] else '«repeat»',p.read_text()).replace('«repeat» first','repeat first'))
p=r/'PolymerConformationSizeEvidence.lean';p.write_text(p.read_text().replace('chemistry :=','network :='))

# Bind the original false-premise control to this specification's first axis.
p=r/'PolymerConformationSizeEvidence.lean'
p.write_text(re.sub(r'(\{survivor with )\w+( := \.rejected\})',lambda m:m[1]+spec.dimensions[0].key+m[2],p.read_text()))
