import SFT.Physics.VacuumDensity
import SFT.Physics.VacuumLedgerProofs
import SFT.Physics.LeptonRatios
namespace SFT.Physics.VacuumPlanckAnalysis
open LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Target where
 vacuum : Rat
 vacuumWidth : Rat
 matter : Rat
 matterWidth : Rat
 hubble : Rat
 hubbleWidth : Rat
 speed : Rat
 correctionRetained : Bool
 allRowsRetained : Bool

theorem Target.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl

set_option genInjectivity false in
structure Analysis where
 vacuumInterval : Rat × Rat
 matterInterval : Rat × Rat
 predictedShare : Rat
 shareInsideInterval : Bool
 normalizedInterval : Rat × Rat
 predictedNormalized : Rat
 normalizedInsideInterval : Bool
 centralBudgetCloses : Bool
 hubbleInterval : Rat × Rat
 lambdaInterval : Rat × Rat
 lambdaCentral : Rat
 dimensionalTransportPositive : Bool
 localFloor : Rat
 localFloorOutsideGlobalInterval : Bool
 halfOneModeMeanOutsideGlobalInterval : Bool
 primaryHubbleCorrectionRetained : Bool
 allRowsRetained : Bool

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


def exactAnalysis (t : Target) : Except String Analysis := do
 let lower := subtract t.vacuum t.vacuumWidth
 let upper := add t.vacuum t.vacuumWidth
 let normalizedLower := multiply (wholeRatio 3) lower
 let normalizedUpper := multiply (wholeRatio 3) upper
 let share := VacuumDensity.terminalVacuumShare
 let coefficient := VacuumDensity.normalizedCosmologicalConstant
 let hubbleLower := subtract t.hubble t.hubbleWidth
 let hubbleUpper := add t.hubble t.hubbleWidth
 let lowerRatio ← LeptonRatios.divide hubbleLower t.speed
 let lambdaLower := multiply coefficient (multiply lowerRatio lowerRatio)
 let centralRatio ← LeptonRatios.divide t.hubble t.speed
 let lambdaCentral := multiply coefficient (multiply centralRatio centralRatio)
 let upperRatio ← LeptonRatios.divide hubbleUpper t.speed
 let lambdaUpper := multiply coefficient (multiply upperRatio upperRatio)
 let floor := natRatio 1 (2^20) (by decide)
 pure ⟨(lower,upper),(subtract t.matter t.matterWidth,add t.matter t.matterWidth),share,
 !share.blt lower && !upper.blt share,(normalizedLower,normalizedUpper),coefficient,
 !coefficient.blt normalizedLower && !normalizedUpper.blt coefficient,
 add t.vacuum t.matter == wholeRatio 1,(hubbleLower,hubbleUpper),
 (lambdaLower,lambdaUpper),lambdaCentral,
 zero.blt lambdaLower && lambdaLower.blt lambdaCentral && lambdaCentral.blt lambdaUpper,
 floor,floor.blt lower,(natRatio 1 2 (by decide)).blt lower,
 t.correctionRetained && t.hubble == natRatio 6768 100 (by decide),t.allRowsRetained⟩

def originalTarget : Target := ⟨natRatio 6889 10000 (by decide),natRatio 56 10000 (by decide),
 natRatio 3111 10000 (by decide),natRatio 56 10000 (by decide),natRatio 6768 100 (by decide),
 natRatio 42 100 (by decide),natRatio 299792458 1000 (by decide),true,true⟩

theorem originalIntervals : (exactAnalysis originalTarget).toOption.map (fun a => (a.vacuumInterval,a.normalizedInterval,a.hubbleInterval)) =
 some ((natRatio 6833 10000 (by decide),natRatio 1389 2000 (by decide)),
 (natRatio 20499 10000 (by decide),natRatio 4167 2000 (by decide)),
 (natRatio 6726 100 (by decide),natRatio 6810 100 (by decide))) := by decide +kernel

theorem originalComparison : (exactAnalysis originalTarget).toOption.map (fun a =>
 a.shareInsideInterval && a.normalizedInsideInterval && a.centralBudgetCloses &&
 a.dimensionalTransportPositive && a.localFloorOutsideGlobalInterval &&
 a.halfOneModeMeanOutsideGlobalInterval && a.primaryHubbleCorrectionRetained && a.allRowsRetained)=some true := by decide +kernel

theorem originalTamperedRejected : (exactAnalysis {originalTarget with vacuum := natRatio 6 10 (by decide)}).toOption.map Analysis.shareInsideInterval=some false := by decide +kernel
end SFT.Physics.VacuumPlanckAnalysis
