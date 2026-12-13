import SFT.SocialCollectiveSystems.DissipativeCycle
namespace SFT.SocialCollectiveSystems.DissipativeCycleEntryWitnesses
open SFT.Foundation.FoldDynamics SFT.Foundation.ExactOperations DissipativeCycle
def cycleCheck : Bool := (foldPart third).numerator==2 && (foldPart third).denominator==3 && (foldPart twoThirds).numerator==1 && (foldPart twoThirds).denominator==3
def balanceCheck : Bool := partition.numerator==partition.denominator && balance.numerator==1 && balance.denominator==2 && !reachesOne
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

def witnesses : List Witness := [⟨"cycle","States alternate.",cycleCheck⟩,⟨"balance","States complete One and balance at half-One.",balanceCheck⟩]
theorem cycleCheckPassed : cycleCheck=true := rfl
theorem balanceCheckPassed : balanceCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.SocialCollectiveSystems.DissipativeCycleEntryWitnesses
