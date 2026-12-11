import SFT.Materials.ExtCryogenicResponse
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ExtCryogenicResponseEntryWitnesses
open ExtCryogenicResponse
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ExtLedgerLaws
def witnesses : List Witness := [⟨"cryogenic","descent",test (cryogenic "s" [2,1] ["a","b"] [["a","b"]] "m" "u") (fun x => x.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ExtCryogenicResponseEntryWitnesses
