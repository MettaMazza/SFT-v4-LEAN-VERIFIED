import SFT.Host.Utf8Read
import SFT.Physics.VacuumFamilyObservationStreaming
import SFT.Physics.VacuumFamilyObservationValidation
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
open SFT.Physics.VacuumFamilyObservationDirect
set_option maxRecDepth 100000
def pageList (j : SFT.Host.EntryIO.Json) : Except String (List String) := do
 let rows ← items j "pages"
 rows.mapM SFT.Host.EntryIO.Json.getStr?
def snapshotInput (j : SFT.Host.EntryIO.Json) : Except String HostilePackage.Snapshot := do
 let root ← text j "root_identity"
 let digest ← text j "snapshot_hash"
 let rows ← items j "file_hashes"
 let hashes ← rows.mapM fun row=>do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 pure ⟨root,hashes,digest⟩
def ocrInput (j : SFT.Host.EntryIO.Json) : Except String CJ := do
 let pages ← items j "pages"
 let projected ← pages.mapM fun page=>do
  let lines ← items page "lines"
  let projectedLines ← lines.mapM fun line=>do
   let value ← text line "text"
   pure (SFT.Host.Canonical.Value.object [("text",.text value)])
  pure (SFT.Host.Canonical.Value.object [("lines",.array projectedLines)])
 pure (SFT.Host.Canonical.Value.object [("pages",.array projected)])
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/vacuum2100_analysis_io.json"
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let q ← IO.ofExcept (items input "pax_pages" >>= fun xs=>xs.mapM SFT.Host.EntryIO.Json.getStr?)
 let d ← IO.ofExcept (field input "prosecution" >>= ocrInput)
 let t ← IO.ofExcept (text input "zero_point")
 let e ← IO.ofExcept (text input "casimir")
 let s ← IO.ofExcept (text input "microscope")
 let texts : SourceTexts := ⟨q,d,t,e,s⟩
 let mut files : List SFT.Materials.MaterialSource.Snapshot := []
 for path in sourcePath::preregistrationPath::(sourceFiles.map Prod.fst) do
  let bytes ← IO.FS.readBinFile ("work/pinned1312/"++path)
  files := files++[⟨path,bytes⟩]
 let recordRaw ← SFT.Host.Utf8Read.readFile ("work/pinned1312/"++sourcePath)
 let record ← IO.ofExcept (SFT.Host.EntryIO.Json.parse recordRaw >>= convert (recordRaw.utf8ByteSize+1))
 let metaRaw ← SFT.Host.Utf8Read.readFile "work/vacuum2100_measurement_input.json"
 let metadata ← IO.ofExcept (SFT.Host.EntryIO.Json.parse metaRaw)
 let derivationSeal ← IO.ofExcept (text metadata "seal")
 let host ← IO.ofExcept (text metadata "host")
 let implementation ← IO.ofExcept (text metadata "implementation")
 let before ← IO.ofExcept (field metadata "before" >>= snapshotInput)
 let after ← IO.ofExcept (field metadata "after" >>= snapshotInput)
 let recordBytes ← IO.FS.readBinFile ("work/pinned1312/"++sourcePath)
 let base ← IO.ofExcept (VacuumFamilyObservationBaseValidation.validate recordBytes derivationSeal host implementation before after)
 let full ← IO.ofExcept (VacuumFamilyObservationStreaming.validate files record texts recordBytes derivationSeal host implementation before after)
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.object [("base",base.value),("full",full)]))
