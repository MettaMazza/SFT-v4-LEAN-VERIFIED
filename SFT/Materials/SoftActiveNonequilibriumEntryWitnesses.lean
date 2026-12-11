import SFT.Materials.SoftActiveNonequilibrium
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftActiveNonequilibriumEntryWitnesses
open SoftActiveNonequilibrium
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"active","history",test (active 5 3 2 4 ["input","motion","terminal"]) (fun x => x.2.2.2.2.2.1 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftActiveNonequilibriumEntryWitnesses
