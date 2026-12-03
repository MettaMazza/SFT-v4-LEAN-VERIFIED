import SFT.Physics.TeslaFamilyObservationStreaming
import SFT.Physics.TeslaFamilyObservationDirect
import Lean
open SFT.Physics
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
open SFT.Physics.TeslaFamilyObservationDirect
set_option maxRecDepth 100000
def pageList (j : Lean.Json) : Except String (List String) := do
 let rows ← items j "pages"
 rows.mapM Lean.Json.getStr?
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/tesla2092_analysis_io.json"
 let input ← IO.ofExcept (Lean.Json.parse raw)
 let sources ← IO.ofExcept (items input "sources")
 let q ← IO.ofExcept (pageList (sources[0]!))
 let d ← IO.ofExcept (text (sources[1]!) "text")
 let t ← IO.ofExcept (pageList (sources[2]!))
 let e ← IO.ofExcept (pageList (sources[3]!))
 let s ← IO.ofExcept (text (sources[4]!) "text")
 let texts : SourceTexts := ⟨q,d,t,e,s⟩
 let mut files : List SFT.Materials.MaterialSource.Snapshot := []
 for path in sourcePath::preregistrationPath::(sourceFiles.map Prod.fst) do
  let bytes ← IO.FS.readBinFile ("work/pinned1312/"++path)
  files := files++[⟨path,bytes⟩]
 let recordRaw ← IO.FS.readFile ("work/pinned1312/"++sourcePath)
 let record ← IO.ofExcept (Lean.Json.parse recordRaw >>= convert (recordRaw.utf8ByteSize+1))
 let result ← IO.ofExcept (TeslaFamilyObservationStreaming.directSourceCertificate files record texts)
 let missingText ← IO.ofExcept (certificate record {texts with quarterPages:=[]})
 let changed := files.map fun row=>if SFT.Host.Text.equal row.path sourcePath then {row with bytes:=ByteArray.empty} else row
 let changedResult := match TeslaFamilyObservationStreaming.directSourceCertificate changed record texts with
  | .error message=>SFT.Host.Canonical.Value.text message
  | .ok value=>value
 IO.println (SFT.Host.Canonical.render (.object [("direct",result),
  ("normalized",.array ([pdfText q,htmlText d,pdfText t,pdfText e,htmlText s].map SFT.Host.Canonical.Value.text)),
  ("missing_quarter_text",missingText),("changed_record",changedResult)]))
