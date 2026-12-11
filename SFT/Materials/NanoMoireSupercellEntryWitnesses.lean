import SFT.Materials.NanoMoireSupercell
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoMoireSupercellEntryWitnesses
open NanoMoireSupercell
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"moire","least recurrence",test (moire 2 3 "layer-a" "layer-b" "twisted") (fun x => x.2.2.2.2.2.1 == 6)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoMoireSupercellEntryWitnesses
