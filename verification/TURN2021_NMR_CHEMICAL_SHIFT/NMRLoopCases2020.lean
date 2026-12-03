import SFT.Chemistry.NMRSourceLoops
import Lean
open SFT.Host SFT.Chemistry.NMRSourceLoops
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/nmr2020_loop_inputs.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 for row in cases do
  let name ← IO.ofExcept (row.getObjValAs? String "filename")
  let tag ← IO.ofExcept (row.getObjValAs? String "prefix")
  let text ← IO.ofExcept (row.getObjValAs? String "text")
  let result : Canonical.Value := match independentlyReadLoop name tag text with
   | .ok values => .object [("ok",.array values)]
   | .error message => .object [("error",.text message)]
  IO.println (Canonical.render result)
