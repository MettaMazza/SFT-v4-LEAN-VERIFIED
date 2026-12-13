import SFT.Physics.HeliumIsotope
import SFT.Physics.CosmicMeasuredMeasurement
namespace SFT.Physics.ThermalMeasuredAnalysis
open LeptonIntervals VacuumLedgerProofs SFT.Host.Canonical
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Target where
 temperature : Rat × Rat
 helium : Rat × Rat
 deuterium : Rat × Rat
 recombination : Rat × Rat
 peakPositions : List Rat
 peakPositionWidths : List Rat
 peakAmplitudes : List Rat
 peakAmplitudeWidths : List Rat
 detectedPeakCount : Int
 freezeoutLabel : String
 captureLabel : String
 analyticPhysicalTyped : Bool
 angularMethodRecords : Bool
 nonintegerNotRewarded : Bool
 originalRowsRetained : Bool
 allRowsRetained : Bool

theorem Target.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15} (h : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15} : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩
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
    rfl

def interval (center width : Rat) : Except String (Rat × Rat) :=
 if !width.blt center || !zero.blt width then .error "thermal interval must remain positive"
 else .ok (subtract center width,add center width)
def exactAnalysis (target : Target) : Except String Value := do
 let temperature ← interval target.temperature.1 target.temperature.2
 let helium ← interval target.helium.1 target.helium.2
 let deuterium ← interval target.deuterium.1 target.deuterium.2
 let physicalHelium := (← HeliumIsotope.isotopeClosureLedger).physicalHeliumIsotopeShare
 let minor ← LeptonRatios.divide deuterium.2 (wholeRatio 100000)
 let within := CosmicComponentTransportMeasurement.within
 let pair := CosmicMeasuredMeasurement.pair
 .ok (.object [
 ("temperature_exponent_interval",pair temperature),
 ("physical_helium_interval",pair helium),
 ("deuterium_scaled_interval",pair deuterium),
 ("physical_helium_exact",RunningConvergenceCertificate.rat physicalHelium),
 ("temperature_exponent_One_passed",.boolean (within temperature (wholeRatio 1))),
 ("physical_helium_59_over_240_passed",.boolean (within helium physicalHelium)),
 ("analytic_and_physical_helium_separately_typed",.boolean target.analyticPhysicalTyped),
 ("deuterium_positive_minor_channel",.boolean (zero.blt deuterium.1 && minor.blt helium.1)),
 ("freezeout_sequence_retained",.boolean (target.freezeoutLabel=="approximately 1/6" && target.captureLabel=="approximately 1/7")),
 ("finite_recombination_record_retained",.boolean (target.recombination.2.blt target.recombination.1 && zero.blt target.recombination.2)),
 ("complete_peak_census_retained",.boolean (@decide (target.detectedPeakCount=18) (Int.decEq target.detectedPeakCount 18) && target.peakPositions.length==7 && target.peakPositionWidths.length==7 && target.peakAmplitudes.length==7 && target.peakAmplitudeWidths.length==7)),
 ("all_peak_rows_positive",.boolean ([target.peakPositions,target.peakPositionWidths,target.peakAmplitudes,target.peakAmplitudeWidths].all (fun xs => xs.all (fun x => zero.blt x)))),
 ("projection_boundary_retained_without_mismatch_reward",.boolean (target.angularMethodRecords && target.nonintegerNotRewarded)),
 ("all_source_rows_retained",.boolean (target.originalRowsRetained && target.allRowsRetained))])
end SFT.Physics.ThermalMeasuredAnalysis
