import SFT.Physics.TeslaCommonModes
import Lean
open Lean SFT.Physics.TeslaCommonModes
open SFT.Physics.GeneratorOperations (CountInput)
def countInput (j : Json) : Except String CountInput :=
 match j with
 | .bool b=>.ok (.boolean b)
 | _=>j.getInt? >>= fun n=>pure (.integer n)
def calculate (j : Json) : Except String Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 let input ← countInput a[1]!
 if operation=="inventory" then
  let result ← orientationInventory input
  pure (Json.mkObj [("longitudinal",toJson result.longitudinal),("transverse",toJson result.transverse),("complete",toJson result.complete)])
 else pure (toJson (← commonRecurrenceWord input))

def main : IO Unit := do
 let raw ← IO.FS.readFile "work/tesla2090_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok value=>Json.mkObj [("ok",value)]
 IO.println (Json.compress (toJson outputs))
