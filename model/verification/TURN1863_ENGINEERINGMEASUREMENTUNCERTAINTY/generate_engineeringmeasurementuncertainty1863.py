from pathlib import Path
import json
w=Path('work');out=w/'turn1064_recovery/SFT/EngineeringTranslation';out.mkdir(parents=True,exist_ok=True)
s='''from pathlib import Path
import sys,json,dataclasses,ast
sys.path.insert(0,str(Path('work/v3-runtime500').resolve()))
from sft.engineering_translation.empirical_program import ENGINEERING_SPECS
spec=next(x for x in ENGINEERING_SPECS if x.claim_id=='SFT-ENG-MEASUREMENT-UNCERTAINTY-001')
spec.validate();values=dataclasses.asdict(spec.blueprint);values['dimensions']=[dataclasses.asdict(d)for d in spec.dimensions]
q=lambda x:json.dumps(x,ensure_ascii=False)
dims=[[d.key,'',d.choices[0].name,d.choices[0].reason,d.choices[1].name,d.choices[1].reason]for d in spec.dimensions]
kw={k:ast.parse(repr(v),mode='eval').body for k,v in values.items()}
Path('work/engineeringmeasurementuncertainty1863_spec.json').write_text(json.dumps(values,indent=2))
cid=spec.claim_id
''';(w/'engineeringmeasurementuncertainty_spec1863.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
from sft.engineering_translation.obligations import ENGINEERING_OBLIGATIONS
row=next(x for x in ENGINEERING_OBLIGATIONS if x.claim_id==spec.claim_id);fields=['claim_id','title','family','carrier','relation','retained_record','evidence_boundary','statement','falsification_condition']
core='import SFT.EngineeringTranslation.StructuralModel\nnamespace SFT.EngineeringTranslation.EngineeringMeasurementUncertainty\nstructure Obligation where\n'+''.join(' '+f+' : String\n'for f in fields)
core+='def original : Obligation := ⟨'+','.join(q(getattr(row,f))for f in fields)+'⟩\n'
core+='''def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.retained_record)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "evidence_classes_distinct") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.EngineeringTranslation.EngineeringMeasurementUncertainty
'''
assert not(out/'EngineeringMeasurementUncertainty.lean').exists() or (out/'EngineeringMeasurementUncertainty.lean').read_text()==core;
if not(out/'EngineeringMeasurementUncertainty.lean').exists():(out/'EngineeringMeasurementUncertainty.lean').write_text(core)
for kind in ['grammar','evidence']:
 s=(w/f'statesymmetry_{kind}1100.py').read_text().replace('statesymmetry','engineeringmeasurementuncertainty').replace('StateSymmetry','EngineeringMeasurementUncertainty').replace('1100','1863');(w/f'engineeringmeasurementuncertainty_{kind}1863.py').write_text(s);exec(s,{})
s=(w/'EngineeringMeasurementUncertaintyGrammar1863.lean').read_text().replace('import «work».EngineeringMeasurementUncertaintyCarrier1863','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.EngineeringMeasurementUncertaintyGrammar','SFT.EngineeringTranslation.EngineeringMeasurementUncertaintyGrammar');(out/'EngineeringMeasurementUncertaintyGrammar.lean').write_text(s)
s=(w/'EngineeringMeasurementUncertaintyEvidence1863.lean').read_text().replace('import «work».EngineeringMeasurementUncertaintyGrammar1863','import SFT.EngineeringTranslation.EngineeringMeasurementUncertaintyGrammar\nimport SFT.EngineeringTranslation.EngineeringMeasurementUncertainty').replace('SFT.Physics.EngineeringMeasurementUncertaintyEvidence','SFT.EngineeringTranslation.EngineeringMeasurementUncertaintyEvidence').replace('branch := "physics"','branch := "engineering_translation"').replace('provenance := [.observationalDerivation]','provenance := [.forwardForcing]')
a=s.index('def onePairWitness');b=s.index('def claimId',a);s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean EngineeringMeasurementUncertainty.'+v+']'for(n,e,_),v in zip(spec.operational_witnesses,['carrierWitness','boundaryWitness','relationWitness','exactFoldWitness']))+']\n'+s[b:];(out/'EngineeringMeasurementUncertaintyEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','EngineeringMeasurementUncertainty').replace('SFT/Chemistry','SFT/EngineeringTranslation').replace('SFT.Chemistry','SFT.EngineeringTranslation').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged EngineeringMeasurementUncertainty original obligation,fourwitnesses and256candidate grammar/programme')
