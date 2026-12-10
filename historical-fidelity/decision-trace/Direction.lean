import SFT.Physics.ElectroweakMeasuredAnalysis
import SFT.Physics.CriticalObservationMeasurement
import SFT.Physics.MajoranaComparisonMeasurement
import SFT.Physics.FieldAuthoritativeRecords
open SFT.Physics SFT.Host.Canonical
def set (v : Value) (key : String) (a : Value) : Value :=
 match v with
 | .object fs => .object (fs.map fun (k,x) => (k,if k==key then a else x))
 | _ => v
def get := PostNewtonianRecords.getDefault
def change (name : String) (v : Value) : Value :=
 if render (get v "sample") != render (.text name) then v
 else if name == "La02" then set (set v "gamma_center" (.integer 100)) "delta_center" (.integer 300)
 else set v "gamma_center" (.integer 140)
def materials (name : String) : IO Unit := do
 let t := CriticalObservationMeasurement.originalTarget
 let .array rows := get t "manganite_rows" | throw (IO.userError "missing rows")
 let v := set t "manganite_rows" (.array (rows.map (change name)))
 let a ← IO.ofExcept (CriticalObservationMeasurement.exactCriticalityAnalysis v)
 IO.println s!"{name} {render (get a "manganite_matches")} expected pattern {render (get a "manganite_expected_matches_exact")} required miss {render (get a "manganite_nonmatch_retained")}"
open ElectroweakMeasuredAnalysis LeptonIntervals
def weak (name : String) (t : Target) : IO Unit := do
 let a ← IO.ofExcept (exactAnalysis t)
 let c ← IO.ofExcept ElectroweakTerminalRatio.cosSquared
 let third := PrecisionValidationOperations.contains a.allInputWZSquaredMethodRecord (BoundaryGrowth.asFraction c)
 let first := a.forcedSineInsideDirectInterval
 let second := a.forcedCosineInsideCompatibleWZInterval
 -- Restate the old EWValidationWitnesses.classificationCheck conjunction for varied inputs.
 IO.println s!"{name} direct={first} compatible={second} all={third} old pattern={first && second && !third} successor={empirical a}"
def main : IO Unit := do
 for n in ["unchanged","La02","La00"] do materials n
 let t := registeredTarget
 weak "unchanged" t
 weak "move all-input centre only" {t with allWCenter := t.compatibleWCenter}
 weak "move compatible centre only" {t with compatibleWCenter := normalize 81 1 (by decide)}
 let r ← IO.ofExcept (MatterAuthoritativeRecords.sourceRowsFromRecord MatterAuthoritativeWitnesses.registeredRecord "PDG-2025-NEUTRINO-MIXING")
 for status in ["not observed","observed"] do
   match MajoranaComparisonMeasurement.majoranaClassificationRows (set r "zero_nu_observation_status" (.text status)) with
   | .ok label => IO.println s!"{status} returned {label}"
   | .error e => IO.println s!"{status} rejected {e}"
 for label in ["synthetic favourable","synthetic unfavourable"] do
   let v : Value := .object [("complete_classification",.object [("finite_loops",.text label)])]
   IO.println (← IO.ofExcept (FieldAuthoritativeRecords.classificationFromRecord v "finite_loops"))
