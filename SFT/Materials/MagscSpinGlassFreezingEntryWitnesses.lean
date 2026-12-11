import SFT.Materials.MagscSpinGlassFreezing
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscSpinGlassFreezingEntryWitnesses
open MagscSpinGlassFreezing
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"freeze","Second.",test (glass [5,3] ["mobile","frozen"] ["cooled"]) (fun x => x.2.2.1 == some 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscSpinGlassFreezingEntryWitnesses
