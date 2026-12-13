import SFT.Physics.PostNewtonianExperiment
import SFT.Physics.DeuteronMeasurement
namespace SFT.Physics.PostNewtonianMeasurement
open SFT.Host SFT.Host.Canonical LeptonIntervals PostNewtonianFixedPoint PostNewtonianFixedPointCertificate RunningConvergenceMeasurement
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def historicalFraction : Value → Except String Rat
 | .text s => DeuteronMeasurement.fraction s
 | .integer n => .ok (normalize n 1 (by decide))
 | .boolean b => .ok (normalize (if b then 1 else 0) 1 (by decide))
 | .null | .array _ | .object _ => .error "TypeError"
set_option genInjectivity false in
structure Analysis where
 structural : Structural
 admissible : List Rat
 iteration : List Rat
 errors : List Rat
 corrections : List Rat
 errorFactors : List Rat
 correctionFactors : List Rat
 errorsShrink : Bool
 correctionsShrink : Bool
 factorsBelowQuarter : Bool
 historicalCorrections : List Rat
 historicalShrink : Bool
 mapRowsMatch : Bool
 externalRows : List Value
 universalNotClaimed : Bool
 allTargetRowsRetained : Bool
 fittedValueUsed : Bool

theorem Analysis.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16} (h : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Analysis.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16} : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 := by
  constructor
  · exact Analysis.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩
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
    cases h15
    cases h16
    rfl

def exactMeasurementAnalysis (target : Value) : Except String Analysis := do
 let c ← convergenceCertificate (.integer 10)
 let old ← (← array (← field target "v1_corrections")).mapM historicalFraction
 let v ← structuralValues
 let external ← ["external_scheme","external_nonlinearity","external_1PN_scalar_structure","external_domain","external_formal_order"].mapM (field target)
 let retained ← match target with
  | .object fields => .ok fields.length
  | .null | .boolean _ | .integer _ | .text _ | .array _ => .error "TypeError"
 pure ⟨v,← admissibleFixedPoints,← iterate (.integer 10),c.errors,c.corrections,c.errorFactors,c.correctionFactors,
  c.errorsStrictlyShrink,c.correctionsStrictlyShrink,c.allFactorsBelowQuarter,old,
  (successors old).all (fun pair => pair.2.blt pair.1),
  sameValue (← field target "v2_matter_source") (.text "7/16") && sameValue (← field target "v2_coupling") (.text "1/2") && sameValue (← field target "v2_fixed_point") (.text "1/4"),
  external,sameValue (← field target "external_universal_numeric_convergence_claimed") (.boolean false),retained==15,false⟩
def analysisValue (a : Analysis) : Value :=
 let rs := fun xs : List Rat => Value.array (xs.map PostNewtonianFixedPointEvidence.frac)
 .object [("structural_values",PostNewtonianFixedPointEvidence.structuralValue a.structural),("admissible_fixed_points",rs a.admissible),("iteration",rs a.iteration),("errors",rs a.errors),("corrections",rs a.corrections),("error_factors",rs a.errorFactors),("correction_factors",rs a.correctionFactors),("errors_strictly_shrink",.boolean a.errorsShrink),("corrections_strictly_shrink",.boolean a.correctionsShrink),("all_factors_below_quarter",.boolean a.factorsBelowQuarter),("v1_corrections",rs a.historicalCorrections),("v1_corrections_strictly_shrink",.boolean a.historicalShrink),("v2_map_rows_match",.boolean a.mapRowsMatch),("external_rows_retained",.array a.externalRows),("external_universal_numeric_convergence_not_claimed",.boolean a.universalNotClaimed),("all_target_rows_retained",.boolean a.allTargetRowsRetained),("fitted_value_used",.boolean a.fittedValueUsed)]
end SFT.Physics.PostNewtonianMeasurement
