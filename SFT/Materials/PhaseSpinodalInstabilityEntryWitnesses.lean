import SFT.Materials.PhaseSpinodalInstability
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseSpinodalInstabilityEntryWitnesses
open PhaseSpinodalInstability
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"amplifying","Centre five against neighbours two and three forces a separation-amplifying orientation of five counts.",test (spinodal 2 5 3) (fun x => x.orientation == "separation-amplifying" && x.departure == some 5)⟩,⟨"no-signed-curvature","The orientation is held without a negative scalar.",test (spinodal 2 5 3) (fun x => !x.signedOrFloating)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseSpinodalInstabilityEntryWitnesses
