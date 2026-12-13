from pathlib import Path
w=Path('work');r=w/'turn1064_recovery';s=(r/'BiofamilyValidationProgram2127.lean').read_text();s=s[:s.index('def targetInput')];s=s.replace('SFT.Biology.PriorMechanismFamilyValidation','SFT.Medicine.PlaceboFamilyValidation');s+='''def loadFiles (row : Lean.Json) : IO (List SFT.Medicine.PlaceboFamilySource.Snapshot × List SFT.Medicine.PlaceboFamilySource.JsonDocument) := do
 let metadata ← IO.ofExcept (items row "files")
 let paths ← IO.ofExcept (items row "json_paths" >>= fun xs => xs.mapM Lean.Json.getStr?)
 let files ← metadata.mapM fun item => do
  let path ← IO.ofExcept (text item "path")
  let file ← IO.ofExcept (text item "file")
  pure (⟨path,← IO.FS.readBinFile file⟩ : SFT.Medicine.PlaceboFamilySource.Snapshot)
 let json ← paths.mapM fun path => do
  let bytes ← IO.ofExcept (SFT.Medicine.PlaceboFamilySource.readSnapshot files path)
  let raw := SFT.Biology.LifeOrganizationSource.decodeReplace bytes
  let value ← IO.ofExcept (Lean.Json.parse raw >>= convert (bytes.size+1))
  pure (⟨path,value⟩ : SFT.Medicine.PlaceboFamilySource.JsonDocument)
 pure (files,json)
def targetInput (row : Lean.Json) : Except String SFT.Medicine.PlaceboFamilySource.Result := do
 let a ← (← field row "resolved_target").getArr?
 let ids ← a[2]!.getArr?
 pure ⟨← a[0]!.getStr?,← a[1]!.getStr?,← ids.toList.mapM Lean.Json.getStr?,← convert 10000 a[3]!⟩
def main (args : List String) : IO Unit := do
 let sourceMode := args.headD "" == "sources"
 let raw ← IO.FS.readFile (if sourceMode then "work/placeboempirical2131_source_cases.json" else "work/placeboempirical2131_empirical_cases.json")
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let mut results : List CJ := []
 for row in cases.toList do
  let name ← IO.ofExcept (text row "name")
  let (files,json) ← loadFiles row
  if sourceMode then
   let outcome : CJ := match SFT.Medicine.PlaceboFamilySource.sourceTarget files json with
    | .error e => .object [("error",.text e)]
    | .ok target => .object [("ok",SFT.Medicine.PlaceboFamilySource.resultValue target)]
   results := results++[.object [("name",.text name),("result",outcome)]]
  else
   let derivation ← IO.ofExcept (text row "seal")
   let host ← IO.ofExcept (text row "host")
   let implementation ← IO.ofExcept (text row "implementation")
   let before ← IO.ofExcept (field row "before" >>= snapshotInput)
   let after ← IO.ofExcept (field row "after" >>= snapshotInput)
   let outcome : Except String Validation := if name=="original" then
    validate files json derivation host implementation before after
    else do
     let target ← targetInput row
     validateResolved target derivation host implementation before after
   let value : CJ := match outcome with
    | .error e => .text e
    | .ok result => result.value
   results := results++[.object [("name",.text name),("result",value)]]
 IO.println (SFT.Host.Canonical.render (.array results))
''';(r/'PlaceboFamilyValidationProgram2131.lean').write_text(s)
s=(w/'build_biofamily2127_validation_native.py').read_text().replace('biofamily2127_validation','placeboempirical2131_validation').replace('BiofamilyValidationProgram2127','PlaceboFamilyValidationProgram2131').replace("visit('SFT.Biology.PriorMechanismFamilyValidation')","visit('SFT.Medicine.PlaceboFamilyValidation')").replace('biofamily2127_native','placeboempirical2131_native')
s=s.replace('objects=[]',"for receipt_name in ['biofamily2127_validation_program_native_build.json','placeborecord2130_entry_program_native_build.json']:\n extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'\n for row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
(w/'build_placeboempirical2131_validation_native.py').write_text(s)
