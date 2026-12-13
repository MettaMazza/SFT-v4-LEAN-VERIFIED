from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned_raman2025/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.photoluminescence_family_batch_v1 import FLUORESCENCE_SPEC
STATE_SYMMETRY_SPEC=FLUORESCENCE_SPEC''').replace('statesymmetry1100','fluorescence2027')
(w/'fluorescence_spec2027.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','fluorescence').replace('StateSymmetry','FluorescenceYieldLifetime').replace('1100','2027')
 (w/('fluorescence_'+kind+'2027.py')).write_text(s);exec(s,{})
s=(w/'FluorescenceYieldLifetimeGrammar2027.lean').read_text().replace('import «work».FluorescenceYieldLifetimeCarrier2027','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.FluorescenceYieldLifetimeGrammar','SFT.Chemistry.FluorescenceYieldLifetimeGrammar')
(r/'FluorescenceYieldLifetimeGrammar.lean').write_text(s)
s=(w/'FluorescenceYieldLifetimeEvidence2027.lean').read_text().replace('import «work».FluorescenceYieldLifetimeGrammar2027','import SFT.Chemistry.FluorescenceYieldLifetimeGrammar').replace('SFT.Physics.FluorescenceYieldLifetimeEvidence','SFT.Chemistry.FluorescenceYieldLifetimeEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'FluorescenceYieldLifetimeEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','FluorescenceYieldLifetime').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')
