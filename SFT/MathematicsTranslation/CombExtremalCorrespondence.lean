import SFT.MathematicsTranslation.CombExtremalWitnessRetention
import SFT.MathematicsTranslation.CombIndependent

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation

private theorem selectingPairs {α : Type} (pairs : List (α × Nat)) (m : Nat) :
    (pairs.filterMap fun (x,i) => if (m / 2^i)%2 == 1 then some x else none) =
    (pairs.filter fun item => m.testBit item.2).map Prod.fst := by
  induction pairs with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨x,i⟩ := p
    by_cases bit : m / 2^i % 2 = 1 <;>
      simpa [Nat.testBit_eq_decide_div_mod_eq,bit] using ih

theorem selectionsAgree {α : Type} (xs : List α) (m : Nat) :
    CombIndependent.selected xs m = CombEnumeration.selected xs m := selectingPairs _ _

theorem pairTestsAgree {α : Type} (test : α → α → Bool) (xs : List α) :
    CombIndependent.pairwise test xs = CombEnumeration.pairwise test xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [CombEnumeration.pairwise, ← ih]
    simp only [CombIndependent.pairwise, List.zipIdx_cons, List.all_cons]
    rw [List.zipIdx_succ, List.all_map]
    rfl

def independentSubsets := (List.range 5).flatMap fun k => CombIndependent.choose k (List.range 4)

theorem sameSubsetOrder : independentSubsets = fourLabelSubsets := by decide +kernel

def independentMaximalMasks :=
  attainingMasks (List.range (2^16))
    (fun m => CombIndependent.pairwise CombIndependent.incomparable (CombIndependent.selected independentSubsets m))
    (fun m => (CombIndependent.selected independentSubsets m).length) 6

theorem bothRetainSameMasks : independentMaximalMasks = maximalMasks := by
  unfold independentMaximalMasks maximalMasks
  simp only [sameSubsetOrder, selectionsAgree, pairTestsAgree]
  rfl

end SFT.Translation1750.ExtremalSetReview
