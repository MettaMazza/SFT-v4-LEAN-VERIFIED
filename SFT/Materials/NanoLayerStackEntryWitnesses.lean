import SFT.Materials.NanoLayerStack
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoLayerStackEntryWitnesses
open NanoLayerStack
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"stack","ordered adjacency",test (stack ["a","b","c"] ["ab","bc"] ["aligned","twisted"]) (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoLayerStackEntryWitnesses
