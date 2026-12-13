import SFT.Physics.InflationGrowth
import SFT.Physics.VacuumLedgerProofs
namespace SFT.Physics.InflationObservationAnalysis
open LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Target where
 centre : Rat
 width : Rat
 bound : Rat
 strict : Bool
 allRowsRetained : Bool

theorem Target.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Target.mk x0 x1 x2 x3 x4 = Target.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Target.mk x0 x1 x2 x3 x4 = Target.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

set_option genInjectivity false in
structure Analysis where
 scalarPrediction : Rat
 scalarInterval : Rat × Rat
 scalarInside : Bool
 scalarDistance : Rat
 tensorPrediction : Rat
 tensorBound : Rat
 tensorBelow : Bool
 tensorMargin : Rat
 partitionComplete : Bool
 allRowsRetained : Bool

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


def exactAnalysis (t : Target) : Analysis :=
 let scalar := natRatio 31 32 (by decide)
 let tensor := natRatio 1 32 (by decide)
 let interval := (subtract t.centre t.width,add t.centre t.width)
 ⟨scalar,interval,!scalar.blt interval.1 && !interval.2.blt scalar,
 if scalar.blt t.centre then subtract t.centre scalar else subtract scalar t.centre,
 tensor,t.bound,t.strict && tensor.blt t.bound,subtract t.bound tensor,
 add scalar tensor == wholeRatio 1,t.allRowsRetained⟩

def originalTarget : Target := ⟨natRatio 9649 10000 (by decide),natRatio 42 10000 (by decide),natRatio 4 125 (by decide),true,true⟩
theorem originalInterval : (exactAnalysis originalTarget).scalarInterval=
 (natRatio 9607 10000 (by decide),natRatio 9691 10000 (by decide)) := by decide +kernel
theorem originalMargin : (exactAnalysis originalTarget).tensorMargin=natRatio 3 4000 (by decide) := by decide +kernel
theorem originalComparison : let a := exactAnalysis originalTarget
 a.scalarInside && a.tensorBelow && a.partitionComplete && a.allRowsRetained=true := by decide +kernel
theorem originalTamperedRejected : (exactAnalysis {originalTarget with centre := natRatio 9 10 (by decide)}).scalarInside=false := by decide +kernel
theorem originalFormalShares :
 (InflationGrowth.scalarSupportShare,InflationGrowth.tensorSupportShare)=
 (.ok (exactAnalysis originalTarget).scalarPrediction,.ok (exactAnalysis originalTarget).tensorPrediction) := InflationGrowth.originalShares
end SFT.Physics.InflationObservationAnalysis
