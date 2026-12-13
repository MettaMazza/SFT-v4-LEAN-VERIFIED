import SFT.Physics.VacuumCompleteLedger
namespace SFT.Physics.VacuumCompleteLedgerEntryWitnesses
open VacuumCompleteLedger VacuumLocalDrive
open SFT.Foundation.ExactPartCarrier (asFraction)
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

def originalLedger := completeDriveResponseLedger (.fraction (asFraction third)) (.fraction (asFraction quarter))
def closedCheck : Bool := match originalLedger with
 | .error _ => false
 | .ok l => l.closed
def recordsCheck : Bool := match originalLedger with
 | .error _ => false
 | .ok l => l.information.length==6
def transfersCheck : Bool := match originalLedger with
 | .error _ => false
 | .ok l => l.outwardTransfer.numerator==1 && l.outwardTransfer.denominator==12 && l.restorationTransfer.numerator==1 && l.restorationTransfer.denominator==12
def witnesses : List Witness := [⟨"closed","The historical one-third/one-quarter probe restores both paired carriers.",closedCheck⟩,⟨"six-records","The complete information ledger contains exactly six named stages.",recordsCheck⟩,⟨"equal-transfers","Outward and restoration carriers are the same exact one-twelfth.",transfersCheck⟩]
theorem closedPassed : closedCheck=true := rfl
theorem recordsPassed : recordsCheck=true := rfl
theorem transfersPassed : transfersCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.VacuumCompleteLedgerEntryWitnesses
