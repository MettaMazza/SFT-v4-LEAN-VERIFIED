import SFT.Chemistry.NMRSourceSurface
import Lean
open SFT.Host SFT.Chemistry.NMRSourceSurface
partial def convert : Lean.Json → Except String Canonical.Value
 | .null => .ok .null
 | .bool b => .ok (.boolean b)
 | .str s => .ok (.text s)
 | .num n => do return .integer (← Lean.Json.getInt? (.num n))
 | .arr xs => do return .array (← xs.toList.mapM convert)
 | .obj o => do return .object (← o.toArray.toList.mapM fun (k,v)=>do return (k,← convert v))
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/nmr2021_surface_inputs.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 for row in cases do
  let inventory ← IO.ofExcept (row.getObjVal? "inventory" >>= convert)
  let analysis ← IO.ofExcept (row.getObjVal? "analysis" >>= convert)
  let jsources ← IO.ofExcept (row.getObjVal? "inventory" >>= fun j=>j.getObjVal? "sources" >>= Lean.Json.getArr?)
  let mut files : List SFT.Materials.MaterialSource.Snapshot := []
  for source in jsources do
   let path ← IO.ofExcept (source.getObjValAs? String "path")
   let bytes ← IO.FS.readBinFile (System.FilePath.mk ("work/pinned_nmr2019/"++path))
   files := files ++ [⟨path,bytes⟩]
  let jextracted ← IO.ofExcept (row.getObjVal? "extracted" >>= Lean.Json.getArr?)
  let extracted ← IO.ofExcept (jextracted.toList.mapM fun j=>do
   let path ← j.getObjValAs? String "path"
   let pages ← j.getObjVal? "pages" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM Lean.Json.getStr?
   let html ← j.getObjValAs? String "html"
   pure (⟨path,pages,html⟩ : Extracted))
  let result : Canonical.Value := match sourceSurface inventory analysis files extracted with
   | .ok (a,b,c,d) => .object [("ok",.array ([a,b,c,d].map (fun n=>.integer (.ofNat n))))]
   | .error message => .object [("error",.text message)]
  IO.println (Canonical.render result)
