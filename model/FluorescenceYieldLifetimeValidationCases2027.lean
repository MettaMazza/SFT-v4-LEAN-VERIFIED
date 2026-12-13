import SFT.Host.Utf8Read
import SFT.Chemistry.FluorescenceYieldLifetimeValidation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host SFT.Chemistry.FluorescenceYieldLifetimeAnalysis
partial def convert : SFT.Host.EntryIO.Json → Except String Canonical.Value
 | .null => .ok .null
 | .bool b => .ok (.boolean b)
 | .str s => .ok (.text s)
 | .num n => do return .integer (← SFT.Host.EntryIO.Json.getInt? (.num n))
 | .arr xs => do return .array (← xs.toList.mapM convert)
 | .obj o => do return .object (← o.toArray.toList.mapM fun (k,v)=>do return (k,← convert v))
open SFT.Chemistry.PhotoluminescenceSource
def protectedSnapshot (j : SFT.Host.EntryIO.Json) : Except String SFT.Physics.HostilePackage.Snapshot := do
 let pairs ← (← (← j.getObjVal? "file_hashes").getArr?).toList.mapM fun row => do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 return ⟨← j.getObjValAs? String "root_identity",pairs,← j.getObjValAs? String "snapshot_hash"⟩

def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/fluorescence2027_source_views.json"
 let row ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let inventoryRaw ← SFT.Host.Utf8Read.readFile "work/pinned_raman2025/experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/source-inventory-v1.json"
 let inventory ← IO.ofExcept (SFT.Host.EntryIO.Json.parse inventoryRaw >>= convert)
 let analysisRaw ← SFT.Host.Utf8Read.readFile "work/pinned_raman2025/experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/complete-postseal-analysis-v1.json"
 let analysis ← IO.ofExcept (SFT.Host.EntryIO.Json.parse analysisRaw >>= convert)
 let files ← authorities.mapM fun (path,_)=>do
  let bytes ← IO.FS.readBinFile (System.FilePath.mk ("work/pinned_raman2025/"++path))
  pure (⟨path,bytes⟩ : SFT.Materials.MaterialSource.Snapshot)
 let jextracted ← IO.ofExcept (row.getObjVal? "source_views" >>= SFT.Host.EntryIO.Json.getArr?)
 let extracted ← IO.ofExcept (jextracted.toList.mapM fun j=>do
  let path ← j.getObjValAs? String "path"
  let pages := (j.getObjValAs? Nat "pdf_pages").toOption.getD 0
  let xml := (j.getObjValAs? Bool "xml_parsed").toOption.getD false
  let workbook := (j.getObjValAs? Bool "workbook_opened").toOption.getD false
  pure (⟨path,pages,xml,workbook⟩ : Extracted))
 let spectrum ← IO.ofExcept (row.getObjVal? "spectrum" >>= SFT.Host.EntryIO.Json.getArr? >>= fun xs=>xs.toList.mapM fun x=>x.getArr? >>= fun cells=>cells.toList.mapM SFT.Host.EntryIO.Json.getStr?)
 let tables ← IO.ofExcept (row.getObjVal? "quantum_yield_tables" >>= convert)
 let lifetimeText ← IO.ofExcept (row.getObjValAs? String "lifetime_text")
 let inputs : ExtractedValues := ⟨spectrum,tables,lifetimeText⟩
 let (recorded,extent) ← IO.ofExcept (sourcePrefix analysis inventory files extracted)
 let (summary,checks) ← IO.ofExcept (resolvedAnalysis analysis inputs recorded extent)
 let omission := match resolvedAnalysis analysis inputs recorded extent true with
  | .ok _=>false
  | .error _=>true
 let result : Canonical.Value := .object [("summary",summary),("checks",.object (checks.map (fun (k,b)=>(k,.boolean b)))),("omission_rejected",.boolean omission)]
 let custodyRaw ← SFT.Host.Utf8Read.readFile "work/fluorescence2027_custody_input.json"
 let custody ← IO.ofExcept (SFT.Host.EntryIO.Json.parse custodyRaw)
 let before ← IO.ofExcept (custody.getObjVal? "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (custody.getObjVal? "after" >>= protectedSnapshot)
 let derivationSeal ← IO.ofExcept (custody.getObjValAs? String "derivation_seal")
 let host ← IO.ofExcept (custody.getObjValAs? String "host")
 let implementation ← IO.ofExcept (custody.getObjValAs? String "implementation")
 let empirical ← IO.ofExcept (SFT.Chemistry.FluorescenceYieldLifetimeValidation.validateResolved summary checks omission derivationSeal host implementation before after)
 IO.ofExcept SFT.Chemistry.FluorescenceYieldLifetimeExperiment.validateSpec
 let experiment : Canonical.Value := .object [("program",SFT.Chemistry.FluorescenceYieldLifetimeExperiment.predictionDocument),("registration",SFT.Chemistry.FluorescenceYieldLifetimeExperiment.registration)]
 SFT.Host.EntryIO.println (Canonical.render (.object [("analysis",result),("empirical",empirical),("experiment",experiment)]))
