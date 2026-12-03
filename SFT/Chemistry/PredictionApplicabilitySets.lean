import SFT.Chemistry.PredictionApplicability
namespace SFT.Chemistry.PredictionApplicabilitySets
open PredictionApplicability
theorem uniqueHasNoDuplicates (xs : List String) : List.Pairwise (fun a b=>a≠b) (unique xs) := by
 induction xs with
 | nil=>exact .nil
 | cons a xs ih=>
  unfold unique
  cases h:contains a xs
  · apply List.Pairwise.cons
    · intro b held same
      have original:=(uniqueExact b xs).mp held
      cases same
      have yes:=(containsExact a xs).mpr original
      rw [h] at yes
      cases yes
    · exact ih
  · exact ih
private theorem filterOrigin (p : String → Bool) (xs : List String) (x : String) (held : x∈xs.filter p) : x∈xs := by
 induction xs with
 | nil=>cases held
 | cons a xs ih=>
  rw [List.filter] at held
  cases h:p a
  · rw [h] at held; exact .tail _ (ih held)
  · rw [h] at held; cases held with
    | head=>exact .head _
    | tail _ held=>exact .tail _ (ih held)
private theorem filteredPairwise (p : String → Bool) (xs : List String)
 (h : List.Pairwise (fun a b=>a≠b) xs) : List.Pairwise (fun a b=>a≠b) (xs.filter p) := by
 induction h with
 | nil=>exact .nil
 | @cons a xs head tail ih=>
  rw [List.filter]
  cases hp:p a
  · exact ih
  · exact .cons (fun b held=>head b (filterOrigin p xs b held)) ih
theorem differenceContainsNoDuplicates (required present : List String) :
 List.Pairwise (fun a b=>a≠b) (difference required present) := filteredPairwise _ _ (uniqueHasNoDuplicates required)
theorem completeSupportIff (required present : List String) :
 (sorted (difference required present)).isEmpty=true ↔ (∀ name, name∈required → name∈present) := by
 cases empty:sorted (difference required present) with
 | nil=>
  constructor
  · intro _ name held
    cases seen:contains name present with
    | true=>exact (containsExact _ _).mp seen
    | false=>
     have absent : name∉present := by
      intro member
      have yes:=(containsExact _ _).mpr member
      rw [yes] at seen; cases seen
     have missing:=(missingExact name required present).mpr ⟨held,absent⟩
     rw [empty] at missing; cases missing
  · intro _; rfl
 | cons name rest=>
  constructor
  · intro h; cases h
  · intro support
    have member : name∈sorted (difference required present) := by rw [empty]; exact .head _
    have missing:=(missingExact name required present).mp member
    exact False.elim (missing.2 (support name missing.1))
theorem acceptedWhenComplete (required present : List String)
 (support : ∀ name, name∈required → name∈present) :
 applicabilityBoundary required present=⟨"chemical-applicability","accepted-complete-support",.emptyOne⟩ := by
 unfold applicabilityBoundary
 dsimp only
 rw [(completeSupportIff required present).mpr support]; rfl
end SFT.Chemistry.PredictionApplicabilitySets
