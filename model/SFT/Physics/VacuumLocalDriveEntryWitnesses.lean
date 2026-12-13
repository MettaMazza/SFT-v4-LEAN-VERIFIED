import SFT.Physics.VacuumLocalDrive
namespace SFT.Physics.VacuumLocalDriveEntryWitnesses
open VacuumLocalDrive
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

def transferCheck : Bool := match drive third quarter with
 | .error _ => false
 | .ok d => d.transferred.numerator==1 && d.transferred.denominator==12
def traceCheck : Bool := (phaseTrace third 2).map (fun p => (p.numerator,p.denominator))==[(2,3),(1,3)]
def reconstructionCheck : Bool := match drive twoFifths fifth with
 | .error _ => false
 | .ok d => d.reconstructed.numerator==2 && d.reconstructed.denominator==5
def witnesses : List Witness := [⟨"drive-third-to-quarter","The historical one-third to one-quarter probe retains exact transfer one-twelfth.",transferCheck⟩,⟨"live-third","The one-third mode returns exactly after two Fold acts.",traceCheck⟩,⟨"reconstruction","A distinct positive drive record reconstructs its source.",reconstructionCheck⟩]
theorem transferPassed : transferCheck=true := rfl
theorem tracePassed : traceCheck=true := rfl
theorem reconstructionPassed : reconstructionCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.VacuumLocalDriveEntryWitnesses
