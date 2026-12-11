import SFT.Materials.ExtShock
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ExtShockEntryWitnesses
open ExtShock
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ExtLedgerLaws
def witnesses : List Witness := [⟨"shock","path",test (shock "s" [1,2] ["a","b"] [["a","b"]] ["load","impact"] "m" "u") (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ExtShockEntryWitnesses
