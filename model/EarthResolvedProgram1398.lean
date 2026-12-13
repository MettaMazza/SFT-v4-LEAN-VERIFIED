import SFT.Host.Utf8Read
import SFT.EarthEnvironment.EarthSystemValidation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.EarthEnvironment SFT.Physics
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
def protectedSnapshot (j : SFT.Host.EntryIO.Json) : Except String HostilePackage.Snapshot := do
 let pairs ← (← items j "file_hashes").mapM fun row => do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 return ⟨← text j "root_identity",pairs,← text j "snapshot_hash"⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/earth_resolved1398_input.json"
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let get (key : String) := IO.ofExcept (field input key >>= convert (raw.utf8ByteSize+1))
 let row ← get "row"
 let audit ← get "audit"
 let registration ← get "registration"
 let extraction ← IO.ofExcept (text input "extraction")
 let derivation ← IO.ofExcept (text input "derivation")
 let host ← IO.ofExcept (text input "host")
 let implementation ← IO.ofExcept (text input "implementation")
 let before ← IO.ofExcept (field input "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field input "after" >>= protectedSnapshot)
 let program ← IO.ofExcept (SFT.Physics.CapabilityDocuments.loadProgramFields EarthSystemExperiment.programFields)
 let inputs ← IO.ofExcept (EarthSystemValidation.inputValues derivation)
 let observed := SFT.Materials.MaterialSource.string (SFT.Materials.MaterialSource.field row "observed_label")
 let result ← IO.ofExcept (EarthSystemValidation.validateResolved (SFT.Host.Canonical.identity registration) program inputs row audit observed extraction derivation host implementation before after)
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render result)
