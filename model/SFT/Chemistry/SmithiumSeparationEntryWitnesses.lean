import SFT.Chemistry.SmithiumSeparation
namespace SFT.Chemistry.SmithiumSeparationEntryWitnesses
open SmithiumSeparation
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

def pairCountCheck : Bool := separationDistinctionRecord.pairwiseCount == 21
def firstPairCheck : Bool := separationDistinctionRecord.pairwiseStateDistinctions.head? == some (2,3)
def lastPairCheck : Bool := separationDistinctionRecord.pairwiseStateDistinctions.getLast? == some (7,8)
def witnesses : List Witness := [⟨"pair-count","Seven states generate twenty-one pairs.",pairCountCheck⟩,⟨"first-pair","The first state distinction is +2 versus +3.",firstPairCheck⟩,⟨"last-pair","The terminal state distinction is +7 versus +8.",lastPairCheck⟩]
theorem pairCountCheckPassed : pairCountCheck = true := rfl
theorem firstPairCheckPassed : firstPairCheck = true := rfl
theorem lastPairCheckPassed : lastPairCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumSeparationEntryWitnesses
