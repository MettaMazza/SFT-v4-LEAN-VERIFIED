import SFT.Materials.ThermBoundaryResistance
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ThermBoundaryResistanceEntryWitnesses
open ThermBoundaryResistance
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ThermLedgerLaws
def witnesses : List Witness := [⟨"boundary","Temperature drop three across area two with heat flow six has unit resistance and conductance.",test (resistance 3 6 2 "film-substrate") (fun x => x.2.2.2.2.1 == 1)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermBoundaryResistanceEntryWitnesses
