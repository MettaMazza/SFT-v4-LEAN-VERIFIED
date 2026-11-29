from pathlib import Path
import json
w=Path('work');out=w/'turn1064_recovery/SFT/SocialCollectiveSystems';out.mkdir(parents=True,exist_ok=True)
s='''from pathlib import Path
import sys,json,dataclasses,ast
sys.path.insert(0,str(Path('work/v3-runtime500').resolve()))
from sft.social_collective_systems.empirical_program import SOCIAL_SPECS
spec=next(x for x in SOCIAL_SPECS if x.claim_id=='SFT-SOCIAL-INTERVENTION-001')
spec.validate();values=dataclasses.asdict(spec.blueprint);values['dimensions']=[dataclasses.asdict(d)for d in spec.dimensions]
q=lambda x:json.dumps(x,ensure_ascii=False)
dims=[[d.key,'',d.choices[0].name,d.choices[0].reason,d.choices[1].name,d.choices[1].reason]for d in spec.dimensions]
kw={k:ast.parse(repr(v),mode='eval').body for k,v in values.items()}
Path('work/socialintervention1814_spec.json').write_text(json.dumps(values,indent=2))
cid=spec.claim_id
''';(w/'socialintervention_spec1814.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
from sft.social_collective_systems.obligations import SOCIAL_OBLIGATIONS
row=next(x for x in SOCIAL_OBLIGATIONS if x.claim_id==spec.claim_id);fields=['claim_id','title','family','carrier','relation','retained_record','evidence_boundary','statement','falsification_condition']
core='import SFT.SocialCollectiveSystems.StructuralModel\nnamespace SFT.SocialCollectiveSystems.SocialIntervention\nstructure Obligation where\n'+''.join(' '+f+' : String\n'for f in fields)
core+='def original : Obligation := ⟨'+','.join(q(getattr(row,f))for f in fields)+'⟩\n'
core+='''def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "ordered_history") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.SocialCollectiveSystems.SocialIntervention
'''
assert not(out/'SocialIntervention.lean').exists();(out/'SocialIntervention.lean').write_text(core)
for kind in ['grammar','evidence']:
 s=(w/f'statesymmetry_{kind}1100.py').read_text().replace('statesymmetry','socialintervention').replace('StateSymmetry','SocialIntervention').replace('1100','1814');(w/f'socialintervention_{kind}1814.py').write_text(s);exec(s,{})
s=(w/'SocialInterventionGrammar1814.lean').read_text().replace('import «work».SocialInterventionCarrier1814','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.SocialInterventionGrammar','SFT.SocialCollectiveSystems.SocialInterventionGrammar');(out/'SocialInterventionGrammar.lean').write_text(s)
s=(w/'SocialInterventionEvidence1814.lean').read_text().replace('import «work».SocialInterventionGrammar1814','import SFT.SocialCollectiveSystems.SocialInterventionGrammar\nimport SFT.SocialCollectiveSystems.SocialIntervention').replace('SFT.Physics.SocialInterventionEvidence','SFT.SocialCollectiveSystems.SocialInterventionEvidence').replace('branch := "physics"','branch := "social_collective_systems"').replace('provenance := [.observationalDerivation]','provenance := [.forwardForcing]')
a=s.index('def onePairWitness');b=s.index('def claimId',a);s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean SocialIntervention.'+v+']'for(n,e,_),v in zip(spec.operational_witnesses,['carrierWitness','relationWitness','boundaryWitness','exactFoldWitness']))+']\n'+s[b:];(out/'SocialInterventionEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','SocialIntervention').replace('SFT/Chemistry','SFT/SocialCollectiveSystems').replace('SFT.Chemistry','SFT.SocialCollectiveSystems').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged SocialIntervention original obligation,fourwitnesses and256candidate grammar/programme')
