import SFT.Materials.MicroDislocationReaction
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
namespace SFT.Materials.MicroDislocationReactionEntryWitnesses
open MicroDislocationReaction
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

open SFT.Materials.MicrostructureLaws
def witnesses : List Witness := [⟨"opposed-reaction","Three forward units and one opposed unit retain two forward units without a negative scalar.",test (reaction [("forward",3),("opposed",1)]) (fun x => x.result == ("forward",some 2))⟩,⟨"modes","Climb and cross-slip preserve line identity while retaining their distinct plane relations.",test (modes "line-a" "plane-one" "plane-two" "vacancy-a") (·.reconstruct)⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := by decide +kernel
end SFT.Materials.MicroDislocationReactionEntryWitnesses

#print axioms SFT.Materials.MicroDislocationReactionEntryWitnesses.allWitnessesPass
