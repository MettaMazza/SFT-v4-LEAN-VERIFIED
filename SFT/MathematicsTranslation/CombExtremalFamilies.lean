import SFT.MathematicsTranslation.CombExtremalCorrespondence

namespace SFT.Translation1750.ExtremalSetReview
open SFT.MathematicsTranslation
open CombEnumeration

-- Extend only compatible suffix families. A new first member is checked against each of them.
def families {α : Type} (ok : α → α → Bool) : List α → List (List α)
  | [] => [[]]
  | x::xs =>
    let tail := families ok xs
    tail ++ (tail.filter (fun ys => ys.all (ok x))).map (x :: ·)

theorem familiesExact {α : Type} (ok : α → α → Bool) (xs ys : List α) :
    ys ∈ families ok xs ↔ ys.Sublist xs ∧ ys.Pairwise (fun a b => ok a b = true) := by
  induction xs generalizing ys with
  | nil =>
    constructor
    · intro h
      have e : ys = [] := by simpa [families] using h
      subst ys
      exact ⟨.slnil,.nil⟩
    · rintro ⟨h,_⟩
      cases h
      simp [families]
  | cons x xs ih =>
    simp only [families,List.mem_append,List.mem_map,List.mem_filter,List.all_eq_true]
    constructor
    · rintro (skip | take)
      · obtain ⟨sub,pairs⟩ := (ih _).1 skip
        exact ⟨sub.cons _ ,pairs⟩
      · obtain ⟨zs,⟨member,compatible⟩,rfl⟩ := take
        obtain ⟨sub,pairs⟩ := (ih _).1 member
        exact ⟨sub.cons_cons _,.cons compatible pairs⟩
    · rintro ⟨sub,pairs⟩
      cases sub with
      | cons _ sub => exact Or.inl ((ih _).2 ⟨sub,pairs⟩)
      | cons_cons _ sub =>
        obtain ⟨compatible,tail⟩ := List.pairwise_cons.mp pairs
        exact Or.inr ⟨_,⟨(ih _).2 ⟨sub,tail⟩,compatible⟩,rfl⟩

private theorem pairwiseValid {α : Type} (ok : α → α → Bool) (xs : List α)
    (h : pairwise ok xs = true) : xs.Pairwise (fun x y => ok x y = true) := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih =>
    simp only [pairwise,Bool.and_eq_true,List.all_eq_true] at h
    exact .cons h.1 (ih h.2)

theorem selectedIsSublist {α : Type} (xs : List α) (m : Nat) :
    (selected xs m).Sublist xs := by
  unfold selected
  simpa only [List.zipIdx_map_fst] using (List.filter_sublist (p := fun p : α × Nat => m.testBit p.2) (l := xs.zipIdx)).map Prod.fst

def middleFamily : List (List Nat) := [[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]
def sixMemberFamilies := (families incomparable fourLabelSubsets).filter (fun ys => ys.length == 6)

theorem sixMemberCensus : sixMemberFamilies = [middleFamily] := by decide +kernel

theorem retainedFamilyUnique (m : Nat) (h : m ∈ maximalMasks) :
    selected fourLabelSubsets m = middleFamily := by
  obtain ⟨_,valid,six⟩ := (maximalMasks_exact m).1 h
  have member := (familiesExact incomparable fourLabelSubsets _).2
    ⟨selectedIsSublist _ m,pairwiseValid _ _ valid⟩
  have kept : selected fourLabelSubsets m ∈ sixMemberFamilies :=
    List.mem_filter.mpr ⟨member,by simpa [cardinality] using six⟩
  simpa [sixMemberCensus] using kept

end SFT.Translation1750.ExtremalSetReview
