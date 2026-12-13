import SFT.Physics.VacuumCompleteLedger
namespace SFT.Physics.VacuumFamilyObservationWitnesses
open SFT.Foundation.ExactPartCarrier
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

def driveCheck : Bool := match localResonantDrive (.fraction (asFraction third)) (.fraction (asFraction quarter)) with
 | .error _ => false
 | .ok row => row.transferred.numerator==1 && row.transferred.denominator==12
def covariationCheck : Bool := match VacuumCovariation.covariationRecord (.fraction (asFraction third)) (.fraction (asFraction quarter)) with
 | .error _ => false
 | .ok row => row.vacuumChange.numerator==1 && row.vacuumChange.denominator==12 && row.inertiaChange.numerator==1 && row.inertiaChange.denominator==12
def floorCheck : Bool := match VacuumPositiveFloor.finiteDepthFloor (.integer 3) with
 | .error _ => false
 | .ok q => q.numerator==1 && q.denominator==16
def ledgerCheck : Bool := match VacuumCompleteLedger.completeDriveResponseLedger (.fraction (asFraction third)) (.fraction (asFraction quarter)) with
 | .error _ => false
 | .ok row => row.closed
def witnesses : List Witness := [⟨"drive","The historical one-third to one-quarter probe retains exact transfer one-twelfth.",driveCheck⟩,⟨"covariation","Both unity-related carriers change by the same exact one-twelfth.",covariationCheck⟩,⟨"floor","Depth three retains the exact positive one-sixteenth carrier.",floorCheck⟩,⟨"ledger","The complete drive-response-restoration trace closes without erasing the event.",ledgerCheck⟩]
theorem drivePassed : driveCheck=true := rfl
theorem covariationPassed : covariationCheck=true := rfl
theorem floorPassed : floorCheck=true := rfl
theorem ledgerPassed : ledgerCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.VacuumFamilyObservationWitnesses
