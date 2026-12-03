from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned1312/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.computational_chemistry_batch_v1 import SPECS_BY_NUMBER
STATE_SYMMETRY_SPEC=SPECS_BY_NUMBER['010']''').replace('statesymmetry1100','similarity2070')
(w/'conformer_spec2070.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','conformer').replace('StateSymmetry','MolecularSimilarity').replace('1100','2070')
 (w/('conformer_'+kind+'2070.py')).write_text(s);exec(s,{})
s=(w/'MolecularSimilarityGrammar2070.lean').read_text().replace('import «work».MolecularSimilarityCarrier2070','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.MolecularSimilarityGrammar','SFT.Chemistry.MolecularSimilarityGrammar')
(r/'MolecularSimilarityGrammar.lean').write_text(s)
s=(w/'MolecularSimilarityEvidence2070.lean').read_text().replace('import «work».MolecularSimilarityGrammar2070','import SFT.Chemistry.MolecularSimilarityGrammar').replace('SFT.Physics.MolecularSimilarityEvidence','SFT.Chemistry.MolecularSimilarityEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'MolecularSimilarityEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','MolecularSimilarity').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')

p=r/'MolecularSimilarityEvidence.lean'; p.write_text(p.read_text().replace('domain :=','left :=').replace('carrier :=','left :='))
