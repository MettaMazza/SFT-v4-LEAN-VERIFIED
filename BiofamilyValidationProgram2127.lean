import SFT.Biology.PriorMechanismFamilyValidation
import Lean
open SFT.Physics
open SFT.Biology.PriorMechanismFamilyValidation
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

def targetInput (row : Lean.Json) : Except String SFT.Biology.PriorMechanismFamily.Result := do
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
