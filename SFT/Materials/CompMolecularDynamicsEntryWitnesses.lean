import SFT.Materials.CompMolecularDynamics
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompMolecularDynamicsEntryWitnesses
open CompMolecularDynamics
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"dynamics","custody",test (dynamics ["p1","p2"] ["s1","s2"] [["s1","s2"]] "held") (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompMolecularDynamicsEntryWitnesses
