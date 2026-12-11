import SFT.MathematicsTranslation.CombEnumeration

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation
open CombEnumeration

-- The source programs expose only the scalar. The review can also expose each attaining mask.
def attainingMasks (masks : List Nat) (valid : Nat → Bool) (size : Nat → Nat) (best : Nat) :=
  masks.filter fun m => valid m && (size m == best)

theorem attainingMasks_exact (masks : List Nat) (valid : Nat → Bool) (size : Nat → Nat)
    (best m : Nat) : m ∈ attainingMasks masks valid size best ↔
    m ∈ masks ∧ valid m = true ∧ size m = best := by
  simp [attainingMasks]

def fourLabelSubsets := (List.range 5).flatMap fun k => choose k (List.range 4)
def feasible (m : Nat) := pairwise incomparable (selected fourLabelSubsets m)
def cardinality (m : Nat) := (selected fourLabelSubsets m).length
def maximalMasks := attainingMasks (List.range (2^fourLabelSubsets.length)) feasible cardinality 6

theorem maximalMasks_exact (m : Nat) : m ∈ maximalMasks ↔
    m < 2^fourLabelSubsets.length ∧ feasible m = true ∧ cardinality m = 6 := by
  simpa [maximalMasks] using attainingMasks_exact (List.range (2^fourLabelSubsets.length)) feasible cardinality 6 m

theorem middleLayerRetained : 2016 ∈ maximalMasks :=
  (maximalMasks_exact 2016).2 (by decide +kernel)

end SFT.Translation1750.ExtremalSetReview
