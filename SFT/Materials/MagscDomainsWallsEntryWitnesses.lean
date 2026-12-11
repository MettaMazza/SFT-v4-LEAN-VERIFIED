import SFT.Materials.MagscDomainsWalls
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MagscDomainsWallsEntryWitnesses
open MagscDomainsWalls
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MagscLedgerLaws
def witnesses : List Witness := [⟨"wall","Complete.",test (walls 4 2 ["nucleated","grown","moved"]) (fun x => x.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MagscDomainsWallsEntryWitnesses
