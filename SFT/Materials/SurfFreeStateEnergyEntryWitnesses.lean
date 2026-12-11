import SFT.Materials.SurfFreeStateEnergy
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SurfFreeStateEnergyEntryWitnesses
open SurfFreeStateEnergy
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SurfLedgerLaws
def witnesses : List Witness := [⟨"surface","distinct support",test (freeState 3 2 ["free","bound"] "held") (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SurfFreeStateEnergyEntryWitnesses
