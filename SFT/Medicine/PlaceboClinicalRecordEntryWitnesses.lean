import SFT.Medicine.PlaceboClinicalRecord
namespace SFT.Medicine.PlaceboClinicalRecordEntryWitnesses
open PlaceboClinicalRecord
def eightCheck : Bool := fields.length==8 && distinctFields fields
def pairsCheck : Bool := pairs.length==28
def objectiveCheck : Bool := !reportOnlyIsObjective
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"eight","Eight clinical fields remain distinct.",eightCheck⟩,⟨"pairs","Every field pair is distinguished.",pairsCheck⟩,⟨"objective","Report alone is not objective physiology.",objectiveCheck⟩]
theorem eightCheckPassed : eightCheck=true := rfl
theorem pairsCheckPassed : pairsCheck=true := rfl
theorem objectiveCheckPassed : objectiveCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Medicine.PlaceboClinicalRecordEntryWitnesses
