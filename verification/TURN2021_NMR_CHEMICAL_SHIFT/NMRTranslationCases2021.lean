import SFT.Chemistry.NMRExactTranslations
import Lean
open SFT.Host SFT.Chemistry.NMRExactTranslations
partial def convert : Lean.Json → Except String Canonical.Value
 | .null => .ok .null
 | .bool b => .ok (.boolean b)
 | .str s => .ok (.text s)
 | .num n => do return .integer (← Lean.Json.getInt? (.num n))
 | .arr xs => do return .array (← xs.toList.mapM convert)
 | .obj o => do return .object (← o.toArray.toList.mapM fun (k,v)=>do return (k,← convert v))
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/nmr2021_translation_inputs.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 for row in cases do
  let rows ← IO.ofExcept (row.getObjVal? "rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM convert)
  let mainTag ← IO.ofExcept (row.getObjValAs? String "main")
  let positive ← IO.ofExcept (row.getObjValAs? String "positive")
  let negative ← IO.ofExcept (row.getObjValAs? String "negative")
  let rate ← IO.ofExcept (row.getObjValAs? Bool "rate")
  let result : Canonical.Value := match assertExactTranslations rows mainTag positive negative rate with
   | .ok _ => .object [("ok",.boolean true)]
   | .error message => .object [("error",.text message)]
  IO.println (Canonical.render result)
