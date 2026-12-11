import SFT.Materials.ClassPolymerSubclasses
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassPolymerSubclassesEntryWitnesses
open ClassPolymerSubclasses
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"polymer","Three response histories remain distinct.",test (polymers ["softens","reshape","retains-chain"] ["crosslinked","permanent-shape","does-not-commonly-soften"] ["elastic","deform","recover"]) (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassPolymerSubclassesEntryWitnesses
