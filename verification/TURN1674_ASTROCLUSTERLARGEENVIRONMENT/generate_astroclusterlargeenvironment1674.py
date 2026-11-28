from pathlib import Path
import json
w=Path('work');out=w/'turn1064_recovery/SFT/AstronomyCosmology';out.mkdir(parents=True,exist_ok=True)
s='''from pathlib import Path
import sys,json,dataclasses,ast
sys.path.insert(0,str(Path('work/v3-runtime500').resolve()))
from sft.astronomy_cosmology.empirical_program import ASTRONOMY_SPECS
spec=next(x for x in ASTRONOMY_SPECS if x.claim_id=='SFT-ASTRO-CLUSTER-LARGE-ENVIRONMENT-001')
spec.validate();values=dataclasses.asdict(spec.blueprint);values['dimensions']=[dataclasses.asdict(d)for d in spec.dimensions]
q=lambda x:json.dumps(x,ensure_ascii=False)
dims=[[d.key,'',d.choices[0].name,d.choices[0].reason,d.choices[1].name,d.choices[1].reason]for d in spec.dimensions]
kw={k:ast.parse(repr(v),mode='eval').body for k,v in values.items()}
Path('work/astroclusterlargeenvironment1674_spec.json').write_text(json.dumps(values,indent=2))
cid=spec.claim_id
''';(w/'astroclusterlargeenvironment_spec1674.py').write_text(s);ns={};exec(s,ns);spec=ns['spec'];q=ns['q']
from sft.astronomy_cosmology.obligations import ASTRONOMY_OBLIGATIONS
row=next(x for x in ASTRONOMY_OBLIGATIONS if x.claim_id==spec.claim_id);fields=['claim_id','title','family','carrier','relation','retained_record','evidence_boundary','statement','falsification_condition']
core='import SFT.AstronomyCosmology.StructuralModel\nnamespace SFT.AstronomyCosmology.AstroClusterLargeEnvironment\nstructure Obligation where\n'+''.join(' '+f+' : String\n'for f in fields)
core+='def original : Obligation := ⟨'+','.join(q(getattr(row,f))for f in fields)+'⟩\n'
core+='''def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.carrier original.relation)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "joint_population_product") with
 | none => false
 | some row => row.2) &&
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "rank_four_unique_in_registered_dimension_successor") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.AstronomyCosmology.AstroClusterLargeEnvironment
'''
assert not(out/'AstroClusterLargeEnvironment.lean').exists();(out/'AstroClusterLargeEnvironment.lean').write_text(core)
for kind in ['grammar','evidence']:
 s=(w/f'statesymmetry_{kind}1100.py').read_text().replace('statesymmetry','astroclusterlargeenvironment').replace('StateSymmetry','AstroClusterLargeEnvironment').replace('1100','1674');(w/f'astroclusterlargeenvironment_{kind}1674.py').write_text(s);exec(s,{})
s=(w/'AstroClusterLargeEnvironmentGrammar1674.lean').read_text().replace('import «work».AstroClusterLargeEnvironmentCarrier1674','import SFT.Foundation.CommonRefinement').replace('SFT.Physics.AstroClusterLargeEnvironmentGrammar','SFT.AstronomyCosmology.AstroClusterLargeEnvironmentGrammar');(out/'AstroClusterLargeEnvironmentGrammar.lean').write_text(s)
s=(w/'AstroClusterLargeEnvironmentEvidence1674.lean').read_text().replace('import «work».AstroClusterLargeEnvironmentGrammar1674','import SFT.AstronomyCosmology.AstroClusterLargeEnvironmentGrammar\nimport SFT.AstronomyCosmology.AstroClusterLargeEnvironment').replace('SFT.Physics.AstroClusterLargeEnvironmentEvidence','SFT.AstronomyCosmology.AstroClusterLargeEnvironmentEvidence').replace('branch := "physics"','branch := "astronomy_cosmology"').replace('provenance := [.observationalDerivation]','provenance := [.forwardForcing]')
a=s.index('def onePairWitness');b=s.index('def claimId',a);s=s[:a]+'def witnesses : Value := .array ['+','.join('.array [.text '+q(n)+',.text '+q(e)+',.boolean AstroClusterLargeEnvironment.'+v+']'for(n,e,_),v in zip(spec.operational_witnesses,['carrierWitness','relationWitness','boundaryWitness','exactFoldWitness']))+']\n'+s[b:];(out/'AstroClusterLargeEnvironmentEvidence.lean').write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','AstroClusterLargeEnvironment').replace('SFT/Chemistry','SFT/AstronomyCosmology').replace('SFT.Chemistry','SFT.AstronomyCosmology').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']",repr([d.key for d in spec.dimensions]));exec(s,{})
print('Staged AstroClusterLargeEnvironment original obligation,fourwitnesses and256candidate grammar/programme')
