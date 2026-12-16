import SFT.Host.Utf8Read
import SFT.Chemistry.MolecularGraphAnalysis
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry SFT.Physics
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
def decodeDocument : Nat → SFT.Host.EntryIO.Json → Except String XrayDiffractionJSON.Document
 | 0,_ => .error "document nesting exceeds input byte count"
 | n+1,j => do
  let a ← j.getArr?
  let tag ← a[0]!.getStr?
  if tag=="null" then return .scalar .null
  else if tag=="text" then return .scalar (.text (← a[1]!.getStr?))
  else if tag=="integer" then return .scalar (.integer (← a[1]!.getInt?))
  else if tag=="boolean" then return .scalar (.boolean (← a[1]!.getBool?))
  else if tag=="decimal" then return .decimal (← a[1]!.getStr?)
  else if tag=="array" then
   let xs ← a[1]!.getArr?
   return .array (← xs.toList.mapM (decodeDocument n))
  else if tag=="object" then
   let fs ← a[1]!.getArr?
   return .object (← fs.toList.mapM fun field => do
    let pair ← field.getArr?
    return (← pair[0]!.getStr?,← decodeDocument n pair[1]!))
  else throw "unknown external document node"

set_option maxRecDepth 100000
open SFT.Chemistry.MolecularGraphAnalysis
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/graph2052_analysis_input.json"
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let document ← IO.ofExcept (field input "analysis_document" >>= decodeDocument (raw.utf8ByteSize+1))
 let files ← (authorities ++ artifacts).mapM fun (path,_)=>do
  let bytes ← IO.FS.readBinFile (if (path.toUTF8.data.toList.headD 0).toNat == 47 then path else "work/pinned1312/" ++ path)
  pure (⟨path,bytes⟩ : SFT.Materials.MaterialSource.Snapshot)
 let result ← IO.ofExcept (sourcePrefix document files)
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.object [("count",.integer result.count),("bytes",.integer result.bytes),("vector_hash",.text result.vectorHash)]))
