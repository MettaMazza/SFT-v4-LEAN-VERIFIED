from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned1312/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.computational_chemistry_batch_v1 import SPECS_BY_NUMBER
STATE_SYMMETRY_SPEC=SPECS_BY_NUMBER['013']''').replace('statesymmetry1100','applicability2073')
(w/'conformer_spec2073.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','conformer').replace('StateSymmetry','PredictionApplicability').replace('1100','2073')
 (w/('conformer_'+kind+'2073.py')).write_text(s);exec(s,{})
s=(w/'PredictionApplicabilityGrammar2073.lean').read_text().replace('import «work».PredictionApplicabilityCarrier2073','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.PredictionApplicabilityGrammar','SFT.Chemistry.PredictionApplicabilityGrammar')
(r/'PredictionApplicabilityGrammar.lean').write_text(s)
s=(w/'PredictionApplicabilityEvidence2073.lean').read_text().replace('import «work».PredictionApplicabilityGrammar2073','import SFT.Chemistry.PredictionApplicabilityGrammar').replace('SFT.Physics.PredictionApplicabilityEvidence','SFT.Chemistry.PredictionApplicabilityEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'PredictionApplicabilityEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','PredictionApplicability').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')

p=r/'PredictionApplicabilityEvidence.lean'; p.write_text(p.read_text().replace('carrier :=','domain :='))
