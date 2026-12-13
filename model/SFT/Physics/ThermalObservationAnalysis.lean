import SFT.Physics.VacuumPlanckAnalysis
namespace SFT.Physics.ThermalObservationAnalysis
open LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Target where
 exponent : Rat
 exponentWidth : Rat
 helium : Rat
 heliumWidth : Rat
 deuterium : Rat
 deuteriumWidth : Rat
 recombination : Rat
 recombinationWidth : Rat
 peaks : List Rat
 peakWidths : List Rat
 amplitudes : List Rat
 amplitudeWidths : List Rat
 detectedCount : Nat
 freezeoutLabel : String
 captureLabel : String
 heliumLabel : String
 allRowsRetained : Bool

theorem Target.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16} (h : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16} : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 := by
  constructor
  · exact Target.mk.inj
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

set_option genInjectivity false in
structure Analysis where
 temperatureInterval : Rat × Rat
 oneInside : Bool
 heliumInterval : Rat × Rat
 analyticQuarter : Rat
 quarterExcluded : Bool
 heliumGap : Rat
 deuteriumInterval : Rat × Rat
 deuteriumMinor : Bool
 recombinationInterval : Rat × Rat
 finiteRecombination : Bool
 peakIntervals : List (Rat × Rat)
 completeSeven : Bool
 detectedCount : Nat
 finiteEighteen : Bool
 angularIntegerRejected : Bool
 freezeoutRetained : Bool
 quarterLabelRetained : Bool
 allRowsRetained : Bool

theorem Analysis.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17} (h : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Analysis.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17} : Analysis.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 = Analysis.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 := by
  constructor
  · exact Analysis.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17⟩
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
    cases h17
    rfl


def exactAnalysis (t : Target) : Except String Analysis := do
 let ei := (subtract t.exponent t.exponentWidth,add t.exponent t.exponentWidth)
 let hi := (subtract t.helium t.heliumWidth,add t.helium t.heliumWidth)
 let d := multiply t.deuterium (natRatio 1 100000 (by decide))
 let dw := multiply t.deuteriumWidth (natRatio 1 100000 (by decide))
 let di := (subtract d dw,add d dw)
 let ri := (subtract t.recombination t.recombinationWidth,add t.recombination t.recombinationWidth)
 let pi := (t.peaks.zip t.peakWidths).map (fun (c,w) => (subtract c w,add c w))
 let first ← match pi with | [] => throw "empty peak intervals" | first::_ => pure first
 let overlaps := (pi.drop 1).zipIdx |>.map (fun (interval,index) =>
  let mode := wholeRatio (index+2)
  let scaled := (multiply mode first.1,multiply mode first.2)
  !(scaled.2.blt interval.1 || interval.2.blt scaled.1))
 let quarter := natRatio 1 4 (by decide)
 pure ⟨ei,! (wholeRatio 1).blt ei.1 && !ei.2.blt (wholeRatio 1),hi,quarter,
 hi.2.blt quarter,subtract quarter t.helium,di,zero.blt di.1 && di.2.blt hi.1,
 ri,zero.blt t.recombinationWidth && zero.blt ri.1,pi,
 pi.length == 7 && t.amplitudes.length == 7 && t.amplitudeWidths.length == 7,
 t.detectedCount,t.detectedCount == 18,!overlaps.any id,
 t.freezeoutLabel == "approximately 1/6" && t.captureLabel == "approximately 1/7",
 t.heliumLabel == "approximately 0.25",t.allRowsRetained⟩

def originalTarget : Target := {
 exponent := natRatio 1007 1000 (by decide)
 exponentWidth := natRatio 27 1000 (by decide)
 helium := natRatio 1229 5000 (by decide)
 heliumWidth := natRatio 13 10000 (by decide)
 deuterium := natRatio 2527 1000 (by decide)
 deuteriumWidth := natRatio 3 100 (by decide)
 recombination := natRatio 27248 25 (by decide)
 recombinationWidth := natRatio 1 4 (by decide)
 peaks := [natRatio 1103 5 (by decide),natRatio 5381 10 (by decide),natRatio 4049 5 (by decide),natRatio 5739 5 (by decide),natRatio 7234 5 (by decide),natRatio 1779 1 (by decide),natRatio 2075 1 (by decide)]
 peakWidths := [natRatio 3 5 (by decide),natRatio 13 10 (by decide),natRatio 1 1 (by decide),natRatio 23 10 (by decide),natRatio 8 5 (by decide),natRatio 3 1 (by decide),natRatio 8 1 (by decide)]
 amplitudes := [natRatio 5733 1 (by decide),natRatio 2586 1 (by decide),natRatio 2518 1 (by decide),natRatio 1227 1 (by decide),natRatio 799 1 (by decide),natRatio 378 1 (by decide),natRatio 227 1 (by decide)]
 amplitudeWidths := [natRatio 39 1 (by decide),natRatio 23 1 (by decide),natRatio 17 1 (by decide),natRatio 9 1 (by decide),natRatio 5 1 (by decide),natRatio 3 1 (by decide),natRatio 6 1 (by decide)]
 detectedCount := 18
 freezeoutLabel := "approximately 1/6"
 captureLabel := "approximately 1/7"
 heliumLabel := "approximately 0.25"
 allRowsRetained := true
}
def accepted (a : Analysis) : Bool := a.oneInside && a.quarterExcluded && a.deuteriumMinor &&
 a.finiteRecombination && a.completeSeven && a.finiteEighteen && a.angularIntegerRejected &&
 a.freezeoutRetained && a.quarterLabelRetained && a.allRowsRetained

theorem originalIntervals : (exactAnalysis originalTarget).toOption.map (fun a => (a.temperatureInterval,a.heliumInterval)) =
 some ((natRatio 49 50 (by decide),natRatio 517 500 (by decide)),
 (natRatio 489 2000 (by decide),natRatio 2471 10000 (by decide))) := by decide +kernel

theorem originalComparison : (exactAnalysis originalTarget).toOption.map accepted=some true := by decide +kernel

theorem originalTamperedRejected : (exactAnalysis {originalTarget with exponent := natRatio 11 10 (by decide)}).toOption.map Analysis.oneInside=some false := by decide +kernel
end SFT.Physics.ThermalObservationAnalysis
