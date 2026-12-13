import SFT.Host.Utf8Read
import SFT.SocialCollectiveSystems.ExactSocialFamilyValidation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Physics
open SFT.SocialCollectiveSystems.ExactSocialFamilyValidation
abbrev CJ := SFT.Host.Canonical.Value
def convert : Nat → SFT.Host.EntryIO.Json → Except String CJ
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
  | .null => .ok .null
  | .bool b => .ok (.boolean b)
  | .num _ => do return .integer (← j.getInt?)
  | .str s => .ok (.text s)
  | .arr xs => do return .array (← xs.toList.mapM (convert n))
  | .obj fs => do return .object (← fs.toList.mapM fun (k,v) => do return (k,← convert n v))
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

namespace OpenAlexWords
def document := SFT.Host.EntryIO.Json.openAlex
end OpenAlexWords

def loadFiles (row : SFT.Host.EntryIO.Json) : IO (List SFT.Medicine.PlaceboFamilySource.Snapshot × List SFT.Medicine.PlaceboFamilySource.JsonDocument) := do
 let metadata ← IO.ofExcept (items row "files")
 let paths ← IO.ofExcept (items row "json_paths" >>= fun xs => xs.mapM SFT.Host.EntryIO.Json.getStr?)
 let files ← metadata.mapM fun item => do
  let path ← IO.ofExcept (text item "path")
  let file ← IO.ofExcept (text item "file")
  pure (⟨path,← IO.FS.readBinFile file⟩ : SFT.Medicine.PlaceboFamilySource.Snapshot)
 let json ← paths.mapM fun path => do
  let bytes ← IO.ofExcept (SFT.Medicine.PlaceboFamilySource.readSnapshot files path)
  let raw := SFT.Biology.LifeOrganizationSource.decodeReplace bytes
  let value ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= convert (bytes.size+1))
  pure (⟨path,value⟩ : SFT.Medicine.PlaceboFamilySource.JsonDocument)
 pure (files,json)
def loadWords (row : SFT.Host.EntryIO.Json) (files : List SFT.Medicine.PlaceboFamilySource.Snapshot) : IO (List SFT.SocialCollectiveSystems.ExactSocialFamilySource.WordDocument) := do
 let paths ← IO.ofExcept (items row "word_paths" >>= fun xs => xs.mapM SFT.Host.EntryIO.Json.getStr?)
 let mut result := []
 for path in paths do
  let bytes ← IO.ofExcept (SFT.Medicine.PlaceboFamilySource.readSnapshot files path)
  match OpenAlexWords.document (SFT.Biology.LifeOrganizationSource.decodeReplace bytes) with
  | .error _ => pure ()
  | .ok (title,keys) => result := result++[⟨path,title,keys⟩]
 return result
def targetInput (row : SFT.Host.EntryIO.Json) : Except String SFT.SocialCollectiveSystems.ExactSocialFamilySource.Result := do
 let a ← (← field row "resolved_target").getArr?
 let ids ← a[2]!.getArr?
 pure ⟨← a[0]!.getStr?,← a[1]!.getStr?,← ids.toList.mapM SFT.Host.EntryIO.Json.getStr?,← convert 10000 a[3]!⟩
def main (args : List String) : IO Unit := do
 let sourceMode := args.headD "" == "sources"
 let wordsMode := args.headD "" == "words"
 let raw ← SFT.Host.Utf8Read.readFile (if sourceMode || wordsMode then "work/socialfamily2141_source_cases.json" else "work/socialfamily2141_empirical_cases.json")
 let cases ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let mut results : List CJ := []
 for row in cases.toList do
  let name ← IO.ofExcept (text row "name")
  let (files,json) ← loadFiles row
  let wordDocuments ← loadWords row files
  if wordsMode then
   if name=="original" then
    for d in wordDocuments do
     results := results++[.object [("path",.text d.path),("expected",.text (SFT.SocialCollectiveSystems.ExactSocialFamilySource.words d.title d.abstractKeys))]]
  else if sourceMode then
   let outcome : CJ := match SFT.SocialCollectiveSystems.ExactSocialFamilySource.sourceTarget files json wordDocuments with
    | .error e => .object [("error",.text e)]
    | .ok target => .object [("ok",SFT.SocialCollectiveSystems.ExactSocialFamilySource.resultValue target)]
   results := results++[.object [("name",.text name),("result",outcome)]]
  else
   let derivation ← IO.ofExcept (text row "seal")
   let host ← IO.ofExcept (text row "host")
   let implementation ← IO.ofExcept (text row "implementation")
   let before ← IO.ofExcept (field row "before" >>= snapshotInput)
   let after ← IO.ofExcept (field row "after" >>= snapshotInput)
   let outcome : Except String Validation := if name=="original" then
    validate files json wordDocuments derivation host implementation before after
    else do
     let target ← targetInput row
     validateResolved target derivation host implementation before after
   let value : CJ := match outcome with
    | .error e => .text e
    | .ok result => result.value
   results := results++[.object [("name",.text name),("result",value)]]
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.array results))
