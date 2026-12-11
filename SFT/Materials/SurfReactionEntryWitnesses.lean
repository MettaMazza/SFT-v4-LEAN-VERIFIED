import SFT.Materials.SurfReaction
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SurfReactionEntryWitnesses
open SurfReaction
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SurfLedgerLaws
def witnesses : List Witness := [⟨"reaction","handoff",test (reaction 3 ["a"] ["b"] "catalyst" "catalyst" ["adsorb","transform","desorb"]) (fun x => x.2.2.2.2.2.2.1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SurfReactionEntryWitnesses
