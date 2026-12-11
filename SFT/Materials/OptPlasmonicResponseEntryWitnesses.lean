import SFT.Materials.OptPlasmonicResponse
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptPlasmonicResponseEntryWitnesses
open OptPlasmonicResponse
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"plasmon","Exact collective part three fifths.",test (plasmon 5 3 2 "metal-dielectric" "surface") (fun x => x.2.2.2.2.2.1 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptPlasmonicResponseEntryWitnesses
