import SFT.Materials.MechFatigue
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechFatigueEntryWitnesses
open MechFatigue
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"fatigue","Initiation at cycle three leaves three propagation records through five.",test (fatigue 5 3 [0,0,1,2,3]) (fun x => x.2.2.2 == 3)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechFatigueEntryWitnesses
