import SFT.Materials.SustEndOfLife
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SustEndOfLifeEntryWitnesses
open SustEndOfLife
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SustLedgerLaws
def witnesses : List Witness := [⟨"fate","custody",test (terminal [("i","m","recycle","r","s")] "boundary") (fun x => x.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SustEndOfLifeEntryWitnesses
