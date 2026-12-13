import SFT.Physics.StaticFoldClock
namespace SFT.Physics.StaticFoldClockEntryWitnesses
open StaticFoldClock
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

def same (a b : Rat) : Bool := !a.blt b && !b.blt a
def covarianceCheck : Bool := match staticClock (.fraction ⟨1,8,by decide,by decide⟩) with
 | .error _ => false
 | .ok .horizon => false
 | .ok (.accessible _ folded) => same folded ⟨3,4,by decide,by decide⟩
def rateCheck : Bool := match exactClockRate with
 | .error _ => false
 | .ok rate => same rate ⟨3,4,by decide,by decide⟩
def horizonCheck : Bool := match staticClock (.fraction ⟨1,1,by decide,by decide⟩) with
 | .error _ => false
 | .ok .horizon => true
 | .ok (.accessible _ _) => false
def witnesses : List Witness := [⟨"covariance","The one-eighth well commutes with the Fold.",covarianceCheck⟩,⟨"rate","Seven-sixteenths well gives three-quarter rate.",rateCheck⟩,⟨"horizon","Complete well depth closes the local clock record.",horizonCheck⟩]
theorem covarianceCheckPassed : covarianceCheck=true := by unfold covarianceCheck;rw [originalCovariance];rfl
theorem rateCheckPassed : rateCheck=true := by unfold rateCheck;rw [originalRate];rfl
theorem horizonCheckPassed : horizonCheck=true := by unfold horizonCheck;rw [originalHorizon]
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (covarianceCheck && rateCheck && horizonCheck && true)=true
 rw [covarianceCheckPassed,rateCheckPassed,horizonCheckPassed]
 rfl
end SFT.Physics.StaticFoldClockEntryWitnesses
