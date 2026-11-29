import SFT.Chemistry.PericyclicSource
import Lean
open SFT.Chemistry PericyclicSource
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
def replace (v : CJ) (key : String) (value : CJ) : CJ := match v with
 | .object fs => .object (fs.map fun p => if SFT.Host.Text.equal p.1 key then (key,value) else p)
 | other => other
def outcome (x : Except String Unit) : CJ := match x with
 | .ok _ => .text "PASS"
 | .error e => .text e
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/pericyclic1941_source_input.json"
 let j ← IO.ofExcept (Lean.Json.parse raw)
 let preseal ← IO.ofExcept (field j "preseal" >>= convert (raw.utf8ByteSize+1))
 let analysis ← IO.ofExcept (field j "analysis" >>= convert (raw.utf8ByteSize+1))
 let files ← IO.ofExcept ((← IO.ofExcept (items j "files")).mapM fun row => do
  return ({ path := ← text row "path", present := true, bytes := ← row.getObjValAs? Nat "bytes", hash := ← text row "hash" } : AdditionAnalysis.FileReceipt))
 let input : Input := ⟨files,preseal,analysis⟩
 let rows ← IO.ofExcept (JointCorrelationTargets.field analysis "primary_table_rows_in_source_order" >>= ConformerAnalysis.array)
 let badOrder := rows.reverse
 let results : CJ := .object [
  ("original",outcome (authority input)),
  ("changed_authority",outcome (authority {input with files := files.map fun f => {f with hash := "changed"}})),
  ("changed_seal",outcome (authority {input with preseal := replace preseal "sealed_payload_hash" (.text "changed")})),
  ("row_omission",outcome (authority {input with analysisDocument := replace analysis "primary_table_rows_in_source_order" (.array (rows.drop 1))})),
  ("row_order",outcome (authority {input with analysisDocument := replace analysis "primary_table_rows_in_source_order" (.array badOrder)}))]
 IO.println (SFT.Host.Canonical.render results)
