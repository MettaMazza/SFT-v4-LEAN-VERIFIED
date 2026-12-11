import SFT.Materials.SoftEmulsion
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.SoftEmulsionEntryWitnesses
open SoftEmulsion
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.SoftLedgerLaws
def witnesses : List Witness := [⟨"emulsion","droplets",test (emulsion [3,2] ["oil","water"] "interface" ["high","low"]) (fun x => x.2.2.2.2.2)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.SoftEmulsionEntryWitnesses
