from pathlib import Path
w=Path('work');r=w/'turn1064_recovery';s=(r/'RamanTransitionIntensityValidationCases2026.lean').read_text().replace('RamanTransitionIntensity','FluorescenceYieldLifetime').replace('raman2025_source_views.json','fluorescence2027_source_views.json').replace('raman2026_custody_input.json','fluorescence2027_custody_input.json');a=s.index(' let worksheet ←');b=s.index(' let (recorded,extent)',a)
s=s[:a]+''' let spectrum ← IO.ofExcept (row.getObjVal? "spectrum" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM fun x=>x.getArr? >>= fun cells=>cells.toList.mapM Lean.Json.getStr?)
 let tables ← IO.ofExcept (row.getObjVal? "quantum_yield_tables" >>= convert)
 let lifetimeText ← IO.ofExcept (row.getObjValAs? String "lifetime_text")
 let inputs : ExtractedValues := ⟨spectrum,tables,lifetimeText⟩
'''+s[b:];s=s.replace('resolvedAnalysis analysis worksheet pdfTable replay recorded extent','resolvedAnalysis analysis inputs recorded extent');(r/'FluorescenceYieldLifetimeValidationCases2027.lean').write_text(s)
s=(w/'build_raman2026_validation_native.py').read_text().replace('RamanTransitionIntensity','FluorescenceYieldLifetime').replace('raman2026','fluorescence2027').replace('Cases2026','Cases2027');s=s.replace("'raman2025_program_native_build.json'","'raman2025_program_native_build.json','raman2026_validation_native_build.json','fluorescence2027_program_native_build.json'");(w/'build_fluorescence2027_validation_native.py').write_text(s)
s=(w/'prepare_raman2026_expected.py').read_text().replace('RAMAN_SPEC','FLUORESCENCE_SPEC').replace('raman2026','fluorescence2027').replace('raman2025_original_empirical.json','fluorescence2027_original_empirical.json');(w/'prepare_fluorescence2027_expected.py').write_text(s)
