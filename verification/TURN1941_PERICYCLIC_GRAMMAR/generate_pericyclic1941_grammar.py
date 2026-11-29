from pathlib import Path
w=Path('work');out=w/'turn1064_recovery/SFT/Chemistry'
s=(w/'statesymmetry_spec1100.py').read_text().replace('from sft.chemistry.state_symmetry_batch_v1 import STATE_SYMMETRY_SPEC','from sft.chemistry.pericyclic_reaction_batch_v1 import PERICYCLIC_REACTION_SPEC as STATE_SYMMETRY_SPEC').replace('statesymmetry1100','pericyclic1941')
(w/'pericyclic_spec1941.py').write_text(s)
for kind in ['grammar','evidence']:
 s=(w/f'coordgeometry_{kind}1446.py').read_text().replace('coordgeometry','pericyclic').replace('CoordinationGeometry','Pericyclic').replace('1446','1941')
 (w/f'pericyclic_{kind}1941.py').write_text(s);ns={};exec(s,ns)
s=(w/'PericyclicGrammar1941.lean').read_text().replace('import «work».PericyclicCarrier1941','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.PericyclicGrammar','SFT.Chemistry.PericyclicGrammar').replace('namespace SFT.Chemistry.PericyclicGrammar','namespace SFT.Chemistry.PericyclicGrammar\nset_option maxHeartbeats 20000000')
(out/'PericyclicGrammar.lean').write_text(s)
s=(w/'PericyclicEvidence1941.lean').read_text().replace('import «work».PericyclicGrammar1941','import SFT.Chemistry.PericyclicGrammar\nimport SFT.Chemistry.PericyclicWitnesses').replace('SFT.Physics.PericyclicEvidence','SFT.Chemistry.PericyclicEvidence').replace('branch := "physics"','branch := "chemistry"')
a=s.index('def onePairWitness');b=s.index('def claimId',a);spec=ns['spec'];q=ns['q'];assert len(spec.operational_witnesses)==10
s=s[:a]+'''def witnessPassed (n : Nat) : Bool := match PericyclicWitnesses.witnesses with
 | .error _ => false
 | .ok rows => (rows.drop n).headD false
'''+ 'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean (witnessPassed '+str(i)+')]'for i,(n,e,_)in enumerate(spec.operational_witnesses))+']\n'+s[b:]
(out/'PericyclicEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','Pericyclic').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
s=(w/'build_addition1501_grammar_only.py').read_text().replace('AdditionGrammar','PericyclicGrammar').replace('AdditionGraphAudit','PericyclicGrammarAudit').replace('addition1501','pericyclic1941').replace('1501_build','1941_build').replace('1501.lean','1941.lean')
(w/'build_pericyclic1941_grammar.py').write_text(s)
print('Generated original Pericyclic 256 alternatives and ten native witness bindings')
