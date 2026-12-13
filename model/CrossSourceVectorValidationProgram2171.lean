import SFT.Host.Utf8Read
import SFT.Chemistry.ValidationVectorV2Experiment
import SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryEvidence
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry SFT.Physics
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
def vectorSpec : ValidationVectorV2Experiment.Spec := ⟨"SFT-CHEM-VALIDATION-CROSS-SOURCE-REPRODUCIBILITY-VECTOR-010","010",
 CrossSourceReproducibilityValidationVector.members,(CrossSourceReproducibilityValidationVectorEntryEvidence.registrationData "").dependencies,
 [("authority",[false,true]),("relation",[false,true]),("custody",[false,true]),("results",[false,true]),("closure",[false,true]),("formal",[false,true]),("controls",[false,true]),("extension",[false,true])],CrossSourceReproducibilityValidationVectorEntryWitnesses.witnesses.map CrossSourceReproducibilityValidationVectorEntryWitnesses.Witness.passed⟩
def readDocument (path : String) : IO CJ := do
 let raw ← SFT.Host.Utf8Read.readFile path
 IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= convert (raw.utf8ByteSize+1))
def main (args : List String) : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile (args.headD "work/crosssourcevector2171_empirical_input.json")
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let before ← IO.ofExcept (field input "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field input "after" >>= protectedSnapshot)
 let derivationSeal ← IO.ofExcept (text input "derivation_seal")
 let host ← IO.ofExcept (text input "host")
 let implementation ← IO.ofExcept (text input "implementation")
 let rp ← IO.ofExcept (text input "registry_path")
 let vp ← IO.ofExcept (text input "vector_path")
 let registry ← readDocument rp
 let vector ← readDocument vp
 let vectorBytes ← IO.FS.readBinFile vp
 let fileRows ← IO.ofExcept (items input "files")
 let files ← fileRows.mapM fun row => do
  let path ← IO.ofExcept (text row "relative_path")
  let actual ← IO.ofExcept (text row "path")
  return (⟨path,← IO.FS.readBinFile actual⟩ : ValidationVectorV2Source.File)
 let mode := (text input "mode").toOption.getD "validate"
 let result := if mode == "check" then
   (ValidationVectorV2Source.check vectorSpec.number vectorSpec.members registry vector vectorBytes files).map ValidationVectorV2Source.checkedValue
  else ValidationVectorV2Experiment.validate vectorSpec registry vector vectorBytes files derivationSeal host implementation before after
 match result with
 | .ok value => SFT.Host.EntryIO.println (SFT.Host.Canonical.render value)
 | .error error => SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.object [("error",.text error)]))
