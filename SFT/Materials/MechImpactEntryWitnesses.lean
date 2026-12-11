import SFT.Materials.MechImpact
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MechImpactEntryWitnesses
open MechImpact
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MechanicalLedgerLaws
def witnesses : List Witness := [⟨"impact","Parts two three and five close input ten.",test (impact 10 2 3 5) (fun x => x.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MechImpactEntryWitnesses
