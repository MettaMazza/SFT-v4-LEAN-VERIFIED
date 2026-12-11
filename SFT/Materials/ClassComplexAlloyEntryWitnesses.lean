import SFT.Materials.ClassComplexAlloy
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassComplexAlloyEntryWitnesses
open ClassComplexAlloy
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"complex","Three component parts retained.",test (complexAlloy [2,3,5] ["A","B","C"] ["solution"]) (fun x => x.2.2.2.1.length == 3)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassComplexAlloyEntryWitnesses
