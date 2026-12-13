import SFT.Physics.VacuumPolarization
namespace SFT.Physics.VacuumPolarizationWitnesses
open VacuumPolarization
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

def exactCheck : Bool := match support with | .error _ => false | .ok p => p.1.numerator == 1 && p.1.denominator == 2
theorem exactCheckPassed : exactCheck = true := rfl
def reducedCheck : Bool := match support with | .error _ => false | .ok p => p.2.numerator == 1 && p.2.denominator == 1
theorem reducedCheckPassed : reducedCheck = true := rfl
def independentCheck : Bool := match support with | .error _ => false | .ok p => p.1.numerator * p.2.denominator < p.2.numerator * p.1.denominator
theorem independentCheckPassed : independentCheck = true := rfl
def witnesses : List Witness := [⟨"screened","The screened carrier is the exact vacuum floor.",exactCheck⟩,⟨"exposed","One Fold exposure returns complete bare support.",reducedCheck⟩,⟨"direction","Exposed support is strictly greater than screened support.",independentCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Physics.VacuumPolarizationWitnesses
