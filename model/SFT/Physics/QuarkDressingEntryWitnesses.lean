import SFT.Physics.QuarkDressing
namespace SFT.Physics.QuarkDressingEntryWitnesses
open QuarkDressing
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

def factorsCheck : Bool := match quarkDressingFactors with
 | .error _ => false
 | .ok f => (SFT.Foundation.ExactPartCarrier.asFraction SFT.Foundation.ExactOperations.one).blt f.centralDownLift && SFT.Physics.LeptonIntervals.zero.blt f.upperUpRetention && f.upperUpRetention.blt (SFT.Foundation.ExactPartCarrier.asFraction SFT.Foundation.ExactOperations.one)
def witnesses : List Witness := [⟨"factors","Both dressing factors are strict positive exact parts or lifts.",factorsCheck⟩]
theorem factorsCheckPassed : factorsCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.QuarkDressingEntryWitnesses
