import SFT.Materials.MagscMagnetocrystallineAnisotropy
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscMagnetocrystallineAnisotropyEntryWitnesses
open MagscMagnetocrystallineAnisotropy
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"gap","Two.",test (anisotropy 3 5 "c") (fun x => x.2.2.2 == 2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscMagnetocrystallineAnisotropyEntryWitnesses
