import SFT.Materials.MatValidMechanical
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MatValidMechanicalEntryWitnesses
open MatValidMechanical
structure Witness where
 name : String
 statement : String
 passed : Bool

def witnesses : List Witness := [⟨"count","All 14 registered members are present.",members.length == registeredCount⟩,⟨"unique","No member identity is duplicated.",members.eraseDups.length == members.length⟩,⟨"value-free","The dependency registry contains no target content.",!targetContentPresent⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MatValidMechanicalEntryWitnesses
