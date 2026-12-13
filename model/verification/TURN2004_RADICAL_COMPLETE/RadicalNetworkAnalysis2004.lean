import SFT.Chemistry.RadicalNetworkAnalysis
import Lean
open SFT.Chemistry RadicalNetworkAnalysis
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
def strings (j : Lean.Json) : Except String (List String) := do (← j.getArr?).toList.mapM Lean.Json.getStr?
def table (j : Lean.Json) : Except String Table := do
 return ⟨← text j "caption",← field j "headers" >>= strings,← (← items j "rows").mapM strings⟩
def resultValue (result : Except String (CJ × List (String × Bool))) : CJ := match result with
 | .error e => .object [("error",.text e)]
 | .ok result => .object [("summary",result.1),("checks",.array (result.2.map fun p => .array [.text p.1,.boolean p.2]))]
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/radical2004_analysis_input.json"
 let j ← IO.ofExcept (Lean.Json.parse raw)
 let cv (key : String) := IO.ofExcept (field j key >>= convert (raw.utf8ByteSize+1))
 let files ← (← IO.ofExcept (items j "files")).mapM fun row => do
  let path ← IO.ofExcept (text row "path")
  let bytes ← IO.FS.readBinFile (System.FilePath.mk "work/pinned_radical2004" / path)
  return ({ path := path, present := true, bytes := bytes.size, hash := SFT.Host.Text.append "sha256:" (SFT.Host.SHA256Streaming.digest bytes) } : AdditionAnalysis.FileReceipt)
 let input : Input := {
  source := ⟨files,← cv "preseal",← cv "analysis"⟩
  inventory := ← cv "inventory"
  tables := ← IO.ofExcept ((← IO.ofExcept (items j "tables")).mapM table)
  articlePages := ← IO.ofExcept (field j "article_pages" >>= strings)
  supplementPages := ← IO.ofExcept (field j "supplement_pages" >>= strings)
  supplementMembers := ← IO.ofExcept (field j "supplement_members" >>= strings)
  supplementPayloadHash := ← IO.ofExcept (text j "supplement_payload_hash")
  chainDefinition := ← cv "chain_definition"
  initiationDefinition := ← cv "initiation_definition"
  terminationDefinition := ← cv "termination_definition"
  analysisHash := ← IO.ofExcept (text j "analysis_hash")
  inventoryHash := ← IO.ofExcept (text j "inventory_hash") }
 IO.ofExcept (RadicalNetworkSource.authority input.source)
 let rows ← IO.ofExcept (JointCorrelationTargets.field input.source.analysisDocument "tables_in_source_order" >>= ConformerAnalysis.array)
 IO.println (SFT.Host.Canonical.render (.object [
  ("original",resultValue (exactAnalysis input)),
  ("omitted_table",resultValue (exactAnalysis input (some (rows.take (rows.length-1)))))]))
