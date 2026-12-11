import SFT.Materials.SoftGelNetwork
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftGelNetworkEntryWitnesses
open SoftGelNetwork
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"gel","network",test (gel 4 5 ["left","right"] "elastic") (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftGelNetworkEntryWitnesses
