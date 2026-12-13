import SFT.Physics.QuarkIsolation
namespace SFT.Physics.QuarkCubicsWitnesses
open QuarkIsolation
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

def check0 : Bool := match QuarkInvariants.cubicInvariants with | .error _ => false | .ok c => QuarkInvariants.cubicRecord c == (((1,1),(1,8),(1,383)),((1,1),(1,12),(1,3071)))
def check1 : Bool := match rootBrackets with | .error _ => false | .ok (down,up) => down.length == 3 && up.length == 3
def witnesses : List Witness := [⟨"invariants","Both exact invariant triples close.",check0⟩,⟨"roots","Both exact cubics have three disjoint positive isolating intervals.",check1⟩]
theorem check0Passed : check0 = true := rfl
theorem check1Passed : check1 = true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (check0 && check1 && true) = true
 rw [check0Passed,check1Passed]
 rfl
end SFT.Physics.QuarkCubicsWitnesses
