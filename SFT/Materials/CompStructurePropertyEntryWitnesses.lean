import SFT.Materials.CompStructureProperty
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.CompStructurePropertyEntryWitnesses
open CompStructureProperty
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.CompLedgerLaws
def witnesses : List Witness := [⟨"mapping","boundary",test (properties ["s"] ["p"] "held" "exact") (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.CompStructurePropertyEntryWitnesses
