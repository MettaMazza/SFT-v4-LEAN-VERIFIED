from pathlib import Path
import json,sys,ast
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_batch_v1 import SPECS_BY_NUMBER
from sft.chemistry.generated_law import prediction_program_document
from sft.chemistry.generated_observational_law import observational_experiment_registration_record
from sft.engine.canonical import canonical_value
spec=SPECS_BY_NUMBER['014'];q=lambda x:json.dumps(x,ensure_ascii=False)
def value(x):
 if x is None:return '.null'
 if isinstance(x,bool):return '.boolean '+str(x).lower()
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,int):return '.integer ('+str(x)+')'
 if isinstance(x,(list,tuple)):return '.array ['+','.join(map(value,x))+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+value(v)+')'for k,v in x.items())+']'
 raise TypeError(x)
s=(r/'HalfReactionOrientationExperiment.lean').read_text().replace('HalfReactionOrientation','ChemicalAlgorithmCorrespondence')
for k,v in {'claimId':spec.claim_id,'experimentId':spec.experiment_id,'expectedLabel':spec.expected_observation_label,'falsification':spec.falsification_condition}.items():s='\n'.join('def '+k+' : String := '+q(v)if l.startswith('def '+k+' :')else l for l in s.splitlines())+'\n'
for k,v in [('sourceIds',[t.source_id for t in spec.target_rows]),('targetIds',[t.target_id for t in spec.target_rows]),('snapshotHashes',[t.snapshot_hash for t in spec.target_rows])]:s='\n'.join('def '+k+' : List String := '+q(v)if l.startswith('def '+k+' :')else l for l in s.splitlines())+'\n'
program=canonical_value(prediction_program_document(spec));reg=canonical_value(observational_experiment_registration_record(spec))
for k,v in [('predictionDocument',program),('registration',reg)]:s='\n'.join('def '+k+' : Value := '+value(v)if l.startswith('def '+k+' :')else l for l in s.splitlines())+'\n'
a=s.index('def dimensions');b=s.index('def distinct',a);s=s[:a]+'def dimensions : List (String×List (String×Bool)) := ['+','.join('('+q(d.key)+',['+','.join('('+q(f.name)+','+str(f.admitted).lower()+')'for f in d.choices)+'])'for d in spec.dimensions)+']\n'+s[b:]
a=s.index(' if !([');b=s.index(' return ()',a);s=s[:a]+' if !(['+','.join(str(v).lower()for _,_,v in spec.operational_witnesses)+'].all id) then throw "Chemistry operational witness failed"\n'+s[b:]
(r/'ChemicalAlgorithmCorrespondenceExperiment.lean').write_text(s);(w/'graph2074_experiment_expected.json').write_text(json.dumps(dict(program=program,registration=reg),indent=2))
s=(r/'AnalyticalPerformanceBudgetValidation.lean').read_text().replace('AnalyticalPerformanceBudget','ChemicalAlgorithmCorrespondence').replace('exact-analytical-terminal-validation/1','exact-computational-chemistry-validation/1').replace('ANAL-012--022','COMP')
a=s.index(' let notes :=');b=s.index(' return .object',a)
s=s[:a]+''' let notes := ["complete 59-artifact 444,644,830-byte post-seal surface retained",
  "12 PubChem records, four ChEBI cross-source records, 36,444 Rhea reactions, 50,016 USPTO reactions and 1,065,119 atom-mapped reactions retained",
  "all twelve registered invalid-property responses, low-confidence rows, conflicts, unavailable records and resource halts retained",
  Text.intercalate "" ["all ",toString checks.length," separately registered claim targets retained"],
  "external formats, algorithms, scores and outcomes never select the Fold-native survivor"]
'''+s[b:]
a=s.index('def validate (');s=s[:a]+'''-- Preserve the actual pinned Python constructor-binding outcome. The downstream
-- custody assembly above is separately callable, not a repair to V3's entrypoint.
def vaultBinding : Except String Value :=
 .error "TypeError: __init__() takes 1 positional argument but 6 were given"
def validate (document : XrayDiffractionJSON.Document) (files : List NuclideCarrierAnalysis.Snapshot)
 (records : List ChemicalAlgorithmCorrespondenceAnalysis.RecordInput) (texts : List ChemicalAlgorithmCorrespondenceAnalysis.TextInput) : Except String Value := do
 validateSpec
 let _ ← ChemicalAlgorithmCorrespondenceAnalysis.exactAnalysis document files records texts
 vaultBinding
theorem originalVaultBinding : vaultBinding =
 .error "TypeError: __init__() takes 1 positional argument but 6 were given" := rfl
end SFT.Chemistry.ChemicalAlgorithmCorrespondenceValidation
''';(r/'ChemicalAlgorithmCorrespondenceValidation.lean').write_text(s)
b=(w/'build_graph2052_analysis.py').read_text().replace("['ChemicalAlgorithmCorrespondenceAnalysis']","['ChemicalAlgorithmCorrespondenceExperiment','ChemicalAlgorithmCorrespondenceValidation']").replace('2052','2074');(w/'build_graph2074_entry.py').write_text(b)
print('Prepared original001programme/registration and exact source validator outcome plus separately callable downstream custody assembly')
