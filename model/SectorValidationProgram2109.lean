import SFT.Host.Utf8Read
import SFT.Physics.NewSectorObservationValidation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Physics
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
open SFT.Physics.NewSectorObservationDirect
set_option maxRecDepth 100000
def readValue (path : String) : IO CJ := do
 let raw ← SFT.Host.Utf8Read.readFile ("work/pinned1312/"++path)
 IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= convert (raw.utf8ByteSize+1))
def snapshotInput (j : SFT.Host.EntryIO.Json) : Except String HostilePackage.Snapshot := do
 let root ← text j "root_identity"
 let digest ← text j "snapshot_hash"
 let rows ← items j "file_hashes"
 let hashes ← rows.mapM fun row=>do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 pure ⟨root,hashes,digest⟩
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/sector2109_analysis_io.json"
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let summary ← IO.ofExcept (text input "summary")
 let searches ← IO.ofExcept (text input "searches")
 let atlas ← IO.ofExcept (text input "atlas")
 let texts : SourceTexts := ⟨summary,searches,atlas⟩
 let mut files : List SFT.Materials.MaterialSource.Snapshot := []
 for path in sourcePath::preregistrationPath::(sourceFiles.map Prod.fst) do
  let bytes ← IO.FS.readBinFile ("work/pinned1312/"++path)
  files := files++[⟨path,bytes⟩]
 let record ← readValue sourcePath
 let force ← readValue "experiments/external_sources/physics/snapshots/pdg-force-sector-anchor-record.json"
 let dark ← readValue "experiments/external_sources/physics/snapshots/dark-smithion-lfv-postseal-source-record.json"
 let metaRaw ← SFT.Host.Utf8Read.readFile "work/sector2109_measurement_input.json"
 let metadata ← IO.ofExcept (SFT.Host.EntryIO.Json.parse metaRaw)
 let derivationSeal ← IO.ofExcept (text metadata "seal")
 let host ← IO.ofExcept (text metadata "host")
 let implementation ← IO.ofExcept (text metadata "implementation")
 let before ← IO.ofExcept (field metadata "before" >>= snapshotInput)
 let after ← IO.ofExcept (field metadata "after" >>= snapshotInput)
 let recordBytes ← IO.FS.readBinFile ("work/pinned1312/"++sourcePath)
 let base ← IO.ofExcept (NewSectorObservationBaseValidation.validate recordBytes derivationSeal host implementation before after)
 let full ← IO.ofExcept (NewSectorObservationValidation.validate files record force dark texts recordBytes derivationSeal host implementation before after)
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.object [("base",base.value),("full",full)]))
