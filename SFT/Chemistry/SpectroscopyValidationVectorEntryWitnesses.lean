import SFT.Chemistry.SpectroscopyValidationVector
namespace SFT.Chemistry.SpectroscopyValidationVectorEntryWitnesses
open SpectroscopyValidationVector
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"count","All 26 registered members are present.",countCheck⟩,⟨"unique","No member identity is duplicated.",uniqueCheck⟩,⟨"value-free","The dependency registry contains no target content.",valueFreeCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.Chemistry.SpectroscopyValidationVectorEntryWitnesses
