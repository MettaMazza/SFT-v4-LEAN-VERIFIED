from pathlib import Path
w=Path('work');r=w/'turn1064_recovery'
s=(r/'SmithiumFamilyValidationProgram2120.lean').read_text();s=s[:s.index('def main')];s=s.replace('SFT.Chemistry.SmithiumFamilyValidation','SFT.Biology.PriorMechanismFamilyValidation')
s+='''def targetInput (row : Lean.Json) : Except String SFT.Biology.PriorMechanismFamily.Result := do
 let a ← (← field row "target").getArr?
 let ids ← a[2]!.getArr?
 pure ⟨← a[0]!.getStr?,← a[1]!.getStr?,← ids.toList.mapM Lean.Json.getStr?⟩
def main (args : List String) : IO Unit := do
 if args.headD "" == "sources" then
  let raw ← IO.FS.readFile "work/biofamily2127_source_files.json"
  let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
  let files ← rows.toList.mapM fun row => do
   let path ← IO.ofExcept (text row "path")
   let file ← IO.ofExcept (text row "file")
   pure (⟨path,← IO.FS.readBinFile file⟩ : SFT.Biology.PriorMechanismFamily.Snapshot)
  let encode (x : Except String SFT.Biology.PriorMechanismFamily.Result) : CJ := match x with
   | .error e => .object [("error",.text e)]
   | .ok result => .object [("ok",SFT.Biology.PriorMechanismFamily.resultValue result)]
  IO.println (SFT.Host.Canonical.render (.object [
   ("original",encode (SFT.Biology.PriorMechanismFamily.sourceDerivedTarget files)),
   ("post_guard",encode (SFT.Biology.PriorMechanismFamily.extractRequirements files)),
   ("registration",registration),("program",programDocument)]))
  return
 let raw ← IO.FS.readFile "work/biofamily2127_empirical_cases.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 let mut results : List CJ := []
 for row in cases.toList do
  let name ← IO.ofExcept (text row "name")
  let source ← IO.ofExcept (targetInput row)
  let derivation ← IO.ofExcept (text row "seal")
  let host ← IO.ofExcept (text row "host")
  let implementation ← IO.ofExcept (text row "implementation")
  let before ← IO.ofExcept (field row "before" >>= snapshotInput)
  let after ← IO.ofExcept (field row "after" >>= snapshotInput)
  let outcome := match validateResolved source derivation host implementation before after with
   | .error e => SFT.Host.Canonical.Value.text e
   | .ok result => result.value
  results := results++[.object [("name",.text name),("result",outcome)]]
 IO.println (SFT.Host.Canonical.render (.array results))
'''
(r/'BiofamilyValidationProgram2127.lean').write_text(s)
s=(w/'build_biofamily2127_native.py').read_text().replace('biofamily2127_entry_program','biofamily2127_validation_program').replace('PriorMechanismFamilyEntryEvidence','PriorMechanismFamilyValidation').replace('BiofamilyEntryProgram2127','BiofamilyValidationProgram2127')
s=s.replace('objects=[]',"for receipt_name in ['smithium2120_target_program_native_build.json','smithium2120_validation_program_native_build.json']:\n extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'\n for row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
(w/'build_biofamily2127_validation_native.py').write_text(s)
