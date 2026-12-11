import SFT.Materials.OptAbsorptionExtinction
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptAbsorptionExtinctionEntryWitnesses
open OptAbsorptionExtinction
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"extinction","Exact extinction half.",test (extinction 8 2 2 3 1 "sample") (fun x => x.2.2.2.2.2.2.2.1 == 1/2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptAbsorptionExtinctionEntryWitnesses
