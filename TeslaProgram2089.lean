import SFT.Physics.TeslaOddQuarter
import Lean
open Lean SFT.Physics.TeslaOddQuarter
open SFT.Physics.GeneratorOperations (CountInput)
def countInput (j : Json) : Except String CountInput :=
 match j with
 | .bool b=>.ok (.boolean b)
 | _=>j.getInt? >>= fun n=>pure (.integer n)
def calculate (j : Json) : Except String Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 let input ← countInput a[1]!
 if operation=="predecessor" then pure (toJson (← predecessor input))
 else if operation=="odd" then pure (toJson (← oddQuarterCount input))
 else
  let (first,last,quarters) ← boundaryRoles input
  pure (Json.arr #[toJson first,toJson last,toJson quarters])
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/tesla2089_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok value=>Json.mkObj [("ok",value)]
 IO.println (Json.compress (toJson outputs))
