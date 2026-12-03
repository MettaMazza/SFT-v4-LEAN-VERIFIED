import SFT.Chemistry.OverpotentialPolarizationValidation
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
def protectedSnapshot (j : Lean.Json) : Except String HostilePackage.Snapshot := do
 let pairs ← (← items j "file_hashes").mapM fun row => do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 return ⟨← text j "root_identity",pairs,← text j "snapshot_hash"⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
open SFT.Chemistry.NuclideCarrierAnalysis
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/polarization1370_analysis_input.json"
 let input ← IO.ofExcept (Lean.Json.parse raw)
 let analysis ← IO.ofExcept (field input "analysis" >>= convert (raw.utf8ByteSize+1))
 let pages ← IO.ofExcept (items input "documents" >>= fun ds=>ds.mapM fun d=>do
  let path ← text d "path"
  let pages ← items d "pages" >>= fun xs=>xs.mapM Lean.Json.getStr?
  pure (path,pages))
 let files ← ElectrodeReactionRateAnalysis.authorities.mapM fun (path,_) => do
  let bytes ← IO.FS.readBinFile ("work/pinned1369/" ++ path)
  return SFT.Materials.MaterialSource.Snapshot.mk path bytes
 let custodyRaw ← IO.FS.readFile "work/polarization1370_custody_input.json"
 let custody ← IO.ofExcept (Lean.Json.parse custodyRaw)
 let before ← IO.ofExcept (field custody "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field custody "after" >>= protectedSnapshot)
 let derivationSeal ← IO.ofExcept (text custody "derivation_seal")
 let host ← IO.ofExcept (text custody "host")
 let implementation ← IO.ofExcept (text custody "implementation")
 let result ← IO.ofExcept (SFT.Chemistry.OverpotentialPolarizationValidation.validate analysis files pages derivationSeal host implementation before after)
 IO.println (SFT.Host.Canonical.render result)
