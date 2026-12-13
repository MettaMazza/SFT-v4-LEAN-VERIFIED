import SFT.Physics.ThermalMeasuredAnalysis
namespace SFT.Physics.ParticleModeObservationAnalysis
open LeptonIntervals VacuumLedgerProofs SFT.Host.Canonical
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Target where
 forced : Int
 fitCenter : Int
 fitWidth : Int
 fitDenominator : Int
 directCenter : Int
 directWidth : Int
 directDenominator : Int
 electronMass : Rat
 muonMass : Rat
 tauMass : Rat
 electronWidth : Rat
 muonWidth : Rat
 tauWidth : Rat
 electronLifeYears : Rat
 muonLife : Rat
 muonLifeWidth : Rat
 tauLife : Rat
 tauLifeWidth : Rat
 massOrder : List String
 lifetimeOrder : List String
 fitModelDependent : Bool
 directUnadjusted : Bool
 directDidNotSelect : Bool
 leptonRatios : Bool
 quarkSD : Bool
 quarkBS : Bool
 topCharmBoundary : Bool
 ckm : Bool
 neutrinoMixing : Bool
 neutrinoSum : Bool
 neutrinoOrdering : Bool
 heavyLimit : Rat
 stableLimit : Rat
 allRows : Bool

theorem Target.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 y21 y22 y23 y24 y25 y26 y27 y28 y29 y30 y31 y32 y33} (h : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 y21 y22 y23 y24 y25 y26 y27 y28 y29 y30 y31 y32 y33) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 ∧ x18 = y18 ∧ x19 = y19 ∧ x20 = y20 ∧ x21 = y21 ∧ x22 = y22 ∧ x23 = y23 ∧ x24 = y24 ∧ x25 = y25 ∧ x26 = y26 ∧ x27 = y27 ∧ x28 = y28 ∧ x29 = y29 ∧ x30 = y30 ∧ x31 = y31 ∧ x32 = y32 ∧ x33 = y33 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 y21 y22 y23 y24 y25 y26 y27 y28 y29 y30 y31 y32 y33} : Target.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 = Target.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 y21 y22 y23 y24 y25 y26 y27 y28 y29 y30 y31 y32 y33 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 ∧ x18 = y18 ∧ x19 = y19 ∧ x20 = y20 ∧ x21 = y21 ∧ x22 = y22 ∧ x23 = y23 ∧ x24 = y24 ∧ x25 = y25 ∧ x26 = y26 ∧ x27 = y27 ∧ x28 = y28 ∧ x29 = y29 ∧ x30 = y30 ∧ x31 = y31 ∧ x32 = y32 ∧ x33 = y33 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30, h31, h32, h33⟩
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
    cases h18
    cases h19
    cases h20
    cases h21
    cases h22
    cases h23
    cases h24
    cases h25
    cases h26
    cases h27
    cases h28
    cases h29
    cases h30
    cases h31
    cases h32
    cases h33
    rfl

def exactAnalysis (t : Target) : Value := Id.run do
 let fit := (t.fitCenter-t.fitWidth,t.fitCenter+t.fitWidth)
 let direct := (t.directCenter-t.directWidth,t.directCenter+t.directWidth)
 let displacement := (t.forced*t.directDenominator-t.directCenter,t.directWidth)
 let electronLife := multiply t.electronLifeYears (wholeRatio 31536000)
 let positiveInts := [fit.1,fit.2,direct.1,direct.2,displacement.1,displacement.2].all (fun x=>decide (0<x))
 let positiveRats := [t.electronMass,t.muonMass,t.tauMass,t.electronWidth,t.muonWidth,t.tauWidth,electronLife,t.muonLife,t.muonLifeWidth,t.tauLife,t.tauLifeWidth].all (fun x=>zero.blt x)
 let pair := fun (x : Int × Int) => Value.array [.integer x.1,.integer x.2]
 return .object [
 ("positive_exact_carriers",.boolean (positiveInts && positiveRats)),
 ("fit_interval",pair fit),("direct_interval",pair direct),
 ("direct_standard_uncertainty_displacement",pair displacement),
 ("fit_contains_three",.boolean (decide (fit.1≤t.forced*t.fitDenominator) && decide (t.forced*t.fitDenominator≤fit.2))),
 ("direct_row_exactly_eight_fifths_from_three",.boolean (@decide (displacement.1=8) (Int.decEq displacement.1 8) && @decide (displacement.2=5) (Int.decEq displacement.2 5))),
 ("measurement_boundaries_retained",.boolean (t.fitModelDependent && t.directUnadjusted && t.directDidNotSelect)),
 ("charged_lepton_mass_intervals_strictly_ordered",.boolean ((add t.electronMass t.electronWidth).blt (subtract t.muonMass t.muonWidth) && (subtract t.muonMass t.muonWidth).blt (subtract t.tauMass t.tauWidth))),
 ("charged_lepton_lifetimes_reverse_order",.boolean ((add t.muonLife t.muonLifeWidth).blt electronLife && (add t.tauLife t.tauLifeWidth).blt (add t.muonLife t.muonLifeWidth))),
 ("declared_mass_order_retained",.boolean (t.massOrder==["electron","muon","tau"])),
 ("declared_lifetime_order_retained",.boolean (t.lifetimeOrder==["electron","muon","tau"])),
 ("terminal_lepton_ratios_pass",.boolean t.leptonRatios),
 ("available_quark_ratios_pass",.boolean (t.quarkSD && t.quarkBS)),
 ("top_charm_boundary_retained",.boolean t.topCharmBoundary),
 ("terminal_ckm_vector_pass",.boolean t.ckm),
 ("positive_neutrino_vector_pass",.boolean (t.neutrinoMixing && t.neutrinoSum)),
 ("ordering_boundary_retained",.boolean t.neutrinoOrdering),
 ("heavy_lepton_search_limits_positive",.boolean (zero.blt t.heavyLimit && zero.blt t.stableLimit)),
 ("all_rows_retained",.boolean t.allRows)]
#print axioms exactAnalysis
end SFT.Physics.ParticleModeObservationAnalysis
