import SFT.Materials.ExtCombined
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ExtCombinedEntryWitnesses
open ExtCombined
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ExtLedgerLaws
def witnesses : List Witness := [⟨"combined","joint",test (combined "s" ["heat","force"] [[1,1],[2,2]] ["a","b"] [["a","b"]] "m" "u") (fun x => x.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ExtCombinedEntryWitnesses
