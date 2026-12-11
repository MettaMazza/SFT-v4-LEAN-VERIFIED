import SFT.Materials.SurfAdhesion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SurfAdhesionEntryWitnesses
open SurfAdhesion
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SurfLedgerLaws
def witnesses : List Witness := [⟨"adhesion","separation",test (adhesion 5 3 2 4 "layer-substrate" ["joined","separated"]) (fun x => x.2.2.2.2.2.2.1 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SurfAdhesionEntryWitnesses
