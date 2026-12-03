import SFT.Chemistry.NMRChemicalShiftAnalysis
import Lean
open SFT.Host SFT.Chemistry.NMRChemicalShiftAnalysis
partial def convert : Lean.Json → Except String Canonical.Value
 | .null => .ok .null
 | .bool b => .ok (.boolean b)
 | .str s => .ok (.text s)
 | .num n => do return .integer (← Lean.Json.getInt? (.num n))
 | .arr xs => do return .array (← xs.toList.mapM convert)
 | .obj o => do return .object (← o.toArray.toList.mapM fun (k,v)=>do return (k,← convert v))
open SFT.Chemistry.NMRSourceSurface
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/nmr2021_analysis_input.json"
 let row ← IO.ofExcept (Lean.Json.parse raw)
 let inventory ← IO.ofExcept (row.getObjVal? "inventory" >>= convert)
 let analysis ← IO.ofExcept (row.getObjVal? "analysis" >>= convert)
 let files ← authorities.mapM fun (path,_)=>do
  let bytes ← IO.FS.readBinFile (System.FilePath.mk ("work/pinned_nmr2019/"++path))
  pure (⟨path,bytes⟩ : SFT.Materials.MaterialSource.Snapshot)
 let jextracted ← IO.ofExcept (row.getObjVal? "extracted" >>= Lean.Json.getArr?)
 let extracted ← IO.ofExcept (jextracted.toList.mapM fun j=>do
  let path ← j.getObjValAs? String "path"
  let pages ← j.getObjVal? "pages" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM Lean.Json.getStr?
  let html ← j.getObjValAs? String "html"
  pure (⟨path,pages,html⟩ : Extracted))
 let (recorded,sources,pages,htmls,bytes) ← IO.ofExcept (sourcePrefix analysis inventory files extracted)
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis analysis recorded sources pages htmls bytes)
 let omission := match resolvedAnalysis analysis recorded sources pages htmls bytes true with
  | .ok _ => false
  | .error _ => true
 let result : Canonical.Value := .object [("summary",summary),("checks",.object (checks.map (fun (k,b)=>(k,.boolean b)))),("omission_rejected",.boolean omission)]
 IO.println (Canonical.render result)
