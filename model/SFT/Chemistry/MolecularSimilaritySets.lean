import SFT.Chemistry.MolecularSimilarity
namespace SFT.Chemistry.MolecularSimilaritySets
open MolecularSimilarity
theorem uniqueHasNoDuplicates (xs : List Kind) : List.Pairwise (fun a b=>a≠b) (unique xs) := by
 induction xs with
 | nil=>exact .nil
 | cons a xs ih=>
  unfold unique
  cases h:contains a xs
  · apply List.Pairwise.cons
    · intro b held same
      have original:=(uniqueExact xs b).mp held
      cases same
      have yes:=(containsExact a xs).mpr original
      rw [h] at yes
      cases yes
    · exact ih
  · exact ih
private theorem filterOrigin (p : Kind → Bool) (xs : List Kind) (x : Kind) (held : x∈xs.filter p) : x∈xs := by
 induction xs with
 | nil=>cases held
 | cons a xs ih=>
  rw [List.filter] at held
  cases h:p a
  · rw [h] at held; exact .tail _ (ih held)
  · rw [h] at held; cases held with
    | head=>exact .head _
    | tail _ held=>exact .tail _ (ih held)
private theorem filteredPairwise (p : Kind → Bool) (xs : List Kind)
 (h : List.Pairwise (fun a b=>a≠b) xs) : List.Pairwise (fun a b=>a≠b) (xs.filter p) := by
 induction h with
 | nil=>exact .nil
 | @cons a xs head tail ih=>
  rw [List.filter]
  cases hp:p a
  · exact ih
  · exact .cons (fun b held=>head b (filterOrigin p xs b held)) ih
theorem intersectionCountsDistinct (xs ys : List Kind) :
 List.Pairwise (fun a b=>a≠b) (intersection (unique xs) ys) := filteredPairwise _ _ (uniqueHasNoDuplicates xs)
theorem differenceCountsDistinct (xs ys : List Kind) :
 List.Pairwise (fun a b=>a≠b) (difference (unique xs) ys) := filteredPairwise _ _ (uniqueHasNoDuplicates xs)
end SFT.Chemistry.MolecularSimilaritySets
