import SFT.Materials.MechYieldPath
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechYieldPathEntryWitnesses
open MechYieldPath
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"yield","First retained state is at load three.",test (yieldPath [(1,"recoverable"),(2,"recoverable"),(3,"retained")]) (fun x => x.2.2 == some 3)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechYieldPathEntryWitnesses
