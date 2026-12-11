import SFT.Materials.MechViscoelasticMemory
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechViscoelasticMemoryEntryWitnesses
open MechViscoelasticMemory
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"memory","Two of five recover and three remain.",test (memory [2,5] 2) (fun x => x.2.2.1 == some 3)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechViscoelasticMemoryEntryWitnesses
