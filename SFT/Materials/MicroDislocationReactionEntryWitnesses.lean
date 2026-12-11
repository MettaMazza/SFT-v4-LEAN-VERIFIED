import SFT.Materials.MicroDislocationReaction
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroDislocationReactionEntryWitnesses
open MicroDislocationReaction
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"opposed-reaction","Three forward units and one opposed unit retain two forward units without a negative scalar.",test (reaction [("forward",3),("opposed",1)]) (fun x => x.result == ("forward",some 2))⟩,⟨"modes","Climb and cross-slip preserve line identity while retaining their distinct plane relations.",test (modes "line-a" "plane-one" "plane-two" "vacancy-a") (·.reconstruct)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroDislocationReactionEntryWitnesses
