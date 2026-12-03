import SFT.Physics.NewSectorBeta
import Lean
open Lean SFT.Physics SFT.Physics.NewSectorBeta
def countInput (j : Json) : Except String GeneratorOperations.CountInput :=
 match j with
 | .bool b => .ok (.boolean b)
 | v => v.getInt? >>= fun n=>pure (.integer n)
def ratJson (q : Rat) : Json := toJson [toJson q.num,toJson q.den]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/sector2104_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs ← rows.toList.mapM fun row=>do
  let input ← IO.ofExcept (countInput row)
  pure (match sectorBetaSlope input with
   | .error e=>Json.mkObj [("error",toJson e)]
   | .ok r=>Json.mkObj [("ok",ratJson r)])
 IO.println (Json.compress (toJson outputs))
