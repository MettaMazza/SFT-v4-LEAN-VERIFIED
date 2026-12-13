from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned_analytical2029/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
PHOSPHORESCENCE_SPEC=SPECS_BY_NUMBER["018"]
STATE_SYMMETRY_SPEC=PHOSPHORESCENCE_SPEC''').replace('statesymmetry1100','chromatography2039')
(w/'chromatography_spec2039.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','chromatography').replace('StateSymmetry','ChromatographicRetentionResolution').replace('1100','2039')
 (w/('chromatography_'+kind+'2039.py')).write_text(s);exec(s,{})
s=(w/'ChromatographicRetentionResolutionGrammar2039.lean').read_text().replace('import «work».ChromatographicRetentionResolutionCarrier2039','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.ChromatographicRetentionResolutionGrammar','SFT.Chemistry.ChromatographicRetentionResolutionGrammar')
(r/'ChromatographicRetentionResolutionGrammar.lean').write_text(s)
s=(w/'ChromatographicRetentionResolutionEvidence2039.lean').read_text().replace('import «work».ChromatographicRetentionResolutionGrammar2039','import SFT.Chemistry.ChromatographicRetentionResolutionGrammar').replace('SFT.Physics.ChromatographicRetentionResolutionEvidence','SFT.Chemistry.ChromatographicRetentionResolutionEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'ChromatographicRetentionResolutionEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','ChromatographicRetentionResolution').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')
