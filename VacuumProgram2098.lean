import SFT.Physics.VacuumCompleteLedger
import Lean
open Lean SFT.Foundation.ExactOperations SFT.Physics.VacuumLocalDrive
open SFT.Foundation.ExactPartCarrier (Part)
open SFT.Physics.VacuumCompleteLedger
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
 let row ← completeDriveResponseLedger (← partInput a[1]!) (← partInput a[2]!)
 pure (Json.mkObj [("initial_vacuum",partJSON row.change.initialVacuum),("initial_inertia",partJSON row.change.initialInertia),("driven_vacuum",partJSON row.change.drivenVacuum),("driven_inertia",partJSON row.change.drivenInertia),("vacuum_change",fractionJSON row.change.vacuumChange),("inertia_change",fractionJSON row.change.inertiaChange),("initial_ratio",fractionJSON row.change.initialRatio),("driven_ratio",fractionJSON row.change.drivenRatio),("outward_transfer",fractionJSON row.outwardTransfer),("restoration_transfer",fractionJSON row.restorationTransfer),("restored_vacuum",fractionJSON row.restoredVacuum),("restored_inertia",fractionJSON row.restoredInertia),("information_record",toJson row.information),("closed",toJson row.closed)])

def main : IO Unit := do
 let raw ← IO.FS.readFile "work/vacuum2098_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>Json.mkObj [("error",toJson e)]
  | .ok value=>Json.mkObj [("ok",value)]
 IO.println (Json.compress (toJson outputs))
