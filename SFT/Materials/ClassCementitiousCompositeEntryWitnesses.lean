import SFT.Materials.ClassCementitiousComposite
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassCementitiousCompositeEntryWitnesses
open ClassCementitiousComposite
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"cement","Four constituent parts retained.",test (cement 2 5 1 2 "sample") (fun x => x.2.2.2.2.2.1.length == 4)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassCementitiousCompositeEntryWitnesses
