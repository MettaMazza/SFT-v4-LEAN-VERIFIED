from pathlib import Path
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';p=r/'FluorescenceYieldLifetimeExperiment.lean';s=p.read_text();s='import SFT.Chemistry.FluorescenceYieldLifetime\n'+s;s=s.replace('if !([true,true,true,true,true,true,true,true].all id) then','if !(match SFT.Chemistry.FluorescenceYieldLifetime.witnesses with | .error _=>false | .ok xs=>xs.all id) then');p.write_text(s)
s=(r/'RamanTransitionIntensityValidation.lean').read_text().replace('RamanTransitionIntensity','FluorescenceYieldLifetime');a=s.index('def validate (');s=s[:a]+'''def validate (analysis inventory : Value) (files : List NuclideCarrierAnalysis.Snapshot)
 (extracted : List PhotoluminescenceSource.Extracted) (inputs : FluorescenceYieldLifetimeAnalysis.ExtractedValues)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Value := do
 validateSpec
 let (recorded,extent) ← PhotoluminescenceSource.sourcePrefix analysis inventory files extracted
 let (summary,checks) ← FluorescenceYieldLifetimeAnalysis.resolvedAnalysis analysis inputs recorded extent
 let omission := match FluorescenceYieldLifetimeAnalysis.resolvedAnalysis analysis inputs recorded extent true with
  | .error _=>true
  | .ok _=>false
 validateResolved summary checks omission derivationSeal host implementation before after
end SFT.Chemistry.FluorescenceYieldLifetimeValidation
''';(r/'FluorescenceYieldLifetimeValidation.lean').write_text(s)
s=(w/'build_fluorescence2027_analysis.py').read_text().replace("['FluorescenceYieldLifetimeAnalysis']","['FluorescenceYieldLifetimeExperiment','FluorescenceYieldLifetimeValidation']");(w/'build_fluorescence2027_rest.py').write_text(s)
r=w/'turn1064_recovery';p=r/'RamanTransitionIntensityProgram2025.lean';(r/'FluorescenceYieldLifetimeProgram2027.lean').write_text(p.read_text().replace('RamanTransitionIntensity','FluorescenceYieldLifetime'))
s=(w/'build_raman2025_program_native.py').read_text().replace('RamanTransitionIntensity','FluorescenceYieldLifetime').replace('raman2025','fluorescence2027').replace('Program2025','Program2027');s=s.replace("'nmrcoupling2023_validation_native_build.json'","'nmrcoupling2023_validation_native_build.json','raman2026_validation_native_build.json'");(w/'build_fluorescence2027_program_native.py').write_text(s)
s=(w/'check_raman2025_program.py').read_text().replace('raman2025','fluorescence2027').replace('pinned_fluorescence2027','pinned_raman2025').replace('RAMAN_SPEC','FLUORESCENCE_SPEC');(w/'check_fluorescence2027_program.py').write_text(s)
