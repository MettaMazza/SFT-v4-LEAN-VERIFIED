import SFT.Physics.CosmicRatios
namespace SFT.Physics.DarkBaryonWitnesses
open CosmicRatios
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000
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

def check0 : Bool := match darkBaryonStructure with | .error _ => false | .ok d => pair (AlphaRatio.add d.baryonShare d.darkShare) == (1,1)
def check1 : Bool := match darkBaryonStructure with | .error _ => false | .ok d => d.orbitTrace.length == 5
def check2 : Bool := match darkBaryonStructure with | .error _ => false | .ok d => pair d.leadingRatio == (27,5) && pair d.refinedRatio == (279,52)
def witnesses : List Witness := [⟨"complete-partition","The forced depth and volume shares sum exactly to the One.",check0⟩,⟨"native-orbit","The unit part over 31 has exact first-return period five.",check1⟩,⟨"exact-ratios","Both leading and first-recursive ratios reconstruct exactly.",check2⟩]
theorem check0Passed : check0 = true := rfl
theorem check1Passed : check1 = true := rfl
theorem check2Passed : check2 = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (check0 && check1 && check2 && true) = true
 rw [check0Passed,check1Passed,check2Passed]
 rfl
end SFT.Physics.DarkBaryonWitnesses
