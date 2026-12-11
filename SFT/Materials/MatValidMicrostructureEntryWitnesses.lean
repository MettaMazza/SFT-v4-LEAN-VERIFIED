import SFT.Materials.MatValidMicrostructure
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MatValidMicrostructureEntryWitnesses
open MatValidMicrostructure
structure Witness where
 name : String
 statement : String
 passed : Bool

def witnesses : List Witness := [⟨"count","All 9 registered members are present.",members.length == registeredCount⟩,⟨"unique","No member identity is duplicated.",members.eraseDups.length == members.length⟩,⟨"value-free","The dependency registry contains no target content.",!targetContentPresent⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MatValidMicrostructureEntryWitnesses
