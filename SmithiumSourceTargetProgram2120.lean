import SFT.Chemistry.SmithiumSourceTarget
import Lean
open SFT.Chemistry.SmithiumSourceTarget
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

def readJson (path : String) : IO Lean.Json := do
 IO.ofExcept (Lean.Json.parse (← IO.FS.readFile (System.FilePath.mk path)))
def evaluate (files : List Snapshot) (name raw : String) : IO CJ := do
 let registry ← IO.ofExcept (Lean.Json.parse raw >>= convert (raw.utf8ByteSize+1))
 let result := match sourceDerivedTarget files registry raw.toUTF8 with
  | .error message => SFT.Host.Canonical.Value.object [("status",.text "error"),("exception",.text "ValueError"),("message",.text message)]
  | .ok result => SFT.Host.Canonical.Value.object [("status",.text "ok"),("value",resultValue result)]
 pure (.object [("name",.text name),("result",result)])
def main : IO Unit := do
 let root := "work/pinned1312/"
 let base := "evidence/external/chemistry/smithium_2026-07-28/"
 let files ← ["iupac_superheavy_discovery_2018.txt","iupac_periodic_table.html","nist_atomic_spectroscopy.html"].mapM fun name => do
  let path := base++name
  let bytes ← IO.FS.readBinFile (root++path)
  pure (⟨path,bytes⟩ : Snapshot)
 let original ← evaluate files "original_pinned" (← IO.FS.readFile (root++registryPath))
 let cases ← IO.ofExcept ((← readJson "work/smithium2120_source_cases.json").getArr?)
 let results ← cases.toList.mapM fun row => do
  let name ← IO.ofExcept (row.getObjValAs? String "name")
  let raw ← IO.ofExcept (row.getObjValAs? String "registry_raw")
  evaluate files name raw
 IO.println (SFT.Host.Canonical.render (.array (original::results)))
