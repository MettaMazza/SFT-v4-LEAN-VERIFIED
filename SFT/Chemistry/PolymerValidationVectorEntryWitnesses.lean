import SFT.Chemistry.PolymerValidationVector
namespace SFT.Chemistry.PolymerValidationVectorEntryWitnesses
open PolymerValidationVector
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"count","All 15 registered members are present.",countCheck⟩,⟨"unique","No member identity is duplicated.",uniqueCheck⟩,⟨"value-free","The dependency registry contains no target content.",valueFreeCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.PolymerValidationVectorEntryWitnesses
