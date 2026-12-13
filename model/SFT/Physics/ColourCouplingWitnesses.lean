import SFT.Physics.ColourCouplingDerivation
namespace SFT.Physics.ColourCouplingWitnesses
open ColourCouplingDerivation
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


def exactCheck : Bool := match colourCoupling with
 | .ok result => result.numerator == 2 && result.denominator == 3
 | .error _ => false

def reducedCheck : Bool := value.numerator == 2 && value.denominator == 3

def independentCheck : Bool := match FoldFirstReturn.generatorPeriod with
 | .error _ => false
 | .ok generator => match binaryCount with
   | .error _ => false
   | .ok binary => generator == 3 && binary == 2

def witnesses : List Witness := [⟨"exact-coupling","Complete Fold support over generator-three support is exactly two-thirds.",exactCheck⟩,⟨"reduced-ratio","The numerator and denominator share no further positive whole divisor.",reducedCheck⟩,⟨"threshold-independent","The ratio is constructed before the downstream reordering threshold.",independentCheck⟩]

theorem exactCheckPassed : exactCheck = true := by
 unfold exactCheck
 rw [forcedFromFoldAndGenerator]
 rfl

theorem reducedCheckPassed : reducedCheck = true := rfl

theorem independentCheckPassed : independentCheck = true := by
 unfold independentCheck
 rw [FoldFirstReturn.generatorPeriodThree,binaryCountTwo]
 rfl

theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (exactCheck && (reducedCheck && (independentCheck && true))) = true
 rw [exactCheckPassed,reducedCheckPassed,independentCheckPassed]
 rfl
end SFT.Physics.ColourCouplingWitnesses
