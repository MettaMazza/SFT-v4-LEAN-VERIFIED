import SFT.Materials.OptBirefringence
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptBirefringenceEntryWitnesses
open OptBirefringence
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"anisotropy","Positive gap two.",test (birefringence 5 3 "ordinary" "extraordinary" "crystal") (fun x => x.2.2.2.2.2.2.1 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptBirefringenceEntryWitnesses
