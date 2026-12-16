import SFT.Physics.LeptonIntervals
import SFT.Host.Utf8Read
import SFT.Physics.VacuumCompleteLedger
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Foundation.ExactOperations SFT.Physics.VacuumLocalDrive
open SFT.Foundation.ExactPartCarrier (Part)
open SFT.Physics.VacuumCompleteLedger
private def inputRat (num : Int) (den : Nat) : Rat :=
 if h : den = 0 then SFT.Physics.LeptonIntervals.zero
 else SFT.Physics.LeptonIntervals.normalize num den (Nat.pos_of_ne_zero h)
def partInput (j : SFT.Host.EntryIO.Json) : Except String PartInput := do
 let a ← j.getArr?
 if (← a[0]!.getStr?)=="fraction" then
  return .fraction (inputRat (← a[1]!.getInt?) (← a[2]!.getNat?))
 else return .other
def countInput (j : SFT.Host.EntryIO.Json) : Except String SFT.Physics.GeneratorOperations.CountInput :=
 match j with
 | .bool b => .ok (.boolean b)
 | v => v.getInt? >>= fun n=>pure (.integer n)
def fractionJSON (q : PositiveFraction) : SFT.Host.EntryIO.Json := SFT.Host.EntryIO.toJson [q.numerator,q.denominator]
def partJSON (q : Part) : SFT.Host.EntryIO.Json := SFT.Host.EntryIO.toJson [q.numerator,q.denominator]
def calculate (j : SFT.Host.EntryIO.Json) : Except String SFT.Host.EntryIO.Json := do
 let a ← j.getArr?
 let operation ← a[0]!.getStr?
 let row ← completeDriveResponseLedger (← partInput a[1]!) (← partInput a[2]!)
 pure (SFT.Host.EntryIO.Json.mkObj [("initial_vacuum",partJSON row.change.initialVacuum),("initial_inertia",partJSON row.change.initialInertia),("driven_vacuum",partJSON row.change.drivenVacuum),("driven_inertia",partJSON row.change.drivenInertia),("vacuum_change",fractionJSON row.change.vacuumChange),("inertia_change",fractionJSON row.change.inertiaChange),("initial_ratio",fractionJSON row.change.initialRatio),("driven_ratio",fractionJSON row.change.drivenRatio),("outward_transfer",fractionJSON row.outwardTransfer),("restoration_transfer",fractionJSON row.restorationTransfer),("restored_vacuum",fractionJSON row.restoredVacuum),("restored_inertia",fractionJSON row.restoredInertia),("information_record",SFT.Host.EntryIO.toJson row.information),("closed",SFT.Host.EntryIO.toJson row.closed)])

def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/vacuum2098_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let outputs:=rows.toList.map fun row=>match calculate row with
  | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
  | .ok value=>SFT.Host.EntryIO.Json.mkObj [("ok",value)]
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson outputs))
