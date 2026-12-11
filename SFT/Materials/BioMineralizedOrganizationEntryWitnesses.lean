import SFT.Materials.BioMineralizedOrganization
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.BioMineralizedOrganizationEntryWitnesses
open BioMineralizedOrganization
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.BioLedgerLaws
def witnesses : List Witness := [⟨"mineral","parts",test (mineral 2 5 1 "hydroxyapatite" "hierarchical") (fun x => x.2.2.2.2.2.1.sum == 1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.BioMineralizedOrganizationEntryWitnesses
