import SFT.Materials.BioCellMaterialAdhesion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.BioCellMaterialAdhesionEntryWitnesses
open BioCellMaterialAdhesion
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.BioLedgerLaws
def witnesses : List Witness := [⟨"adhesion","partition",test (adhesion 5 3 2 "cell" "surface" "contact") (fun x => x.2.2.2.2.2.2.1 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.BioCellMaterialAdhesionEntryWitnesses
