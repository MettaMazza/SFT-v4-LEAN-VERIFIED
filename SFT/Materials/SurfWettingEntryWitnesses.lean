import SFT.Materials.SurfWetting
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SurfWettingEntryWitnesses
open SurfWetting
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SurfLedgerLaws
def witnesses : List Witness := [⟨"wetting","custody",test (wetting 3 2 (3/2) "water" "solid" "goniometry") (fun x => x.2.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SurfWettingEntryWitnesses
