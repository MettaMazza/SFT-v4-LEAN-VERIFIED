import SFT.Materials.ThermThermoelectricBoundary
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.ThermThermoelectricBoundaryEntryWitnesses
open ThermThermoelectricBoundary
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.ThermLedgerLaws
def witnesses : List Witness := [⟨"thermoelectric","Seebeck two squared times temperature three over resistivity two and conductivity three is two.",test (coupled 2 3 2 3) (fun x => x.2.2.2.2.1 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.ThermThermoelectricBoundaryEntryWitnesses
