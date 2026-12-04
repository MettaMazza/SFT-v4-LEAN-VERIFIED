import SFT.Medicine.PlaceboFamilyValidation
import Lean
open SFT.Physics
open SFT.Medicine.PlaceboFamilyValidation
abbrev CJ := SFT.Host.Canonical.Value
def convert : Nat → Lean.Json → Except String CJ
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
  | .null => .ok .null
  | .bool b => .ok (.boolean b)
  | .num _ => do return .integer (← j.getInt?)
  | .str s => .ok (.text s)
  | .arr xs => do return .array (← xs.toList.mapM (convert n))
  | .obj fs => do return .object (← fs.toList.mapM fun (k,v) => do return (k,← convert n v))
def field (j : Lean.Json) (name : String) := j.getObjVal? name
def text (j : Lean.Json) (name : String) := j.getObjValAs? String name
def items (j : Lean.Json) (name : String) : Except String (List Lean.Json) := do
 return (← (← field j name).getArr?).toList
def snapshotInput (j : Lean.Json) : Except String HostilePackage.Snapshot := do
 let root ← text j "root_identity"
 let digest ← text j "snapshot_hash"
 let rows ← items j "file_hashes"
 let hashes ← rows.mapM fun row=>do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 pure ⟨root,hashes,digest⟩

def loadFiles (row : Lean.Json) : IO (List SFT.Medicine.PlaceboFamilySource.Snapshot × List SFT.Medicine.PlaceboFamilySource.JsonDocument) := do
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
