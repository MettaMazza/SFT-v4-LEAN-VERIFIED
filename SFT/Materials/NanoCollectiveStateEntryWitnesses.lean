import SFT.Materials.NanoCollectiveState
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoCollectiveStateEntryWitnesses
open NanoCollectiveState
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"collective","joint state",test (collective 3 ["a","b","a"] "correlated" "nontrivial" [["a","b"],["b","c"]]) (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoCollectiveStateEntryWitnesses
