from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC', '''import sft.chemistry
sft.chemistry.__path__=[str(Path('work/pinned_nmr2019/sft/chemistry').resolve())]+list(sft.chemistry.__path__)
from sft.chemistry.nmr_family_batch_v1 import RELAXATION_SPEC
STATE_SYMMETRY_SPEC=RELAXATION_SPEC''').replace('statesymmetry1100','nmrrelaxation2024')
(w/'nmrrelaxation_spec2024.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
for kind in ['grammar','evidence']:
 s=(w/('statesymmetry_'+kind+'1100.py')).read_text().replace('statesymmetry','nmrrelaxation').replace('StateSymmetry','NMRRelaxationExchange').replace('1100','2024')
 (w/('nmrrelaxation_'+kind+'2024.py')).write_text(s);exec(s,{})
s=(w/'NMRRelaxationExchangeGrammar2024.lean').read_text().replace('import «work».NMRRelaxationExchangeCarrier2024','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.NMRRelaxationExchangeGrammar','SFT.Chemistry.NMRRelaxationExchangeGrammar')
(r/'NMRRelaxationExchangeGrammar.lean').write_text(s)
s=(w/'NMRRelaxationExchangeEvidence2024.lean').read_text().replace('import «work».NMRRelaxationExchangeGrammar2024','import SFT.Chemistry.NMRRelaxationExchangeGrammar').replace('SFT.Physics.NMRRelaxationExchangeEvidence','SFT.Chemistry.NMRRelaxationExchangeEvidence')
a=s.index('def onePairWitness');b=s.index('def claimId',a)
s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean '+str(v).lower()+']' for n,e,v in spec.operational_witnesses)+']\n'+s[b:]
s=s.replace('branch := "physics"','branch := "chemistry"')
(r/'NMRRelaxationExchangeEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','NMRRelaxationExchange').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged original eight axes, 256 candidates and literal operational witnesses')
