import SFT.Materials.SoftGranular
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftGranularEntryWitnesses
open SoftGranular
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"granular","chains",test (granular 5 7 [2,3] "dense") (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftGranularEntryWitnesses
