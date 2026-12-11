import SFT.Materials.MicroMultiscaleCorrespondence
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroMultiscaleCorrespondenceEntryWitnesses
open MicroMultiscaleCorrespondence
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"weighted-bulk","Two sites at response one-half and one site at response one force exact bulk response two-thirds.",test (multiscale [("a",2,1/2),("b",1,1)]) (fun x => x.response == 2/3)⟩,⟨"trace","Every feature identity, site count and exact response remains reconstructible.",test (multiscale [("a",2,1/2),("b",1,1)]) (·.retained)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroMultiscaleCorrespondenceEntryWitnesses
