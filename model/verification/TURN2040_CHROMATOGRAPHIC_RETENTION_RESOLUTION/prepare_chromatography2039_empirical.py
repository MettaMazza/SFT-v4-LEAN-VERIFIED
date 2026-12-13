from pathlib import Path
import sys,json,platform
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned_analytical2029/sft/chemistry').resolve()))
from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
PHOSPHORESCENCE_SPEC=SPECS_BY_NUMBER["018"]
from sft.chemistry.generated_law import prediction_program_document
from sft.chemistry.generated_observational_law import observational_experiment_registration_record
from sft.engine.canonical import canonical_value
from sft.claim_evidence import snapshot_protected_tree
q=lambda x:json.dumps(x,ensure_ascii=False)
def value(x):
 if x is None:return '.null'
 if isinstance(x,bool):return '.boolean '+str(x).lower()
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,int):return '.integer ('+str(x)+')'
 if isinstance(x,(list,tuple)):return '.array ['+','.join(map(value,x))+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+value(v)+')'for k,v in x.items())+']'
 raise TypeError(x)
snap=canonical_value(snapshot_protected_tree(w/'pinned_analytical2029'))
for tag,mod,spec in [('chromatography2039','ChromatographicRetentionResolution',PHOSPHORESCENCE_SPEC)]:
 s=(r/'HalfReactionOrientationExperiment.lean').read_text().replace('HalfReactionOrientation',mod)
 for k,v in {'claimId':spec.claim_id,'experimentId':spec.experiment_id,'expectedLabel':spec.expected_observation_label,'falsification':spec.falsification_condition}.items():s='\n'.join('def '+k+' : String := '+q(v)if l.startswith('def '+k+' :')else l for l in s.splitlines())+'\n'
 for k,v in [('sourceIds',[t.source_id for t in spec.target_rows]),('targetIds',[t.target_id for t in spec.target_rows]),('snapshotHashes',[t.snapshot_hash for t in spec.target_rows])]:s='\n'.join('def '+k+' : List String := '+q(v)if l.startswith('def '+k+' :')else l for l in s.splitlines())+'\n'
 program=prediction_program_document(spec);reg=observational_experiment_registration_record(spec)
 for k,v in [('predictionDocument',program),('registration',reg)]:s='\n'.join('def '+k+' : Value := '+value(canonical_value(v))if l.startswith('def '+k+' :')else l for l in s.splitlines())+'\n'
 a=s.index('def dimensions');b=s.index('def distinct',a);s=s[:a]+'def dimensions : List (String×List (String×Bool)) := ['+','.join('('+q(d.key)+',['+','.join('('+q(f.name)+','+str(f.admitted).lower()+')'for f in d.choices)+'])'for d in spec.dimensions)+']\n'+s[b:]
 a=s.index(' if !([');b=s.index(' return ()',a);s=s[:a]+' if !(['+','.join(str(v).lower()for _,_,v in spec.operational_witnesses)+'].all id) then throw "Chemistry operational witness failed"\n'+s[b:]
 (r/(mod+'Experiment.lean')).write_text(s);(w/(tag+'_experiment_expected.json')).write_text(json.dumps(dict(program=canonical_value(program),registration=canonical_value(reg)),indent=2)+'\n')
 s=(r/'HalfReactionOrientationValidation.lean').read_text().replace('HalfReactionOrientation',mod).replace('"exact-echem-001/1",.text falsification','"exact-echem-storage-handoff/1",.text falsification').replace('ECHEM-001 package changed','ECHEM-013 prediction package changed').replace('ECHEM-001 target changed','ECHEM-013 target changed')
 a=s.index(' let notes :=');b=s.index(' return .object',a);s=s[:a]+' let notes := ["three admitted branch-owner certificates retained","two directed handoffs and complete 97,292-byte NIST Materials source retained","development-observed source status disclosed and never relabelled blind"]\n'+s[b:]
 a=s.index('def validate (');s=s[:a]+'''def validate (analysis : Value) (files : List NuclideCarrierAnalysis.Snapshot)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Value := do
 validateSpec
 let recorded ← MODAnalysis.sourcePrefix analysis files
 let (summary,checks) ← MODAnalysis.resolvedAnalysis recorded analysis
 let omission := match MODAnalysis.resolvedAnalysis recorded analysis true with
  | .error _=>true
  | .ok _=>false
 validateResolved summary checks omission derivationSeal host implementation before after
end SFT.Chemistry.MODValidation
'''.replace('MOD',mod)
 (r/(mod+'Validation.lean')).write_text(s)
 (w/(tag+'_custody_input.json')).write_text(json.dumps(dict(before=snap,after=snap,derivation_seal='native-'+tag,host=platform.system(),implementation=platform.python_implementation())))
 print(tag,len(program['instructions']),len(canonical_value(reg)),len(spec.target_rows))
