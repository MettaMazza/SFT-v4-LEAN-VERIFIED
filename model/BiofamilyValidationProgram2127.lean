import SFT.Host.Utf8Read
import SFT.Biology.PriorMechanismFamilyValidation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Physics
open SFT.Biology.PriorMechanismFamilyValidation
abbrev CJ := SFT.Host.Canonical.Value
def convert : Nat → SFT.Host.EntryIO.Json → Except String CJ
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
  | .null => .ok .null
  | .bool b => .ok (.boolean b)
  | .num _ => do return .integer (← j.getInt?)
  | .str s => .ok (.text s)
  | .arr xs => do return .array (← xs.mapM (convert n))
  | .obj fs => do return .object (← fs.mapM fun (k,v) => do return (k,← convert n v))
def field (j : SFT.Host.EntryIO.Json) (name : String) := j.getObjVal? name
def text (j : SFT.Host.EntryIO.Json) (name : String) := j.getObjValAs? String name
def items (j : SFT.Host.EntryIO.Json) (name : String) : Except String (List SFT.Host.EntryIO.Json) := do
 return (← (← field j name).getArr?).toList
def snapshotInput (j : SFT.Host.EntryIO.Json) : Except String HostilePackage.Snapshot := do
 let root ← text j "root_identity"
 let digest ← text j "snapshot_hash"
 let rows ← items j "file_hashes"
 let hashes ← rows.mapM fun row=>do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 pure ⟨root,hashes,digest⟩

def targetInput (row : SFT.Host.EntryIO.Json) : Except String SFT.Biology.PriorMechanismFamily.Result := do
 let a ← (← field row "target").getArr?
 let ids ← a[2]!.getArr?
 pure ⟨← a[0]!.getStr?,← a[1]!.getStr?,← ids.toList.mapM SFT.Host.EntryIO.Json.getStr?⟩
def main (args : List String) : IO Unit := do
 if args.headD "" == "sources" then
  let raw ← SFT.Host.Utf8Read.readFile "work/biofamily2127_source_files.json"
  let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
  let files ← rows.toList.mapM fun row => do
   let path ← IO.ofExcept (text row "path")
   let file ← IO.ofExcept (text row "file")
   pure (⟨path,← IO.FS.readBinFile file⟩ : SFT.Biology.PriorMechanismFamily.Snapshot)
  let encode (x : Except String SFT.Biology.PriorMechanismFamily.Result) : CJ := match x with
   | .error e => .object [("error",.text e)]
   | .ok result => .object [("ok",SFT.Biology.PriorMechanismFamily.resultValue result)]
  SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.object [
   ("original",encode (SFT.Biology.PriorMechanismFamily.sourceDerivedTarget files)),
   ("post_guard",encode (SFT.Biology.PriorMechanismFamily.extractRequirements files)),
   ("registration",registration),("program",programDocument)]))
  return
 let raw ← SFT.Host.Utf8Read.readFile "work/biofamily2127_empirical_cases.json"
 let cases ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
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
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.array results))
