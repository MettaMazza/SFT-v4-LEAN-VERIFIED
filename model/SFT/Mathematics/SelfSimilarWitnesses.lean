import SFT.Mathematics.SelfSimilarConvergence
namespace SFT.Mathematics.SelfSimilarWitnesses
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

def check0 : Bool := SelfSimilarConvergence.originalLocalWitness
theorem check0Passed : check0 = true := SelfSimilarConvergence.originalLocalWitnessPassed
def check1 : Bool := SelfSimilarConvergence.originalSupportWitness
theorem check1Passed : check1 = true := SelfSimilarConvergence.originalSupportWitnessPassed
def check2 : Bool := SelfSimilarConvergence.originalExponentWitness
theorem check2Passed : check2 = true := SelfSimilarConvergence.originalExponentWitnessPassed
def check3 : Bool := SelfSimilarConvergence.originalGapWitness
theorem check3Passed : check3 = true := SelfSimilarConvergence.originalGapWitnessPassed
def check4 : Bool := SelfSimilarConvergence.originalBracketWitness
theorem check4Passed : check4 = true := SelfSimilarConvergence.originalBracketWitnessPassed
def witnesses : List Witness := [⟨"chaotic-rate","The separation two-of-thirty-five advances to four-of-thirty-five before cast.",check0⟩,⟨"support","Ternary support has three, nine and twenty-seven states at depths one, two and three.",check1⟩,⟨"unit-power","Only exponent One among whole exponents One through four gives exact halving when rank doubles.",check2⟩,⟨"gap-formula","The exact gap formula is positive and strictly decreases through depth fourteen.",check3⟩,⟨"finite-bracket","The first eleven exact gap terms sum below eleven-of-sixty.",check4⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Mathematics.SelfSimilarWitnesses
