import SFT.Materials.MechCrackGrowth
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechCrackGrowthEntryWitnesses
open MechCrackGrowth
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"crack","Lengths one two three remain stable below four.",test (crack [1,2,3] 4) (fun x => x.2.2.startsWith "stable")⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechCrackGrowthEntryWitnesses
