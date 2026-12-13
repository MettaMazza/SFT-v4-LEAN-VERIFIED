import SFT.Physics.VacuumInertia
namespace SFT.Physics.VacuumInertiaWitnesses
open SFT.Foundation ExactOperations HalfOneDerivation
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

def exchangeCheck : Bool := match VacuumInertia.exchange with
 | .ok q => q.numerator==1 && q.denominator==1
 | .error _ => false
def jointReturnCheck : Bool := match ElectroweakMixing.halfOne with
 | .error _ => false
 | .ok coupling => match VacuumSpectrum.vacuumFloor with
   | .error _ => false
   | .ok displacement =>
    let a := foldPart coupling
    let b := foldPart displacement
    a.numerator==a.denominator && b.numerator==b.denominator
def witnesses : List Witness := [⟨"exchange","The exact vacuum/inertia exchange closes at the One.",exchangeCheck⟩,⟨"joint-return","Both carriers complete in the same single Fold.",jointReturnCheck⟩]
theorem exchangeCheckPassed : exchangeCheck=true := by
 unfold exchangeCheck
 rw [VacuumInertia.sourceAssembly]
 rfl
theorem jointReturnCheckPassed : jointReturnCheck=true := by
 unfold jointReturnCheck
 rw [ElectroweakMixing.nativeHalf,VacuumSpectrum.forcedVacuumFloor]
 rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (exchangeCheck && jointReturnCheck && true)=true
 rw [exchangeCheckPassed,jointReturnCheckPassed]
 rfl
end SFT.Physics.VacuumInertiaWitnesses
