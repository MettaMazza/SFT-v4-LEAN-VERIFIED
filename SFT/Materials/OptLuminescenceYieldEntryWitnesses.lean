import SFT.Materials.OptLuminescenceYield
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.OptLuminescenceYieldEntryWitnesses
open OptLuminescenceYield
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.OptLedgerLaws
def witnesses : List Witness := [⟨"yield","Exact quantum yield three fifths.",test (luminescence 5 3 2 "pump" "emission") (fun x => x.2.2.2.2.2.1 == 3/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.OptLuminescenceYieldEntryWitnesses
