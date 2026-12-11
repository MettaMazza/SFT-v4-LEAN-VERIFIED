import SFT.Materials.ClassArchitectedCellular
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ClassArchitectedCellularEntryWitnesses
open ClassArchitectedCellular
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ClassLedgerLaws
def witnesses : List Witness := [⟨"architected","Topology retained.",test (cellular 4 6 3 ["auxetic"] "lattice") (fun x => x.2.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ClassArchitectedCellularEntryWitnesses
