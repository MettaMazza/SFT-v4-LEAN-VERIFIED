from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(r/'NMRRelaxationExchangeValidationCases2024.lean').read_text();a=s.index('def main :');s=s[:a].replace('NMRRelaxationExchange','RamanTransitionIntensity').replace('open SFT.Chemistry.NMRSourceSurface','open SFT.Chemistry.PhotoluminescenceSource')+'''def main : IO Unit := do
 let raw ← IO.FS.readFile "work/raman2025_source_views.json"
 let row ← IO.ofExcept (Lean.Json.parse raw)
 let inventoryRaw ← IO.FS.readFile "work/pinned_raman2025/experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/source-inventory-v1.json"
 let inventory ← IO.ofExcept (Lean.Json.parse inventoryRaw >>= convert)
 let analysisRaw ← IO.FS.readFile "work/pinned_raman2025/experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/complete-postseal-analysis-v1.json"
 let analysis ← IO.ofExcept (Lean.Json.parse analysisRaw >>= convert)
 let files ← authorities.mapM fun (path,_)=>do
  let bytes ← IO.FS.readBinFile (System.FilePath.mk ("work/pinned_raman2025/"++path))
  pure (⟨path,bytes⟩ : SFT.Materials.MaterialSource.Snapshot)
 let jextracted ← IO.ofExcept (row.getObjVal? "source_views" >>= Lean.Json.getArr?)
 let extracted ← IO.ofExcept (jextracted.toList.mapM fun j=>do
  let path ← j.getObjValAs? String "path"
  let pages := (j.getObjValAs? Nat "pdf_pages").toOption.getD 0
  let xml := (j.getObjValAs? Bool "xml_parsed").toOption.getD false
  let workbook := (j.getObjValAs? Bool "workbook_opened").toOption.getD false
  pure (⟨path,pages,xml,workbook⟩ : Extracted))
 let worksheet ← IO.ofExcept (row.getObjVal? "worksheet_rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM fun x=>do
  let shift ← x.getObjValAs? String "shift_token"
  let curves ← x.getObjVal? "curve_tokens" >>= Lean.Json.getArr? >>= fun ys=>ys.toList.mapM Lean.Json.getStr?
  pure (⟨shift,curves⟩ : WorksheetRow))
 let pdfTable ← IO.ofExcept (row.getObjVal? "pdf_source_table" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM fun x=>do
  let cells ← x.getArr?
  cells.toList.mapM fun y=>if y==.null then pure none else do pure (some (← y.getStr?)))
 let replayRaw ← IO.FS.readFile "work/raman2026_replay_result.json"
 let replayJson ← IO.ofExcept (Lean.Json.parse replayRaw)
 let replay : ExternalReplay := ⟨← IO.ofExcept (replayJson.getObjValAs? Nat "maximum_bits"),← IO.ofExcept (replayJson.getObjValAs? String "maximum_repr")⟩
 let (recorded,extent) ← IO.ofExcept (sourcePrefix analysis inventory files extracted)
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis analysis worksheet pdfTable replay recorded extent)
 let omission := match resolvedAnalysis analysis worksheet pdfTable replay recorded extent true with
  | .ok _=>false
  | .error _=>true
 let result : Canonical.Value := .object [("summary",summary),("checks",.object (checks.map (fun (k,b)=>(k,.boolean b)))),("omission_rejected",.boolean omission)]
 let custodyRaw ← IO.FS.readFile "work/raman2026_custody_input.json"
 let custody ← IO.ofExcept (Lean.Json.parse custodyRaw)
 let before ← IO.ofExcept (custody.getObjVal? "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (custody.getObjVal? "after" >>= protectedSnapshot)
 let derivationSeal ← IO.ofExcept (custody.getObjValAs? String "derivation_seal")
 let host ← IO.ofExcept (custody.getObjValAs? String "host")
 let implementation ← IO.ofExcept (custody.getObjValAs? String "implementation")
 let empirical ← IO.ofExcept (SFT.Chemistry.RamanTransitionIntensityValidation.validateResolved summary checks omission derivationSeal host implementation before after)
 IO.ofExcept SFT.Chemistry.RamanTransitionIntensityExperiment.validateSpec
 let experiment : Canonical.Value := .object [("program",SFT.Chemistry.RamanTransitionIntensityExperiment.predictionDocument),("registration",SFT.Chemistry.RamanTransitionIntensityExperiment.registration)]
 IO.println (Canonical.render (.object [("analysis",result),("empirical",empirical),("experiment",experiment)]))
''';(r/'RamanTransitionIntensityValidationCases2026.lean').write_text(s)
s=(w/'build_nmrrelaxation2024_validation_native.py').read_text().replace('nmrrelaxation2024','raman2026').replace('NMRRelaxationExchange','RamanTransitionIntensity').replace('Cases2024','Cases2026').replace("out=w/'raman2026_validation_native'","out=Path('/Volumes/One Touch/SFT native runtime/raman2026_validation_native')");s=s.replace("'nmrcoupling2023_validation_native_build.json'","'nmrcoupling2023_validation_native_build.json','nmrrelaxation2024_validation_native_build.json','raman2025_program_native_build.json'");(w/'build_raman2026_validation_native.py').write_text(s)
