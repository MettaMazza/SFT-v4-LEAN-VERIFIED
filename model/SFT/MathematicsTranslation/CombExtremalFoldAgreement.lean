import SFT.MathematicsTranslation.CombExtremalCorrespondence
import SFT.MathematicsTranslation.CombOperations

namespace SFT.MathematicsTranslation.Comb
open CombEnumeration
private theorem indexCount {α : Type} (pred : Nat → Bool) (xs : List (α × Nat)) :
    ((xs.filter fun p => pred p.2).map Prod.fst).length =
    ((xs.map Prod.snd).filter pred).length := by
  induction xs with
  | nil => rfl
  | cons pair rest ih =>
    obtain ⟨a,i⟩ := pair
    rw [SFT.Translation1750.ExtremalSetReview.filterStep,List.map_cons, SFT.Translation1750.ExtremalSetReview.filterStep]
    dsimp only [Prod.snd]
    cases hp : pred i with
    | false => exact ih
    | true => exact congrArg Nat.succ ih

theorem selectedPopulation {α : Type} (xs : List α) (mask : Nat) :
    (selected xs mask).length = population mask xs.length := by
  unfold selected population
  rw [List.range_eq_range', ← List.zipIdx_map_snd 0 xs]
  exact indexCount _ _

end SFT.MathematicsTranslation.Comb

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation

private theorem subsetCount : fourLabelSubsets.length = 16 := by decide +kernel

private theorem rangeLength (n : Nat) : (List.range n).length = n := by
  have loop (k : Nat) (xs : List Nat) : (List.range.loop k xs).length = k+xs.length := by
    induction k generalizing xs with
    | zero => exact (Nat.zero_add _).symm
    | succ k ih => exact (ih (k :: xs)).trans (Nat.succ_add k xs.length).symm
  exact loop n []

theorem independentSize (m : Nat) :
    CombIndependent.population m 16 = (CombEnumeration.selected fourLabelSubsets m).length := by
  unfold CombIndependent.population
  rw [selectionsAgree, Comb.selectedPopulation, Comb.selectedPopulation, rangeLength, subsetCount]

-- Selection, feasibility, size pruning and the update agree for every accumulator.
theorem extremalStep (b m : Nat) :
    (if CombIndependent.population m 16 ≤ b then b else
       let xs := CombIndependent.selected independentSubsets m
       if CombIndependent.pairwise CombIndependent.incomparable xs then xs.length else b) =
    (let xs := CombEnumeration.selected fourLabelSubsets m
     if xs.length ≤ b then b else if CombEnumeration.pairwise CombEnumeration.incomparable xs then xs.length else b) := by
  simp only [independentSize, sameSubsetOrder, selectionsAgree, pairTestsAgree]
  rfl

private theorem foldPointwise (f g : Nat → Nat → Nat)
    (step : ∀ b m, f b m = g b m) (xs : List Nat) (initial : Nat) :
    xs.foldl f initial = xs.foldl g initial := by
  induction xs generalizing initial with
  | nil => rfl
  | cons m ms ih =>
    change ms.foldl f (f initial m) = ms.foldl g (g initial m)
    rw [step initial m]
    exact ih _

theorem extremalFoldsAgree : CombIndependent.antichain = Comb.antichainMax 4 := by
  unfold CombIndependent.antichain Comb.antichainMax
  change (List.range (2^16)).foldl _ 0 = (List.range (2^fourLabelSubsets.length)).foldl _ 0
  rw [subsetCount]
  exact foldPointwise _ _ extremalStep _ _
end SFT.Translation1750.ExtremalSetReview
