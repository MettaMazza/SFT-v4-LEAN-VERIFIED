import SFT.Materials.BioScaffoldPorosityConnectivity
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.BioScaffoldPorosityConnectivityEntryWitnesses
open BioScaffoldPorosityConnectivity
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.BioLedgerLaws
def witnesses : List Witness := [⟨"scaffold","connected",test (scaffold 5 3 4 ["macro","micro"] ["left","right"]) (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.BioScaffoldPorosityConnectivityEntryWitnesses
