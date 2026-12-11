import SFT.Materials.ThermPhononMeanPath
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ThermPhononMeanPathEntryWitnesses
open ThermPhononMeanPath
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ThermLedgerLaws
def witnesses : List Witness := [⟨"mean-path","Segments two, four and three have exact mean path three.",test (meanPath [2,4,3] ["boundary","isotope","interface"]) (fun x => x.2.2.2.2.1 == 3)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermPhononMeanPathEntryWitnesses
