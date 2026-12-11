import SFT.Materials.MicroInterfaceMobility
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroInterfaceMobilityEntryWitnesses
open MicroInterfaceMobility
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"exact-mobility","A three-cell forward displacement over two transitions at drive six forces velocity three-halves and mobility one-half.",test (motion [2,4,5] 6) (fun x => x.velocity == some (3/2) && x.mobility == some (1/2))⟩,⟨"orientation","Direction is retained as a held forward label rather than a signed scalar.",test (motion [2,4,5] 6) (fun x => x.orientation == "forward")⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroInterfaceMobilityEntryWitnesses
