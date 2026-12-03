import SFT.Chemistry.OverpotentialPolarizationAnalysis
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
open SFT.Host SFT.Host.Canonical SFT.Chemistry.OverpotentialPolarizationAnalysis
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polarization1370_analysis_input.json"
 let input ← IO.ofExcept (Lean.Json.parse raw)
 let analysis ← IO.ofExcept (field input "analysis" >>= convert (raw.utf8ByteSize+1))
 let documents ← IO.ofExcept (items input "documents" >>= fun ds=>ds.mapM fun d=>do
  let path ← text d "path"
  let pages ← items d "pages" >>= fun xs=>xs.mapM Lean.Json.getStr?
  pure (path,pages))
 let files ← ElectrodeReactionRateAnalysis.authorities.mapM fun (path,_)=>do
  let bytes ← IO.FS.readBinFile ("work/pinned1369/"++path)
  pure (SFT.Materials.MaterialSource.Snapshot.mk path bytes)
 let recorded ← IO.ofExcept (sourcePrefix analysis files documents)
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis recorded analysis)
 let omission := match resolvedAnalysis recorded analysis true with | .error _=>true | .ok _=>false
 let pages := documents.map fun (path,ps)=>Value.object [("path",.text path),("pages",.array (ps.zipIdx.map fun (p,i)=>pageRecord (i+1) p))]
 IO.println (render (.object [("documents",.array pages),("summary",summary),
  ("checks",.object (checks.map fun (k,v)=>(k,.boolean v))),("omission_rejected",.boolean omission)]))
