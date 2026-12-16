import SFT.Host.Utf8Read
import SFT.Physics.TeslaFamilyObservationStreaming
import SFT.Physics.TeslaFamilyObservationDirect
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
open SFT.Physics.TeslaFamilyObservationDirect
set_option maxRecDepth 100000
def pageList (j : SFT.Host.EntryIO.Json) : Except String (List String) := do
 let rows ← items j "pages"
 rows.mapM SFT.Host.EntryIO.Json.getStr?
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/tesla2092_analysis_io.json"
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let sources ← IO.ofExcept (items input "sources")
 let q ← IO.ofExcept (pageList ((sources.drop 0).head!))
 let d ← IO.ofExcept (text ((sources.drop 1).head!) "text")
 let t ← IO.ofExcept (pageList ((sources.drop 2).head!))
 let e ← IO.ofExcept (pageList ((sources.drop 3).head!))
 let s ← IO.ofExcept (text ((sources.drop 4).head!) "text")
 let texts : SourceTexts := ⟨q,d,t,e,s⟩
 let mut files : List SFT.Materials.MaterialSource.Snapshot := []
 for path in sourcePath::preregistrationPath::(sourceFiles.map Prod.fst) do
  let bytes ← IO.FS.readBinFile ("work/pinned1312/"++path)
  files := files++[⟨path,bytes⟩]
 let recordRaw ← SFT.Host.Utf8Read.readFile ("work/pinned1312/"++sourcePath)
 let record ← IO.ofExcept (SFT.Host.EntryIO.Json.parse recordRaw >>= convert (recordRaw.utf8ByteSize+1))
 let result ← IO.ofExcept (TeslaFamilyObservationStreaming.directSourceCertificate files record texts)
 let missingText ← IO.ofExcept (certificate record {texts with quarterPages:=[]})
 let changed := files.map fun row=>if SFT.Host.Text.equal row.path sourcePath then {row with bytes:=ByteArray.empty} else row
 let changedResult := match TeslaFamilyObservationStreaming.directSourceCertificate changed record texts with
  | .error message=>SFT.Host.Canonical.Value.text message
  | .ok value=>value
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.object [("direct",result),
  ("normalized",.array ([pdfText q,htmlText d,pdfText t,pdfText e,htmlText s].map SFT.Host.Canonical.Value.text)),
  ("missing_quarter_text",missingText),("changed_record",changedResult)]))
