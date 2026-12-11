import SFT.MathematicsTranslation.CombExtremalCorrespondence
import SFT.MathematicsTranslation.CombOperations

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration
theorem selectedPopulation {α : Type} (xs : List α) (mask : Nat) :
    (selected xs mask).length = population mask xs.length := by
  unfold selected population
  rw [List.length_map, List.range_eq_range', ← List.zipIdx_map_snd 0 xs,
      List.filter_map, List.length_map]
  rfl

end SFT.MathematicsTranslation.Comb

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation

private theorem subsetCount : fourLabelSubsets.length = 16 := by decide +kernel

theorem independentSize (m : Nat) :
    CombIndependent.population m 16 = (CombEnumeration.selected fourLabelSubsets m).length := by
  unfold CombIndependent.population
  rw [selectionsAgree, Comb.selectedPopulation, Comb.selectedPopulation, List.length_range, subsetCount]

-- Selection, feasibility, size pruning and the update agree for every accumulator.
theorem extremalStep (b m : Nat) :
    (if CombIndependent.population m 16 ≤ b then b else
       let xs := CombIndependent.selected independentSubsets m
       if CombIndependent.pairwise CombIndependent.incomparable xs then xs.length else b) =
    (let xs := CombEnumeration.selected fourLabelSubsets m
     if xs.length ≤ b then b else if CombEnumeration.pairwise CombEnumeration.incomparable xs then xs.length else b) := by
  simp only [independentSize, sameSubsetOrder, selectionsAgree, pairTestsAgree]
  rfl

theorem extremalFoldsAgree : CombIndependent.antichain = Comb.antichainMax 4 := by
  unfold CombIndependent.antichain Comb.antichainMax
  change (List.range (2^16)).foldl _ 0 = (List.range (2^fourLabelSubsets.length)).foldl _ 0
  rw [subsetCount]
  apply congrArg (fun f : Nat → Nat → Nat => (List.range (2^16)).foldl f 0)
  funext b m
  exact extremalStep b m
end SFT.Translation1750.ExtremalSetReview
