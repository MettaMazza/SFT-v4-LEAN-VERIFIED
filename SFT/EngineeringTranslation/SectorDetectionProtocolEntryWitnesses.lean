import SFT.EngineeringTranslation.SectorDetectionProtocol
namespace SFT.EngineeringTranslation.SectorDetectionProtocolEntryWitnesses
open SectorDetectionProtocol
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [⟨"sector-five","The p=5 signature is reconstructed exactly.",fiveCheck⟩,⟨"sector-seven","The p=7 signature is reconstructed exactly.",sevenCheck⟩,⟨"blind","Unblinding before freeze is a mandatory halt.",blindCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.EngineeringTranslation.SectorDetectionProtocolEntryWitnesses
