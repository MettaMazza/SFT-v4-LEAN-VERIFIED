import SFT.Materials.PhaseComponentHandoff
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseComponentHandoffEntryWitnesses
open PhaseComponentHandoff
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"equal-handoff","Two distinct phases with the same component tokens satisfy coexistence handoff.",test (handoff [("alpha",[("x",2),("y",3)]),("beta",[("x",2),("y",3)])]) (·.equal)⟩,⟨"distinct-phases","Phase identities remain held after component comparison.",test (handoff [("alpha",[("x",2)]),("beta",[("x",2)])]) (·.retained)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseComponentHandoffEntryWitnesses
