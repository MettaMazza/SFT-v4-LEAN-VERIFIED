import SFT.Materials.PhaseTieLineLever
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseTieLineLeverEntryWitnesses
open PhaseTieLineLever
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"lever","Endpoints two and eight with bulk four force parts two-thirds and one-third.",test (tie 2 4 8) (fun x => x.leftPart == 2/3)⟩,⟨"bulk","The exact opposite-span parts reconstruct the bulk coordinate.",test (tie 2 4 8) (·.reconstructs)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseTieLineLeverEntryWitnesses
