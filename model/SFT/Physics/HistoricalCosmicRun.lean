import SFT.Physics.CosmicMeasuredMeasurement

namespace SFT.Physics.HistoricalCosmicRun
open SFT.Host SFT.Host.Canonical RunningConvergenceMeasurement
open CosmicMeasuredResidual CosmicMeasuredMeasurement CosmicComponentTransport LeptonIntervals
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

-- Every terminating source trace has a finite budget that suffices, and any
-- additional attempts preserve the same first decision and certificate.
theorem eventuallySame (h u : Rat) (n : Nat) (rows : List Row) (c : Certificate)
    (trace : SourceRun h u n rows c) :
    ∃ fuel, ∀ extra, runWithin h u (extra + fuel) n rows = .ok (some c) := by
  induction trace with
  | stop n rows c decision =>
    refine ⟨1, ?_⟩
    intro extra
    unfold runWithin
    rw [decision] <;> rfl
  | next n rows c undecided _ ih =>
    obtain ⟨fuel, enough⟩ := ih
    refine ⟨fuel + 1, ?_⟩
    intro extra
    rw [Nat.add_succ]
    unfold runWithin
    rw [undecided]
    exact enough extra

theorem finiteExactly (h u : Rat) (n : Nat) (rows : List Row) (c : Certificate) :
    SourceRun h u n rows c ↔ ∃ fuel, runWithin h u fuel n rows = .ok (some c) := by
  constructor
  · intro trace
    obtain ⟨fuel, enough⟩ := eventuallySame h u n rows c trace
    exact ⟨0 + fuel, enough 0⟩
  · intro witness
    obtain ⟨fuel, found⟩ := witness
    exact sourceRunCorrespondence h u fuel n rows c found

theorem uniqueCertificate (h u : Rat) (n : Nat) (rows : List Row) (a b : Certificate)
    (left : SourceRun h u n rows a) (right : SourceRun h u n rows b) : a = b := by
  obtain ⟨p, hp⟩ := eventuallySame h u n rows a left
  obtain ⟨q, hq⟩ := eventuallySame h u n rows b right
  have lhs := hp q
  rw [Nat.add_comm q p] at lhs
  exact Option.some.inj (Except.ok.inj (lhs.symm.trans (hq p)))

-- One synthetic observation isolates the residual decision. The paired
-- driver separately exercises the full 32-position analysis.
def probe (observed : Rat) (fuel : Nat) : Except String (Option Bool) := do
  let one := normalize 1 1 (by decide)
  let rows ← prepareRows [⟨one,observed,one⟩] 1
  let outcome ← runWithin (normalize 10 1 (by decide)) (normalize 1 10 (by decide)) fuel 0 rows
  return outcome.map (fun c => c.passed)

theorem passUndecidedAtFour : probe (normalize 94 5 (by decide)) 4 = .ok none := rfl
theorem passDecidedAtEight : probe (normalize 94 5 (by decide)) 8 = .ok (some true) := rfl
theorem rejectionUndecidedAtFour : probe (normalize 19 1 (by decide)) 4 = .ok none := rfl
theorem rejectionDecidedAtEight : probe (normalize 19 1 (by decide)) 8 = .ok (some false) := rfl

-- Keep every non-residual operation identical to the registered reader.
def analysisUsing (reader : Value → Except String Certificate) (target : Value) : Except String Value := do
 let record ← field target "record"
 let original ← field target "original"
 let residual ← reader original
 let budget ← field original "present_budget"
 let matter ← interval (← decimal budget "matter_central") (← decimal budget "matter_standard_uncertainty")
 let vacuum ← interval (← decimal budget "vacuum_central") (← decimal budget "vacuum_standard_uncertainty")
 let ratio := (← LeptonRatios.divide vacuum.1 matter.2,← LeptonRatios.divide vacuum.2 matter.1)
 let corrected ← field record "corrected_acceleration_target"
 let qInterval ← interval (← decimal corrected "present_deceleration_conventional_center") (← decimal corrected "present_deceleration_standard_uncertainty")
 let transition ← interval (← decimal corrected "transition_redshift_center") (← decimal corrected "transition_redshift_lower_uncertainty") (some (← decimal corrected "transition_redshift_upper_uncertainty"))
 let one := normalize 1 1 (by decide)
 let two := normalize 2 1 (by decide)
 let cube := CosmicComponentTransportMeasurement.thirdPower
 let transitionCube := (cube (add one transition.1),cube (add one transition.2))
 let state ← field original "constant_vacuum_equation_of_state"
 let stateInterval ← interval (← decimal state "conventional_central") (← decimal state "upper_uncertainty") (some (← decimal state "lower_uncertainty"))
 let alternate ← field original "acceleration"
 let desi ← field original "adverse_current_evidence"
 let equality ← matterVacuumEqualityCube
 let onset ← accelerationOnsetCube
 let acceleration ← presentAccelerationMagnitude
 let within := CosmicComponentTransportMeasurement.within
 .ok (.object [
 ("residual_certificate",certificateValue residual),("planck_ratio_interval",pair ratio),
 ("Haridasu_q_interval",pair qInterval),("Haridasu_transition_cube_interval",pair transitionCube),
 ("static_state_magnitude_interval",pair stateInterval),
 ("chronometer_unit_residual_passed",.boolean residual.passed),
 ("all_chronometer_rows_contributed_once",.boolean residual.allRowsContributedOnce),
 ("rational_root_enclosures_exact",.boolean residual.rootEnclosuresExact),
 ("equality_inside_Planck_ratio",.boolean (within ratio equality)),
 ("onset_inside_twice_Planck_ratio",.boolean (within (multiply two ratio.1,multiply two ratio.2) onset)),
 ("acceleration_inside_Haridasu_interval",.boolean (within qInterval acceleration)),
 ("onset_inside_Haridasu_transition_interval",.boolean (within transitionCube onset)),
 ("tension_One_inside_static_state_interval",.boolean (within stateInterval one)),
 ("alternate_reconstruction_retained",.boolean (Text.equal (← text (← field alternate "source_id")) "GOMEZ-VALENT-2019-ACCELERATION")),
 ("DESI_model_comparison_retained",.boolean (Text.equal (← text (← field desi "source_id")) "DESI-DR2-2025-COSMOLOGY" && Text.contains (← text (← field desi "statement")) "w0-wa")),
 ("complete_original_rows_retained",.boolean (ThermometryMeasurement.literalBoolean (← field (← field record "registered_target_source") "complete_original_rows_retained") true))])

theorem registeredUnchanged (target : Value) :
    analysisUsing registeredResidual target = exactCosmicAnalysis target := rfl

-- Retry from the original input. runWithin always returns the first decision.
-- A tie that never resolves need not terminate. No exhausted budget votes false.
-- IO alone repeats the original doubling search. The kernel-checked finite
-- decision and its first-certificate proof above do not use the IO loop.
private partial def resolveAt (original : Value) (fuel : Nat) : IO (Nat × Certificate) := do
  match ← IO.ofExcept (residualWithin fuel original) with
  | some c => return (fuel,c)
  | none => resolveAt original (2 * fuel)

def resolve (original : Value) : IO (Nat × Certificate) :=
  resolveAt original 4

def analyse (target : Value) : IO (Nat × Value) := do
  let original ← IO.ofExcept (field target "original")
  let (fuel,c) ← resolve original
  let result ← IO.ofExcept (analysisUsing (fun _ => .ok c) target)
  return (fuel,result)

end SFT.Physics.HistoricalCosmicRun
