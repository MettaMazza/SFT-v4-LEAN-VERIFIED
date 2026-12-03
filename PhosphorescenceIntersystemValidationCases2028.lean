import SFT.Chemistry.PhosphorescenceIntersystemValidation
import Lean
open SFT.Host SFT.Chemistry.PhosphorescenceIntersystemAnalysis
partial def convert : Lean.Json → Except String Canonical.Value
 | .null => .ok .null
 | .bool b => .ok (.boolean b)
 | .str s => .ok (.text s)
 | .num n => do return .integer (← Lean.Json.getInt? (.num n))
 | .arr xs => do return .array (← xs.toList.mapM convert)
 | .obj o => do return .object (← o.toArray.toList.mapM fun (k,v)=>do return (k,← convert v))
open SFT.Chemistry.PhotoluminescenceSource
def protectedSnapshot (j : Lean.Json) : Except String SFT.Physics.HostilePackage.Snapshot := do
 let pairs ← (← (← j.getObjVal? "file_hashes").getArr?).toList.mapM fun row => do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 return ⟨← j.getObjValAs? String "root_identity",pairs,← j.getObjValAs? String "snapshot_hash"⟩

def main : IO Unit := do
 let raw ← IO.FS.readFile "work/phosphorescence2028_source_views.json"
 let row ← IO.ofExcept (Lean.Json.parse raw)
 let inventoryRaw ← IO.FS.readFile "work/pinned_raman2025/experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/source-inventory-v1.json"
 let inventory ← IO.ofExcept (Lean.Json.parse inventoryRaw >>= convert)
 let analysisRaw ← IO.FS.readFile "work/pinned_raman2025/experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/complete-postseal-analysis-v1.json"
 let analysis ← IO.ofExcept (Lean.Json.parse analysisRaw >>= convert)
 let files ← authorities.mapM fun (path,_)=>do
  let bytes ← IO.FS.readBinFile (System.FilePath.mk ("work/pinned_raman2025/"++path))
  pure (⟨path,bytes⟩ : SFT.Materials.MaterialSource.Snapshot)
 let jextracted ← IO.ofExcept (row.getObjVal? "source_views" >>= Lean.Json.getArr?)
 let extracted ← IO.ofExcept (jextracted.toList.mapM fun j=>do
  let path ← j.getObjValAs? String "path"
  let pages := (j.getObjValAs? Nat "pdf_pages").toOption.getD 0
  let xml := (j.getObjValAs? Bool "xml_parsed").toOption.getD false
  let workbook := (j.getObjValAs? Bool "workbook_opened").toOption.getD false
  pure (⟨path,pages,xml,workbook⟩ : Extracted))
 let inputs ← IO.ofExcept (row.getObjVal? "xml_passage_texts" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM Lean.Json.getStr?)
 let (recorded,extent) ← IO.ofExcept (sourcePrefix analysis inventory files extracted)
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis analysis inputs recorded extent)
 let omission := match resolvedAnalysis analysis inputs recorded extent true with
  | .ok _=>false
  | .error _=>true
 let result : Canonical.Value := .object [("summary",summary),("checks",.object (checks.map (fun (k,b)=>(k,.boolean b)))),("omission_rejected",.boolean omission)]
 let custodyRaw ← IO.FS.readFile "work/phosphorescence2028_custody_input.json"
 let custody ← IO.ofExcept (Lean.Json.parse custodyRaw)
 let before ← IO.ofExcept (custody.getObjVal? "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (custody.getObjVal? "after" >>= protectedSnapshot)
 let derivationSeal ← IO.ofExcept (custody.getObjValAs? String "derivation_seal")
 let host ← IO.ofExcept (custody.getObjValAs? String "host")
 let implementation ← IO.ofExcept (custody.getObjValAs? String "implementation")
 let empirical ← IO.ofExcept (SFT.Chemistry.PhosphorescenceIntersystemValidation.validateResolved summary checks omission derivationSeal host implementation before after)
 IO.ofExcept SFT.Chemistry.PhosphorescenceIntersystemExperiment.validateSpec
 let experiment : Canonical.Value := .object [("program",SFT.Chemistry.PhosphorescenceIntersystemExperiment.predictionDocument),("registration",SFT.Chemistry.PhosphorescenceIntersystemExperiment.registration)]
 IO.println (Canonical.render (.object [("analysis",result),("empirical",empirical),("experiment",experiment)]))
