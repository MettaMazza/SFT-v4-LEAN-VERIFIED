import SFT.EngineeringTranslation.VacuumInertiaProtocol
namespace SFT.EngineeringTranslation.VacuumInertiaProtocolEntryWitnesses
open VacuumInertiaProtocol
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"fields","All paired and confound channels are present.",fieldsCheck⟩,⟨"controls","Reversal, dummy and reference controls are distinct.",controlsCheck⟩,⟨"status","No prototype or response is fabricated.",statusCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.EngineeringTranslation.VacuumInertiaProtocolEntryWitnesses
