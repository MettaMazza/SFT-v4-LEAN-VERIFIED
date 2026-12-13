import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
import SFT.Materials.PhaseMartensitic
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.PhaseMartensiticEntryWitnesses
open PhaseMartensitic
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

open SFT.Materials.PhaseLedgerLaws
def witnesses : List Witness := [⟨"bijection","Every atom identity survives the cooperative displacement map.",test (displace [("a",[1,1,1],"x-forward",1),("b",[2,1,1],"x-forward",1)]) (·.bijection)⟩,⟨"nondiffusive","The exact displacive witness requires no diffusive identity handoff.",test (displace [("a",[1,1,1],"y-opposed",1)]) (fun x => !x.diffusion)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.PhaseMartensiticEntryWitnesses

#print axioms SFT.Materials.PhaseMartensiticEntryWitnesses.allWitnessesPass
