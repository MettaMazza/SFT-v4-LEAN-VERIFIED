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

private theorem filterRule {α : Type} (p : α → Bool) (xs : List α) (x : α) :
    x ∈ xs.filter p ↔ x ∈ xs ∧ p x = true := by
  induction xs with
  | nil => exact ⟨(fun h => nomatch h), (fun h => nomatch h.1)⟩
  | cons y ys ih =>
    cases hy : p y with
    | false =>
      rw [List.filter_cons_of_neg (by rw [hy]; decide)]
      constructor
      · intro h
        exact ⟨List.Mem.tail _ (ih.mp h).1, (ih.mp h).2⟩
      · intro ⟨h,hp⟩
        cases h with
        | head => rw [hy] at hp; cases hp
        | tail _ h => exact ih.mpr ⟨h,hp⟩
    | true =>
      rw [List.filter_cons_of_pos hy]
      constructor
      · intro h
        cases h with
        | head => exact ⟨.head _,hy⟩
        | tail _ h => exact ⟨.tail _ (ih.mp h).1,(ih.mp h).2⟩
      · intro ⟨h,hp⟩
        cases h with
        | head => exact .head _
        | tail _ h => exact .tail _ (ih.mpr ⟨h,hp⟩)

private theorem allRule {α : Type} (f : α → Bool) (xs : List α) :
    xs.all f = true ↔ ∀ y ∈ xs, f y = true := by
  induction xs with
  | nil => exact ⟨fun _ _ h => (nomatch h),fun _ => rfl⟩
  | cons x xs ih =>
    constructor
    · intro h y hy
      have both : f x = true ∧ xs.all f = true := by
        change (f x && xs.all f) = true at h
        revert h; cases f x <;> cases xs.all f <;> decide
      cases hy with
      | head => exact both.1
      | tail _ ht => exact ih.mp both.2 _ ht
    · intro h
      change (f x && xs.all f) = true
      rw [h x (.head _),ih.mpr (fun y hy => h y (.tail _ hy))]; rfl

private theorem appRule {α : Type} (x : α) (as bs : List α) :
    x ∈ as ++ bs ↔ x ∈ as ∨ x ∈ bs := by
  induction as with
  | nil => exact ⟨Or.inr,fun h => h.elim (fun t => nomatch t) id⟩
  | cons a as ih =>
    rw [List.cons_append]
    constructor
    · intro h
      cases h with
      | head => exact .inl (.head _)
      | tail _ h => exact (ih.mp h).imp (List.Mem.tail _) id
    · rintro (h|h)
      · cases h with
        | head => exact .head _
        | tail _ h => exact .tail _ (ih.mpr (.inl h))
      · exact .tail _ (ih.mpr (.inr h))

private theorem mapRule {α β : Type} (f : α → β) (ys : List α) (b : β) :
    b ∈ ys.map f ↔ ∃ a ∈ ys, f a = b := by
  induction ys with
  | nil => exact ⟨fun t => (nomatch t),fun ⟨_,h,_⟩ => nomatch h⟩
  | cons y ys ih =>
    change b ∈ f y :: ys.map f ↔ _
    constructor
    · intro h
      cases h with
      | head => exact ⟨_,.head _,rfl⟩
      | tail _ h => obtain ⟨a,m,e⟩ := ih.mp h; exact ⟨a,.tail _ m,e⟩
    · rintro ⟨a,h,rfl⟩
      cases h with
      | head => exact .head _
      | tail _ h => exact .tail _ (ih.mpr ⟨_,h,rfl⟩)

theorem familiesExact {α : Type} (ok : α → α → Bool) (xs ys : List α) :
    ys ∈ families ok xs ↔ ys.Sublist xs ∧ ys.Pairwise (fun a b => ok a b = true) := by
  induction xs generalizing ys with
  | nil =>
    constructor
    · intro h
      have e : ys = [] := by
        change ys ∈ [[]] at h
        cases h with
        | head => rfl
        | tail _ t => cases t
      subst ys
      exact ⟨.slnil,.nil⟩
    · rintro ⟨h,_⟩
      cases h
      exact .head _
  | cons x xs ih =>
    rw [families]
    refine (appRule _ _ _).trans ?_
    refine (or_congr Iff.rfl (mapRule _ _ _)).trans ?_
    constructor
    · rintro (skip | take)
      · obtain ⟨sub,pairs⟩ := (ih _).1 skip
        exact ⟨sub.cons _ ,pairs⟩
      · obtain ⟨zs,hm,rfl⟩ := take
        obtain ⟨member,hc⟩ := (filterRule _ _ _).mp hm
        have compatible := (allRule _ _).mp hc
        obtain ⟨sub,pairs⟩ := (ih _).1 member
        exact ⟨sub.cons_cons _,.cons compatible pairs⟩
    · rintro ⟨sub,pairs⟩
      cases sub with
      | cons _ sub => exact Or.inl ((ih _).2 ⟨sub,pairs⟩)
      | cons_cons _ sub =>
        obtain ⟨compatible,tail⟩ := List.pairwise_cons.mp pairs
        exact Or.inr ⟨_,(filterRule _ _ _).mpr ⟨(ih _).2 ⟨sub,tail⟩,(allRule _ _).mpr compatible⟩,rfl⟩

private theorem pairwiseValid {α : Type} (ok : α → α → Bool) (xs : List α)
    (h : pairwise ok xs = true) : xs.Pairwise (fun x y => ok x y = true) := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih =>
    change (xs.all (ok x) && pairwise ok xs) = true at h
    have hh : xs.all (ok x) = true ∧ pairwise ok xs = true := by
      revert h; cases xs.all (ok x) <;> cases pairwise ok xs <;> decide
    exact .cons ((allRule _ _).mp hh.1) (ih hh.2)

theorem selectedIsSublist {α : Type} (xs : List α) (m : Nat) :
    (selected xs m).Sublist xs := by
  have step (ys : List (α × Nat)) :
      ((ys.filter (fun p => maskBit m p.2)).map Prod.fst).Sublist (ys.map Prod.fst) := by
    induction ys with
    | nil => exact .slnil
    | cons p ys ih =>
      rw [List.filter.eq_2]
      cases maskBit m p.2 with
      | false => exact ih.cons _
      | true => exact ih.cons_cons _
  have result := step xs.zipIdx
  rw [List.zipIdx_map_fst] at result
  exact result

def middleFamily : List (List Nat) := [[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]
def sixMemberFamilies := (families incomparable fourLabelSubsets).filter (fun ys => ys.length == 6)

theorem sixMemberCensus : sixMemberFamilies = [middleFamily] := by decide +kernel

theorem retainedFamilyUnique (m : Nat) (h : m ∈ maximalMasks) :
    selected fourLabelSubsets m = middleFamily := by
  obtain ⟨_,valid,six⟩ := (maximalMasks_exact m).1 h
  have member := (familiesExact incomparable fourLabelSubsets _).2
    ⟨selectedIsSublist _ m,pairwiseValid _ _ valid⟩
  have kept : selected fourLabelSubsets m ∈ sixMemberFamilies :=
    (filterRule _ _ _).mpr ⟨member,show (cardinality m == 6) = true by rw [six]; rfl⟩
  rw [sixMemberCensus] at kept
  have single {α : Type} {x y : α} (p : x ∈ [y]) : x = y := by
    cases p with
    | head => rfl
    | tail _ h => cases h
  exact single kept
end SFT.Translation1750.ExtremalSetReview
