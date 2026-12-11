import SFT.Materials.NanoSizeShapeDistribution
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.NanoSizeShapeDistributionEntryWitnesses
open NanoSizeShapeDistribution
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.NanoLedgerLaws
def witnesses : List Witness := [⟨"population","complete distribution",test (distribution [("p1",[1,2,3],"rod"),("p2",[1,1,1],"compact")]) (fun x => x.2.2.1 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.NanoSizeShapeDistributionEntryWitnesses
