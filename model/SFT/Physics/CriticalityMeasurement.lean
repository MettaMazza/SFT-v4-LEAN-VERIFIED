import SFT.Physics.CriticalityExperiment
namespace SFT.Physics.CriticalityMeasurement
open SFT.Host SFT.Host.Canonical CoupledMapCriticality RunningConvergenceMeasurement LeptonIntervals
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def truth : Value → Bool
 | .null => false
 | .boolean b => b
 | .integer n => decide (n≠0)
 | .text s => !s.isEmpty
 | .array xs => !xs.isEmpty
 | .object fields => !fields.isEmpty
set_option genInjectivity false in
structure Analysis where
 generatedLabelCount : Nat
 forcedThreshold : Rat
 belowControl : Rat
 boundary : Rat
 aboveControl : Rat
 multipliers : List Rat
 classes : List String
 directLowerBoundMatches : Bool
 criterionInputs : Value
 topologyDependentBounds : Bool
 finiteExample : List Value
 adverseCriticalBehavior : List Value
 topologyIndependenceNotClaimed : Bool
 completeTargetRowCount : Nat
 analyticValueImported : Bool

theorem Analysis.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14} (h : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Analysis.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14} : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 := by
  constructor
  · exact Analysis.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    cases h10
    cases h11
    cases h12
    cases h13
    cases h14
    rfl

def exactMeasurementAnalysis (target : Value) : Except String Analysis := do
 let threshold ← holdingThreshold (.integer 2)
 let below := normalize 1 3 (by decide)
 let above := normalize 2 3 (by decide)
 let rows ← match target with
  | .object fields => .ok fields
  | .null | .boolean _ | .integer _ | .text _ | .array _ => .error "TypeError"
 pure ⟨2,threshold,below,threshold,above,
  ← [below,threshold,above].mapM (retainedTransverseMultiplier (.integer 2)),
  ← [below,threshold,above].mapM (stabilityClass (.integer 2)),
  sameValue (← field target "normalized-zero-eigenratio-lower-bound") (.text "half-One") && threshold==normalize 1 2 (by decide),
  ← field target "criterion_inputs",
  truth (← field target "threshold_lower_label") && truth (← field target "threshold_upper_label") && truth (← field target "transverse_rate_relation"),
  [← field target "finite_example_member_count",← field target "finite_example_coupling",← field target "finite_example_critical_alpha"],
  [← field target "finite_time_distribution",← field target "outside_window_behavior"],
  sameValue (← field target "topology_independence_claimed") (.boolean false),rows.length,false⟩
def analysisValue (a : Analysis) : Value :=
 let frac := CoupledMapCriticalityEvidence.frac
 .object [("generated_label_count",.integer (.ofNat a.generatedLabelCount)),("forced_threshold",frac a.forcedThreshold),("below_control",frac a.belowControl),("boundary",frac a.boundary),("above_control",frac a.aboveControl),("multipliers",.array (a.multipliers.map frac)),("classes",.array (a.classes.map Value.text)),("direct_lower_bound_matches",.boolean a.directLowerBoundMatches),("criterion_inputs_retained",a.criterionInputs),("topology_dependent_bounds_retained",.boolean a.topologyDependentBounds),("finite_example_retained",.array a.finiteExample),("adverse_critical_behavior_retained",.array a.adverseCriticalBehavior),("topology_independence_not_claimed",.boolean a.topologyIndependenceNotClaimed),("complete_target_row_count",.integer (.ofNat a.completeTargetRowCount)),("analytic_or_decimal_value_used_as_proof",.boolean a.analyticValueImported)]
end SFT.Physics.CriticalityMeasurement
