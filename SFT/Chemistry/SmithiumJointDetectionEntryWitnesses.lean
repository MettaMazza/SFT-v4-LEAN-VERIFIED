import SFT.Chemistry.SmithiumJointDetection
namespace SFT.Chemistry.SmithiumJointDetectionEntryWitnesses
open SmithiumJointDetection
structure Witness where
 name : String
 statement : String
 passed : Bool
def fiveRecordsCheck : Bool := jointDetectionRecord.requiredRecords.length == 5
def scopeCheck : Bool := jointDetectionRecord.protocolScope == "complete-SFT-identification-record-not-an-IUPAC-minimum-rule"
def standingCheck : Bool := jointDetectionRecord.currentStatus == "standing-unobserved-prediction"
def witnesses : List Witness := [⟨"five-records","All five identification classes are retained.",fiveRecordsCheck⟩,⟨"scope","The protocol is not misrepresented as an IUPAC minimum.",scopeCheck⟩,⟨"standing","The prediction remains explicitly unobserved.",standingCheck⟩]
theorem fiveRecordsCheckPassed : fiveRecordsCheck = true := rfl
theorem scopeCheckPassed : scopeCheck = true := rfl
theorem standingCheckPassed : standingCheck = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SmithiumJointDetectionEntryWitnesses
