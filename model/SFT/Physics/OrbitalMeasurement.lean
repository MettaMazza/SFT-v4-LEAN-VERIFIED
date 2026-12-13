import SFT.Physics.OrbitalExperiment
namespace SFT.Physics.OrbitalMeasurement
open SFT.Host SFT.Host.Canonical OrbitalDimensionStabilityCertificate RunningConvergenceMeasurement
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def targetWhole : Value → Except String Int
 | .integer n => .ok n
 | .boolean false => .ok 0
 | .boolean true => .ok 1
 | .text s => match LeptonDecimal.exponent (Text.chars s) with | some n => .ok n | none => .error "ValueError"
 | .null | .array _ | .object _ => .error "TypeError"
set_option genInjectivity false in
structure Analysis where
 ratios : List SFT.Foundation.ExactOperations.PositiveFraction
 rows : List DimensionRow
 stableDimensions : List Nat
 marginalDimensions : List Nat
 unstableDimensions : List Nat
 externalStableMatch : Bool
 externalMarginalMatch : Bool
 unstableFamilyMatch : Bool
 allTargetRowsRetained : Bool
 negativeOrFittedProofValue : Bool

theorem Analysis.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Analysis.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact Analysis.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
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
    rfl

def exactMeasurementAnalysis (target : Value) : Except String Analysis := do
 let rows ← ((List.range 11).map (fun n => n+2)).mapM dimensionRow
 let stable := (rows.filter (fun row => classesExactly row "stable-restoring")).map DimensionRow.dimension
 let marginal := (rows.filter (fun row => classesExactly row "marginal")).map DimensionRow.dimension
 let unstable := (rows.filter (fun row => classesExactly row "unstable-nonrestoring")).map DimensionRow.dimension
 let externalStable ← (← array (← field target "stable_dimensions")).mapM targetWhole
 let externalMarginal ← targetWhole (← field target "marginal_dimension")
 let retained ← match target with
  | .object fields => .ok fields.length
  | .null | .boolean _ | .integer _ | .text _ | .array _ => .error "TypeError"
 pure ⟨ratios,rows,stable,marginal,unstable,
  decide (stable.map Int.ofNat=externalStable),decide (marginal.map Int.ofNat=[externalMarginal]),
  unstable==[5,6,7,8,9,10,11,12] && sameValue (← field target "unstable_dimension_family") (.text "every-positive-whole-N-at-least-five"),
  retained==14,false⟩
def analysisValue (a : Analysis) : Value :=
 let ns := fun xs : List Nat => Value.array (xs.map OrbitalDimensionStabilityEvidence.nv)
 .object [("ratios",.array (a.ratios.map OrbitalDimensionStabilityEvidence.frac)),("rows",.array (a.rows.map OrbitalDimensionStabilityEvidence.rowValue)),("stable_dimensions",ns a.stableDimensions),("marginal_dimensions",ns a.marginalDimensions),("unstable_dimensions",ns a.unstableDimensions),("external_stable_match",.boolean a.externalStableMatch),("external_marginal_match",.boolean a.externalMarginalMatch),("unstable_family_match",.boolean a.unstableFamilyMatch),("all_target_rows_retained",.boolean a.allTargetRowsRetained),("negative_or_fitted_proof_value",.boolean a.negativeOrFittedProofValue)]
end SFT.Physics.OrbitalMeasurement
