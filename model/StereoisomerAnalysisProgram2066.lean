import SFT.Host.Utf8Read
import SFT.Chemistry.StereoisomerEnumerationAnalysis
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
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
open SFT.Chemistry.StereoisomerEnumerationAnalysis
 def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/stereoisomer2066_analysis_input.json"
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let document ← IO.ofExcept (field input "analysis_document" >>= decodeDocument (raw.utf8ByteSize+1))
 let records ← IO.ofExcept ((items input "records") >>= fun rows=>rows.mapM fun row=>do
  return (⟨← text row "path",← field row "document" >>= decodeDocument (raw.utf8ByteSize+1)⟩ : RecordInput))
 let texts ← IO.ofExcept ((items input "texts") >>= fun rows=>rows.mapM fun row=>do
  return (⟨← text row "path",← text row "contents"⟩ : TextInput))
 let source : MolecularGraphAnalysis.Prefix := ⟨59,444644830,"sha256:00095d2d78b8d7a60eb12f1bcce710bec6522373a02d573506a841a59cf313c0"⟩
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis source (XrayDiffractionJSON.view document) records texts)
 let rejected (result : Except String (CJ × List (String × Bool))) := match result with | .error _=>true | .ok _=>false
 let omitted := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) records texts true)
 let fewer := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) (records.drop 1) texts)
 let descriptorRecord (absolute connectivity : String) : XrayDiffractionJSON.Document := .object [("PC_Compounds",.array [.object [("props",.array [
  .object [("urn",.object [("label",.scalar (.text "SMILES")),("name",.scalar (.text "Absolute"))]),("value",.object [("sval",.scalar (.text absolute))])],
  .object [("urn",.object [("label",.scalar (.text "SMILES")),("name",.scalar (.text "Connectivity"))]),("value",.object [("sval",.scalar (.text connectivity))])]])]])]
 let altered := records.map fun row=>{row with document := descriptorRecord "C@CCC" "CCCC"}
 let tampered := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) altered texts)
 let equalReadings := records.map fun row=>{row with document := descriptorRecord "C@@@@@C" "C@@@@@C"}
 let equalRejected := rejected (resolvedAnalysis source (XrayDiffractionJSON.view document) equalReadings texts)
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.object [("surface",summary),("checks",.object (checks.map fun (k,v)=>(k,.boolean v))),("omission_rejected",.boolean omitted),("missing_record_rejected",.boolean fewer),("changed_counts_rejected",.boolean tampered),("equal_readings_rejected",.boolean equalRejected)]))
