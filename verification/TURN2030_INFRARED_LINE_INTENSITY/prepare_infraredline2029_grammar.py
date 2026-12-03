from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned_analytical2029/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
PHOSPHORESCENCE_SPEC=SPECS_BY_NUMBER["012"]
STATE_SYMMETRY_SPEC=PHOSPHORESCENCE_SPEC''').replace('statesymmetry1100','infraredline2029')
(w/'infraredline_spec2029.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','infraredline').replace('StateSymmetry','InfraredLineIntensity').replace('1100','2029')
 (w/('infraredline_'+kind+'2029.py')).write_text(s);exec(s,{})
s=(w/'InfraredLineIntensityGrammar2029.lean').read_text().replace('import «work».InfraredLineIntensityCarrier2029','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.InfraredLineIntensityGrammar','SFT.Chemistry.InfraredLineIntensityGrammar')
(r/'InfraredLineIntensityGrammar.lean').write_text(s)
s=(w/'InfraredLineIntensityEvidence2029.lean').read_text().replace('import «work».InfraredLineIntensityGrammar2029','import SFT.Chemistry.InfraredLineIntensityGrammar').replace('SFT.Physics.InfraredLineIntensityEvidence','SFT.Chemistry.InfraredLineIntensityEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'InfraredLineIntensityEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','InfraredLineIntensity').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')
