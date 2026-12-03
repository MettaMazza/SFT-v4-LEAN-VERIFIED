import SFT.Physics.VacuumCovariation
import Lean
open Lean SFT.Foundation.ExactOperations SFT.Physics.VacuumLocalDrive
open SFT.Foundation.ExactPartCarrier (Part)
open SFT.Physics.VacuumCovariation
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
 if operation=="pair" then
  let row ← vacuumInertiaPair (← partInput a[1]!)
  pure (Json.mkObj [("vacuum",partJSON row.vacuum),("inertia",partJSON row.inertia),("exchange_ratio",fractionJSON row.exchangeRatio)])
 else
  let row ← covariationRecord (← partInput a[1]!) (← partInput a[2]!)
  pure (Json.mkObj [("initial_vacuum",partJSON row.initialVacuum),("initial_inertia",partJSON row.initialInertia),("driven_vacuum",partJSON row.drivenVacuum),("driven_inertia",partJSON row.drivenInertia),("vacuum_change",fractionJSON row.vacuumChange),("inertia_change",fractionJSON row.inertiaChange),("initial_ratio",fractionJSON row.initialRatio),("driven_ratio",fractionJSON row.drivenRatio)])

def main : IO Unit := do
 let raw ← IO.FS.readFile "work/vacuum2095_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok value=>Json.mkObj [("ok",value)]
 IO.println (Json.compress (toJson outputs))
