from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned1312/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.computational_chemistry_batch_v1 import SPECS_BY_NUMBER
STATE_SYMMETRY_SPEC=SPECS_BY_NUMBER['014']''').replace('statesymmetry1100','algorithm2074')
(w/'conformer_spec2074.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','conformer').replace('StateSymmetry','ChemicalAlgorithmCorrespondence').replace('1100','2074')
 (w/('conformer_'+kind+'2074.py')).write_text(s);exec(s,{})
s=(w/'ChemicalAlgorithmCorrespondenceGrammar2074.lean').read_text().replace('import «work».ChemicalAlgorithmCorrespondenceCarrier2074','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.ChemicalAlgorithmCorrespondenceGrammar','SFT.Chemistry.ChemicalAlgorithmCorrespondenceGrammar')
(r/'ChemicalAlgorithmCorrespondenceGrammar.lean').write_text(s)
s=(w/'ChemicalAlgorithmCorrespondenceEvidence2074.lean').read_text().replace('import «work».ChemicalAlgorithmCorrespondenceGrammar2074','import SFT.Chemistry.ChemicalAlgorithmCorrespondenceGrammar').replace('SFT.Physics.ChemicalAlgorithmCorrespondenceEvidence','SFT.Chemistry.ChemicalAlgorithmCorrespondenceEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'ChemicalAlgorithmCorrespondenceEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','ChemicalAlgorithmCorrespondence').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')

p=r/'ChemicalAlgorithmCorrespondenceEvidence.lean'; p.write_text(p.read_text().replace('domain :=','chemistry :=').replace('carrier :=','chemistry :='))
