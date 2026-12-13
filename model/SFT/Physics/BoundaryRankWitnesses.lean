import SFT.Physics.BoundaryGrowth
namespace SFT.Physics.BoundaryRankWitnesses
open BoundarySupport BoundaryGrowth SpatialStability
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


def rankCheck : Bool := match boundaryRank with
 | .error _ => false
 | .ok rank => match spatialDimension with
   | .error _ => false
   | .ok dimension => rank == 2 && rank + 1 == dimension

def doubleCheck : Bool := match boundaryGrowth (.fraction (asFraction two)) with
 | .error _ => false
 | .ok part => part.numerator == 4 && part.denominator == 1

def tripleCheck : Bool := match boundaryGrowth (.fraction (asFraction three)) with
 | .error _ => false
 | .ok part => part.numerator == 9 && part.denominator == 1

def witnesses : List Witness := [⟨"positive-predecessor-rank","Rank two followed by one held normal reassembles three-space.",rankCheck⟩,⟨"double-scale","Doubling each boundary coordinate produces four exact pair cells.",doubleCheck⟩,⟨"triple-scale","Tripling each boundary coordinate produces nine exact pair cells.",tripleCheck⟩]

theorem rankCheckPassed : rankCheck = true := by
 unfold rankCheck
 rw [boundaryRankTwo,spatialDimensionThree]
 rfl

theorem doubleCheckPassed : doubleCheck = true := rfl

theorem tripleCheckPassed : tripleCheck = true := rfl

theorem allWitnessesPass : witnesses.all Witness.passed = true := by
 change (rankCheck && (doubleCheck && (tripleCheck && true))) = true
 rw [rankCheckPassed,doubleCheckPassed,tripleCheckPassed]
 rfl
end SFT.Physics.BoundaryRankWitnesses
