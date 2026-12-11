import SFT.Materials.DegrRadiationDefects
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.DegrRadiationDefectsEntryWitnesses
open DegrRadiationDefects
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.DegrLedgerLaws
def witnesses : List Witness := [⟨"radiation","recovery",test (radiation 5 3 2 ["vacancy","interstitial"] "uv" ["damaged","annealed"]) (fun x => x.2.2.2.2.2.2.1 == 2/5)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.DegrRadiationDefectsEntryWitnesses
