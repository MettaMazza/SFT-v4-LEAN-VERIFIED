import SFT.Physics.ConfinementLift
namespace SFT.Physics.ConfinementLiftEntryWitnesses
open ConfinementLift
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

def productsCheck : Bool := match sharpenedQuarkProducts with
 | .error _ => false
 | .ok p => match confinementLift with
   | .error _ => false
   | .ok r => p.down == LeptonIntervals.normalize 3 1454 (by decide) && p.up == LeptonIntervals.normalize 3 13118 (by decide) && r.lightestCarrierLift == 2
def witnesses : List Witness := [⟨"products","Both sharpened products and the lift close exactly.",productsCheck⟩]
theorem productsCheckPassed : productsCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.ConfinementLiftEntryWitnesses
