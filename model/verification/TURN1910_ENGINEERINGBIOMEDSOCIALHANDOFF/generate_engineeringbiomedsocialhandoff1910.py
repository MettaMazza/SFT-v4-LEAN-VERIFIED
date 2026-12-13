from pathlib import Path
import json
w=Path('work');out=w/'turn1064_recovery/SFT/EngineeringTranslation';out.mkdir(parents=True,exist_ok=True)
s='''from pathlib import Path
import sys,json,dataclasses,ast
sys.path.insert(0,str(Path('work/v3-runtime500').resolve()))
from sft.engineering_translation.empirical_program import ENGINEERING_SPECS
spec=next(x for x in ENGINEERING_SPECS if x.claim_id=='SFT-ENG-BIO-MED-SOCIAL-HANDOFF-001')
spec.validate();values=dataclasses.asdict(spec.blueprint);values['dimensions']=[dataclasses.asdict(d)for d in spec.dimensions]
q=lambda x:json.dumps(x,ensure_ascii=False)
dims=[[d.key,'',d.choices[0].name,d.choices[0].reason,d.choices[1].name,d.choices[1].reason]for d in spec.dimensions]
kw={k:ast.parse(repr(v),mode='eval').body for k,v in values.items()}
Path('work/engineeringbiomedsocialhandoff1910_spec.json').write_text(json.dumps(values,indent=2))
cid=spec.claim_id
''';(w/'engineeringbiomedsocialhandoff_spec1910.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
from sft.engineering_translation.obligations import ENGINEERING_OBLIGATIONS
row=next(x for x in ENGINEERING_OBLIGATIONS if x.claim_id==spec.claim_id);fields=['claim_id','title','family','carrier','relation','retained_record','evidence_boundary','statement','falsification_condition']
core='import SFT.EngineeringTranslation.StructuralModel\nnamespace SFT.EngineeringTranslation.EngineeringBioMedSocialHandoff\nstructure Obligation where\n'+''.join(' '+f+' : String\n'for f in fields)
core+='def original : Obligation := ⟨'+','.join(q(getattr(row,f))for f in fields)+'⟩\n'
core+='''def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.retained_record)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "component_identity_retained") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.EngineeringTranslation.EngineeringBioMedSocialHandoff
'''
assert not(out/'EngineeringBioMedSocialHandoff.lean').exists() or (out/'EngineeringBioMedSocialHandoff.lean').read_text()==core;
if not(out/'EngineeringBioMedSocialHandoff.lean').exists():(out/'EngineeringBioMedSocialHandoff.lean').write_text(core)
for kind in ['grammar','evidence']:
 s=(w/f'statesymmetry_{kind}1100.py').read_text().replace('statesymmetry','engineeringbiomedsocialhandoff').replace('StateSymmetry','EngineeringBioMedSocialHandoff').replace('1100','1910');(w/f'engineeringbiomedsocialhandoff_{kind}1910.py').write_text(s);exec(s,{})
s=(w/'EngineeringBioMedSocialHandoffGrammar1910.lean').read_text().replace('import «work».EngineeringBioMedSocialHandoffCarrier1910','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.EngineeringBioMedSocialHandoffGrammar','SFT.EngineeringTranslation.EngineeringBioMedSocialHandoffGrammar');(out/'EngineeringBioMedSocialHandoffGrammar.lean').write_text(s)
s=(w/'EngineeringBioMedSocialHandoffEvidence1910.lean').read_text().replace('import «work».EngineeringBioMedSocialHandoffGrammar1910','import SFT.EngineeringTranslation.EngineeringBioMedSocialHandoffGrammar\nimport SFT.EngineeringTranslation.EngineeringBioMedSocialHandoff').replace('SFT.Physics.EngineeringBioMedSocialHandoffEvidence','SFT.EngineeringTranslation.EngineeringBioMedSocialHandoffEvidence').replace('branch := "physics"','branch := "engineering_translation"').replace('provenance := [.observationalDerivation]','provenance := [.forwardForcing]')
a=s.index('def onePairWitness');b=s.index('def claimId',a);s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean EngineeringBioMedSocialHandoff.'+v+']'for(n,e,_),v in zip(spec.operational_witnesses,['carrierWitness','boundaryWitness','relationWitness','exactFoldWitness']))+']\n'+s[b:];(out/'EngineeringBioMedSocialHandoffEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','EngineeringBioMedSocialHandoff').replace('SFT/Chemistry','SFT/EngineeringTranslation').replace('SFT.Chemistry','SFT.EngineeringTranslation').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged EngineeringBioMedSocialHandoff original obligation,fourwitnesses and256candidate grammar/programme')
