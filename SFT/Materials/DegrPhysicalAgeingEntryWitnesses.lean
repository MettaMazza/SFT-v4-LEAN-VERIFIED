import SFT.Materials.DegrPhysicalAgeing
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrPhysicalAgeingEntryWitnesses
open DegrPhysicalAgeing
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"ageing","drift",test (ageing 2 3 "modulus" ["initial","later"] "increase") (fun x => x.2.2.2.2.2.1 == 3/2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrPhysicalAgeingEntryWitnesses
