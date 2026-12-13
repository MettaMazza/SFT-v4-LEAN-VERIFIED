import SFT.Chemistry.ElectrochemicalStorageHandoffAnalysis
import Lean
open SFT.Chemistry SFT.Physics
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
open SFT.Host SFT.Host.Canonical SFT.Chemistry.ElectrochemicalStorageHandoffAnalysis
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/storage1373_analysis_input.json"
 let input ← IO.ofExcept (Lean.Json.parse raw)
 let analysis ← IO.ofExcept (field input "analysis" >>= convert (raw.utf8ByteSize+1))
 let files ← authorities.mapM fun (path,_)=>do
  let bytes ← IO.FS.readBinFile ("work/pinned1373/"++path)
  pure (SFT.Materials.MaterialSource.Snapshot.mk path bytes)
 let recorded ← IO.ofExcept (sourcePrefix analysis files)
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis recorded analysis)
 let omission := match resolvedAnalysis recorded analysis true with | .error _=>true | .ok _=>false
 IO.println (render (.object [("summary",summary),("checks",.object (checks.map fun (k,v)=>(k,.boolean v))),("omission_rejected",.boolean omission)]))
