import SFT.MathematicsTranslation.CombRamseyFaces

namespace SFT.MathematicsTranslation.Comb.RamseyPredecessor
open CombEnumeration

def triangleAt (n m : Nat) :=
  let vertices := List.range n
  let colors := colorEdges (choose 2 vertices) m
  (choose 3 vertices).any (monochrome colors)

theorem fiveCycleEdges :
    selected (choose 2 (List.range 5)) 665 = [[0,1],[0,4],[1,2],[2,3],[3,4]] := by decide +kernel

theorem fiveAvoids : triangleAt 5 665 = false := by decide +kernel

theorem sixForces (m : Nat) (h : m < 32768) : triangleAt 6 m = true := by
  apply List.all_eq_true.mp RamseyCertificate.primaryRamsey
  exact List.mem_range.mpr h

theorem precedingBoundary :
    (∃ m < 1024, triangleAt 5 m = false) ∧
    (∀ m < 32768, triangleAt 6 m = true) :=
  ⟨⟨665,by decide,fiveAvoids⟩, sixForces⟩

end SFT.MathematicsTranslation.Comb.RamseyPredecessor
