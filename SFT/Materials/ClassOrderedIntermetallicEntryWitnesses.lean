import SFT.Materials.ClassOrderedIntermetallic
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassOrderedIntermetallicEntryWitnesses
open ClassOrderedIntermetallic
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"ordered","Two ordered sites retained.",test (ordered ["alpha","beta"] [2,3] "AB") (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassOrderedIntermetallicEntryWitnesses
