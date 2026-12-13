import SFT.Physics.AtomicTransition
namespace SFT.Physics.AtomicTransitionEntryWitnesses
open AtomicTransition LeptonIntervals
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def stepCheck : Bool := match transitionSelection with
 | .error _ => false
 | .ok r => r.orbitalStep == 1
def magneticCheck : Bool := match transitionSelection with
 | .error _ => false
 | .ok r => r.magneticOrientations == 2
def electricCheck : Bool := match transitionSelection with
 | .error _ => false
 | .ok r => r.completeSpatialOrientations == 6
def witnesses : List Witness := [⟨"one-step","The elementary transition carries one generated unit.",stepCheck⟩,⟨"magnetic-binary","The Fold fibre supplies two magnetic orientations.",magneticCheck⟩,⟨"electric-cubic","The complete cubic direction support contains six orientations.",electricCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.AtomicTransitionEntryWitnesses
