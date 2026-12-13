import SFT.Host.Canonical
namespace SFT.Physics.SpinCondensationAnalysis
open SFT.Host.Canonical
set_option genInjectivity false in
structure Target where
 becCenter : Int
 becUncertainty : Int
 becDenominator : Int
 correction : Int
 spinStates : Int
 collisionFactor : Int
 forced : Int
 spinCenter : Int
 spinUncertainty : Int
 finite : Bool
 ground : Bool
 cooling : Bool
 transition : Bool
 pauli : Bool
 oneTurn : Bool
 twoTurns : Bool
 allRows : Bool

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


-- Exact original integer analysis; flags retain Python singleton-Boolean tests.
def exactAnalysis (t : Target) : Value :=
 let b := (t.becCenter-t.becUncertainty,t.becCenter+t.becUncertainty)
 let s := (t.spinCenter-t.spinUncertainty,t.spinCenter+t.spinUncertainty)
 let positive := [b.1,b.2,t.becUncertainty,t.becDenominator,t.correction,t.spinStates,t.collisionFactor,t.forced,t.spinUncertainty,s.1,s.2].all (fun x => @decide (0<x) (Int.decLt 0 x))
 .object [
 ("positive_exact_carriers",.boolean positive),
 ("bec_interval",.array [.integer b.1,.integer b.2]),
 ("spinor_interval",.array [.integer s.1,.integer s.2]),
 ("bec_interval_ordered",.boolean (decide (b.1≤b.2) && decide (b.2<t.becDenominator+1))),
 ("bec_finite_population",.boolean t.finite),
 ("bec_ground_measured",.boolean t.ground),
 ("bec_cooling_direction",.boolean t.cooling),
 ("bec_transition_observed",.boolean t.transition),
 ("pauli_observed",.boolean t.pauli),
 ("pauli_two_spin_states",.boolean (decide (t.spinStates=2))),
 ("pauli_reported_factor_retained",.boolean (decide (t.collisionFactor=2))),
 ("spinor_interval_contains_forced_return",.boolean (decide (s.1≤t.forced) && decide (t.forced≤s.2))),
 ("spinor_one_turn_changes",.boolean t.oneTurn),
 ("spinor_two_turns_restore",.boolean t.twoTurns),
 ("all_rows_retained",.boolean t.allRows)]
def registeredTarget : Target := ⟨94,5,100,3,2,2,720,704,38,true,true,true,true,true,true,true,true⟩
theorem originalBECInterval : (registeredTarget.becCenter-registeredTarget.becUncertainty,registeredTarget.becCenter+registeredTarget.becUncertainty)=(89,99) := rfl
theorem originalSpinInterval : (registeredTarget.spinCenter-registeredTarget.spinUncertainty,registeredTarget.spinCenter+registeredTarget.spinUncertainty)=(666,742) := rfl
theorem originalTwoTurnsContained : (decide ((666:Int)≤registeredTarget.forced) && decide (registeredTarget.forced≤742))=true := rfl
theorem originalTamperedSpinorRejected : (decide ((600:Int)-registeredTarget.spinUncertainty≤registeredTarget.forced) && decide (registeredTarget.forced≤600+registeredTarget.spinUncertainty))=false := rfl
theorem originalCompleteTargetAnalysis : exactAnalysis registeredTarget = .object [("positive_exact_carriers",.boolean true),("bec_interval",.array [.integer (89),.integer (99)]),("spinor_interval",.array [.integer (666),.integer (742)]),("bec_interval_ordered",.boolean true),("bec_finite_population",.boolean true),("bec_ground_measured",.boolean true),("bec_cooling_direction",.boolean true),("bec_transition_observed",.boolean true),("pauli_observed",.boolean true),("pauli_two_spin_states",.boolean true),("pauli_reported_factor_retained",.boolean true),("spinor_interval_contains_forced_return",.boolean true),("spinor_one_turn_changes",.boolean true),("spinor_two_turns_restore",.boolean true),("all_rows_retained",.boolean true)] := rfl
end SFT.Physics.SpinCondensationAnalysis
