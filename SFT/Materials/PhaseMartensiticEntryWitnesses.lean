import SFT.Materials.PhaseMartensitic
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.PhaseMartensiticEntryWitnesses
open PhaseMartensitic
structure Witness where
 name : String
 statement : String
 passed : Bool
open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"bijection","Every atom identity survives the cooperative displacement map.",test (displace [("a",[1,1,1],"x-forward",1),("b",[2,1,1],"x-forward",1)]) (·.bijection)⟩,⟨"nondiffusive","The exact displacive witness requires no diffusive identity handoff.",test (displace [("a",[1,1,1],"y-opposed",1)]) (fun x => !x.diffusion)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseMartensiticEntryWitnesses
