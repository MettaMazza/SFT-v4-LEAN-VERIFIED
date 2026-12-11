import SFT.Materials.SurfDelamination
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SurfDelaminationEntryWitnesses
open SurfDelamination
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SurfLedgerLaws
def witnesses : List Witness := [⟨"delamination","partition",test (delamination 5 3 2 ["start","front"] "layer" "substrate") (fun x => x.2.2.2.2.2.2.1 == 2/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SurfDelaminationEntryWitnesses
