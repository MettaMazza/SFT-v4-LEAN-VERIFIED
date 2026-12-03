from pathlib import Path
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';p=r/'PhosphorescenceIntersystemExperiment.lean';s=p.read_text();s='import SFT.Chemistry.PhosphorescenceIntersystem\n'+s;s=s.replace('if !([true,true,true,true,true,true,true,true].all id) then','if !(match SFT.Chemistry.PhosphorescenceIntersystem.witnesses with | .error _=>false | .ok xs=>xs.all id) then');p.write_text(s)
s=(r/'RamanTransitionIntensityValidation.lean').read_text().replace('RamanTransitionIntensity','PhosphorescenceIntersystem');a=s.index('def validate (');s=s[:a]+'''def validate (analysis inventory : Value) (files : List NuclideCarrierAnalysis.Snapshot)
 (extracted : List PhotoluminescenceSource.Extracted) (inputs : List String)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Value := do
 validateSpec
 let (recorded,extent) ← PhotoluminescenceSource.sourcePrefix analysis inventory files extracted
 let (summary,checks) ← PhosphorescenceIntersystemAnalysis.resolvedAnalysis analysis inputs recorded extent
 let omission := match PhosphorescenceIntersystemAnalysis.resolvedAnalysis analysis inputs recorded extent true with
  | .error _=>true
  | .ok _=>false
 validateResolved summary checks omission derivationSeal host implementation before after
end SFT.Chemistry.PhosphorescenceIntersystemValidation
''';(r/'PhosphorescenceIntersystemValidation.lean').write_text(s)
s=(w/'build_phosphorescence2028_analysis.py').read_text().replace("['PhosphorescenceIntersystemAnalysis']","['PhosphorescenceIntersystemExperiment','PhosphorescenceIntersystemValidation']");(w/'build_phosphorescence2028_rest.py').write_text(s)
r=w/'turn1064_recovery';p=r/'RamanTransitionIntensityProgram2025.lean';(r/'PhosphorescenceIntersystemProgram2028.lean').write_text(p.read_text().replace('RamanTransitionIntensity','PhosphorescenceIntersystem'))
s=(w/'build_raman2025_program_native.py').read_text().replace('RamanTransitionIntensity','PhosphorescenceIntersystem').replace('raman2025','phosphorescence2028').replace('Program2025','Program2028');s=s.replace("'nmrcoupling2023_validation_native_build.json'","'nmrcoupling2023_validation_native_build.json','raman2026_validation_native_build.json'");(w/'build_phosphorescence2028_program_native.py').write_text(s)
s=(w/'check_raman2025_program.py').read_text().replace('raman2025','phosphorescence2028').replace('pinned_phosphorescence2028','pinned_raman2025').replace('RAMAN_SPEC','PHOSPHORESCENCE_SPEC');(w/'check_phosphorescence2028_program.py').write_text(s)
