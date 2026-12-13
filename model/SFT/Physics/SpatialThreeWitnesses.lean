import SFT.Physics.SpatialStability
namespace SFT.Physics.SpatialThreeWitnesses
open SpatialStability FoldFirstReturn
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


def windowCheck : Bool := match stableSpatialCounts (.integer (.ofNat 2)) with
 | .ok counts => counts == [3]
 | .error _ => false

def crosslockCheck : Bool := match spatialDimension with
 | .error _ => false
 | .ok dimension => match generatorPeriod with
   | .error _ => false
   | .ok generator => dimension == generator && generator == 3

def boundaryCheck : Bool := match stableSpatialCounts (.integer (.ofNat 2)) with
 | .ok counts => !(counts.contains 2) && !(counts.contains 4)
 | .error _ => false

def witnesses : List Witness := [⟨"complete-window","The complete positive stability window between two and four contains only three.",windowCheck⟩,⟨"generator-crosslock","The stability member equals the separately forced generator-three count.",crosslockCheck⟩,⟨"boundary-controls","Both Fold boundary counts are excluded from the open stability window.",boundaryCheck⟩]

theorem windowCheckPassed : windowCheck = true := rfl

theorem crosslockCheckPassed : crosslockCheck = true := by
 unfold crosslockCheck
 rw [spatialDimensionThree,generatorPeriodThree]
 rfl

theorem boundaryCheckPassed : boundaryCheck = true := rfl

theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (windowCheck && (crosslockCheck && (boundaryCheck && true))) = true
 rw [windowCheckPassed,crosslockCheckPassed,boundaryCheckPassed]
 rfl
end SFT.Physics.SpatialThreeWitnesses
