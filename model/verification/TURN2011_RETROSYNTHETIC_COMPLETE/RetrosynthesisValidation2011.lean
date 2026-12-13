import SFT.Chemistry.RetrosynthesisValidation
import Lean
open SFT.Chemistry RetrosynthesisAnalysis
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
def strings (j : Lean.Json) : Except String (List String) := do (← j.getArr?).toList.mapM Lean.Json.getStr?
def protectedSnapshot (j : Lean.Json) : Except String SFT.Physics.HostilePackage.Snapshot := do
 let pairs ← (← items j "file_hashes").mapM fun row => do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 return ⟨← text j "root_identity",pairs,← text j "snapshot_hash"⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/retrosynthetic2011_validation_input.json"
 let j ← IO.ofExcept (Lean.Json.parse raw)
 let cv (key : String) := IO.ofExcept (field j key >>= convert (raw.utf8ByteSize+1))
 let files ← (← IO.ofExcept (items j "files")).mapM fun row => do
  let path ← IO.ofExcept (text row "path")
  let bytes ← IO.FS.readBinFile (System.FilePath.mk "work/pinned_retrosynthetic2011" / path)
  return ({ path := path, present := true, bytes := bytes.size, hash := SFT.Host.Text.append "sha256:" (SFT.Host.SHA256.digest bytes) } : AdditionAnalysis.FileReceipt)
 let input : Input := ⟨files,← cv "protection",← cv "deprotection"⟩
 let (summary,checks) ← IO.ofExcept (RetrosynthesisAnalysis.exactAnalysis input)
 let omission := match RetrosynthesisAnalysis.exactAnalysis input true with | .error e => e | .ok _ => "incorrectly accepted"
 IO.println (SFT.Host.Canonical.render (.object [("summary",summary),("checks",.array (checks.map (fun (k,v) => .array [.text k,.boolean v]))),("omission",.text omission)]))
 let before ← IO.ofExcept (field j "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field j "after" >>= protectedSnapshot)
 let derivation ← IO.ofExcept (text j "derivation")
 let host ← IO.ofExcept (text j "host")
 let implementation ← IO.ofExcept (text j "implementation")
 let result ← IO.ofExcept (RetrosynthesisValidation.validate input derivation host implementation before after)
 IO.println (SFT.Host.Canonical.render result.value)
 IO.println (SFT.Host.Canonical.render (.object [("completeness_certificate",.text RetrosynthesisExperiment.completenessCertificate)]))
