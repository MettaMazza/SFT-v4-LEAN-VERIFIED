import SFT.Materials.PhaseTimeTemperature
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseTimeTemperatureEntryWitnesses
open PhaseTimeTemperature
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"fractions","Two of eight transformed units at the second record force one-quarter.",test (thermalPath [(1,8,0,8),(2,7,2,8)]) (fun x => (x.records[1]?.bind (·.2.2.2.2)) == some (1/4))⟩,⟨"absence","The display-zero input is converted to labelled structural absence in the native record.",test (thermalPath [(1,8,0,8)]) (fun x => (x.records[0]?.map (·.2.2.1)) == some none)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseTimeTemperatureEntryWitnesses
