import SFT.Physics.VacuumCovariation
namespace SFT.Physics.VacuumCovariationEntryWitnesses
open VacuumCovariation VacuumLocalDrive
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

def changesCheck : Bool := match record third quarter with
 | .error _ => false
 | .ok d => d.vacuumChange.numerator==1 && d.vacuumChange.denominator==12 && d.inertiaChange.numerator==1 && d.inertiaChange.denominator==12
def initialCheck : Bool := match record twoFifths fifth with
 | .error _ => false
 | .ok d => d.initialRatio.numerator==1 && d.initialRatio.denominator==1
def drivenCheck : Bool := match record twoFifths fifth with
 | .error _ => false
 | .ok d => d.drivenRatio.numerator==1 && d.drivenRatio.denominator==1
def witnesses : List Witness := [⟨"historical-probe","One-third to one-quarter changes both carriers by one-twelfth.",changesCheck⟩,⟨"initial-unity","The initial exchange ratio remains the One.",initialCheck⟩,⟨"driven-unity","The driven exchange ratio remains the One.",drivenCheck⟩]
theorem changesPassed : changesCheck=true := rfl
theorem initialPassed : initialCheck=true := rfl
theorem drivenPassed : drivenCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.VacuumCovariationEntryWitnesses
