from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery';p=w/'pinned_analytical2029/experiments/external_sources/chemistry/snapshots/anal-012-022-whole-subfield-v1/complete-postseal-analysis-v1.json'
def doc(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['boolean',x]
 if isinstance(x,int):return ['integer',x]
 if isinstance(x,float):return ['decimal',json.dumps(x,allow_nan=False)]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,list):return ['array',list(map(doc,x))]
 if isinstance(x,dict):return ['object',[[k,doc(v)]for k,v in x.items()]]
data=json.loads((w/'infraredline2030_custody_input.json').read_text());data['analysis_document']=doc(json.loads(p.read_text()));(w/'infraredline2030_empirical_input.json').write_text(json.dumps(data,ensure_ascii=False))
s=(w/'MassIsotopeFragmentValidationProgram1310.lean').read_text().replace('MassIsotopeFragment','InfraredLineIntensity').replace('massvector1310','infraredline2030').replace('pinned1310','pinned_analytical2029')
a=s.index(' let result ← IO.ofExcept');s=s[:a]+''' let source ← IO.ofExcept (InfraredLineIntensityAnalysis.sourcePrefix analysis files)
 let (summary,checks) ← IO.ofExcept (InfraredLineIntensityAnalysis.resolvedAnalysis source (XrayDiffractionJSON.view analysis) files)
 let omission := match InfraredLineIntensityAnalysis.resolvedAnalysis source (XrayDiffractionJSON.view analysis) files true with
  | .error _=>true
  | .ok _=>false
 let result ← IO.ofExcept (InfraredLineIntensityValidation.validateResolved summary checks omission derivationSeal host implementation before after)
 let output : CJ := .object [("summary",summary),("checks",.object (checks.map (fun (k,v)=>(k,.boolean v)))),
  ("omission_rejected",.boolean omission),("empirical",result),("program",InfraredLineIntensityExperiment.predictionDocument),
  ("registration",InfraredLineIntensityExperiment.registration)]
 IO.println (SFT.Host.Canonical.render output)
''';(r/'InfraredLineIntensityValidationProgram2030.lean').write_text(s)
s=(w/'build_infraredline2030_program_native.py').read_text().replace("visit('SFT.Chemistry.InfraredLineIntensityEvidence')","visit('SFT.Chemistry.InfraredLineIntensityValidation')").replace('infraredline2030_program','infraredline2030_validation').replace('InfraredLineIntensityProgram2030','InfraredLineIntensityValidationProgram2030').replace("'phosphorescence2028_program_native_build.json'","'phosphorescence2028_program_native_build.json','phosphorescence2028_validation_native_build.json'")
s=s.replace("prior=Path('/Volumes/One Touch/SFT native runtime/analytical2029_program_native')/(module+'.c')","""prior=Path('/Volumes/One Touch/SFT native runtime/analytical2030_program_native')/(module+'.c')
  if not prior.exists():prior=Path('/Volumes/One Touch/SFT native runtime/analytical2030_validation_native')/(module+'.c')
  if not prior.exists():prior=Path('/Volumes/One Touch/SFT native runtime/analytical2029_program_native')/(module+'.c')""")
(w/'build_infraredline2030_validation_native.py').write_text(s)
