import SFT.Physics.VacuumLocalDrive
import Lean
open Lean SFT.Foundation.ExactOperations SFT.Physics.VacuumLocalDrive
open SFT.Foundation.ExactPartCarrier (Part)
def partInput (j : Json) : Except String PartInput := do
 let a ← j.getArr?
 if (← a[0]!.getStr?)=="fraction" then
  return .fraction (mkRat (← a[1]!.getInt?) (← a[2]!.getNat?))
 else return .other
def countInput (j : Json) : Except String SFT.Physics.GeneratorOperations.CountInput :=
 match j with
 | .bool b => .ok (.boolean b)
 | v => v.getInt? >>= fun n=>pure (.integer n)
def fractionJSON (q : PositiveFraction) : Json := toJson [q.numerator,q.denominator]
def partJSON (q : Part) : Json := toJson [q.numerator,q.denominator]
def calculate (j : Json) : Except String Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 if operation=="count" then pure (toJson (← positiveCount (← countInput a[1]!)))
 else if operation=="part" then pure (partJSON (← positivePart (← partInput a[1]!)))
 else if operation=="trace" then
  pure (toJson ((← livePhaseTrace (← partInput a[1]!) (← countInput a[2]!)).map partJSON))
 else
  let row ← localResonantDrive (← partInput a[1]!) (← partInput a[2]!)
  pure (Json.mkObj [("source",partJSON row.source),("retained",partJSON row.retained),("transferred",fractionJSON row.transferred),("reconstructed",fractionJSON row.reconstructed)])
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/vacuum2094_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok value=>Json.mkObj [("ok",value)]
 IO.println (Json.compress (toJson outputs))
