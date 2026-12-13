import SFT.Chemistry.SmithiumJointDetection
namespace SFT.Chemistry.SmithiumJointDetectionEntryWitnesses
open SmithiumJointDetection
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

def fiveRecordsCheck : Bool := jointDetectionRecord.requiredRecords.length == 5
def scopeCheck : Bool := jointDetectionRecord.protocolScope == "complete-SFT-identification-record-not-an-IUPAC-minimum-rule"
def standingCheck : Bool := jointDetectionRecord.currentStatus == "standing-unobserved-prediction"
def witnesses : List Witness := [⟨"five-records","All five identification classes are retained.",fiveRecordsCheck⟩,⟨"scope","The protocol is not misrepresented as an IUPAC minimum.",scopeCheck⟩,⟨"standing","The prediction remains explicitly unobserved.",standingCheck⟩]
theorem fiveRecordsCheckPassed : fiveRecordsCheck = true := rfl
theorem scopeCheckPassed : scopeCheck = true := rfl
theorem standingCheckPassed : standingCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumJointDetectionEntryWitnesses
