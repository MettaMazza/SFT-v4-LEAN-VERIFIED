import SFT.EchoContributions.Matching
import SFT.EchoContributions.SwitchRank
import SFT.EchoContributions.NatPrelude

namespace SFT.EchoContributions.MatchingKeys
open SFT.EchoContributions.Matching
open SFT.EchoContributions.SwitchRank
open SFT.EchoContributions.NatPrelude
open SFT.EchoContributions.Prelude (natEq natRange listAll_mem)
abbrev Clause := Matching.Clause

def ownerKeys : Owners → List Nat
  | [] => []
  | (a, _) :: rest => a :: ownerKeys rest

theorem setOwner_cons (a b v c : Nat) (rest : Owners) :
    setOwner ((a, b) :: rest) v c =
      if natEq a v then (v, c) :: rest else (a, b) :: setOwner rest v c := rfl

theorem ownerKeys_cons (a b : Nat) (rest : Owners) :
    ownerKeys ((a, b) :: rest) = a :: ownerKeys rest := rfl

theorem ownerKeys_setOwner_mem_iff (owners : Owners) (v c x : Nat) :
    x ∈ ownerKeys (setOwner owners v c) ↔ x ∈ ownerKeys owners ∨ x = v := by
  induction owners with
  | nil =>
      constructor
      · intro h
        cases h with
        | head => exact Or.inr rfl
        | tail _ h => cases h
      · intro h
        cases h with
        | inl h => cases h
        | inr h => rw [h]; exact List.Mem.head _
  | cons row rest ih =>
      cases row with | mk a b =>
      rw [setOwner_cons]
      by_cases hav : natEq a v = true
      · rw [if_pos hav, ownerKeys_cons, ownerKeys_cons]
        have havEq : a = v := (SFT.EchoContributions.Prelude.natEq_true_iff a v).mp hav
        rw [havEq]
        constructor
        · intro h
          exact Or.inl h
        · intro h
          cases h with
          | inl h => exact h
          | inr h => rw [h]; exact List.Mem.head _
      · rw [if_neg hav, ownerKeys_cons, ownerKeys_cons]
        constructor
        · intro h
          cases h with
          | head => exact Or.inl (List.Mem.head _)
          | tail _ h =>
              have hi := ih.mp h
              cases hi with
              | inl hxrest => exact Or.inl (List.Mem.tail _ hxrest)
              | inr hxv => exact Or.inr hxv
        · intro h
          cases h with
          | inl h =>
              cases h with
              | head => exact List.Mem.head _
              | tail _ h =>
                  have hi := ih.mpr (Or.inl h)
                  exact List.Mem.tail _ hi
          | inr h =>
              have hi := ih.mpr (Or.inr h)
              exact List.Mem.tail _ hi

theorem setOwner_keys_nodup (owners : Owners) (v c : Nat)
    (h : (ownerKeys owners).Nodup) :
    (ownerKeys (setOwner owners v c)).Nodup := by
  induction owners with
  | nil =>
      apply List.Pairwise.cons
      · intro x hx
        cases hx
      · exact List.Pairwise.nil
  | cons row rest ih =>
      cases row with | mk a b =>
      rw [setOwner_cons]
      by_cases hav : natEq a v = true
      · rw [if_pos hav, ownerKeys_cons]
        have havEq : a = v := (SFT.EchoContributions.Prelude.natEq_true_iff a v).mp hav
        rw [havEq] at h
        apply List.Pairwise.cons
        · intro x hx
          intro hxv
          apply nodup_not_mem h
          rw [hxv]
          exact hx
        · exact nodup_tail h
      · rw [if_neg hav, ownerKeys_cons]
        apply List.Pairwise.cons
        · intro x hx
          have hx' := (ownerKeys_setOwner_mem_iff rest v c x).mp hx
          cases hx' with
          | inl hxrest =>
              intro hxa
              apply nodup_not_mem h
              rw [hxa]
              exact hxrest
          | inr hxv =>
              have haz : a ≠ v := by
                intro eq
                apply hav
                exact (SFT.EchoContributions.Prelude.natEq_true_iff a v).mpr eq
              intro hxa
              apply haz
              exact hxa.trans hxv
        · exact ih (nodup_tail h)

theorem ownerKeys_augment_nodup (fuel : Nat) :
    (∀ (clauses : List Clause) (owners : Owners) (visited : List Nat) (i : Nat) (owners' : Owners),
      (ownerKeys owners).Nodup →
      augment clauses owners visited i fuel = some owners' →
      (ownerKeys owners').Nodup) ∧
    (∀ (clauses : List Clause) (clause : Clause) (owners : Owners) (visited : List Nat) (i : Nat) (owners' : Owners),
      (ownerKeys owners).Nodup →
      augmentClause clauses clause owners visited i fuel = some owners' →
      (ownerKeys owners').Nodup) := by
  induction fuel with
  | zero =>
      constructor
      · intro clauses owners visited i owners' hkeys h
        unfold augment at h
        cases h
      · intro clauses clause owners visited i owners' hkeys h
        unfold augmentClause at h
        cases h
  | succ fuel ih =>
      constructor
      · intro clauses owners visited i owners' hkeys h
        unfold augment at h
        by_cases hi : natEq i (listLength clauses) = true
        · rw [if_pos hi] at h
          cases h
        · rw [if_neg hi] at h
          exact ih.2 clauses (getClause clauses i) owners visited i owners' hkeys h
      · intro clauses clause owners visited i owners' hkeys h
        unfold augmentClause at h
        cases clause with
        | nil => cases h
        | cons lit rest =>
            dsimp only [augmentClause] at h
            by_cases hv : listAny (fun x => natEq x lit.1) visited = true
            · rw [if_pos hv] at h
              exact ih.2 clauses rest owners visited i owners' hkeys h
            · rw [if_neg hv] at h
              cases ho : lookupOwner owners lit.1 with
              | none =>
                  rw [ho] at h
                  dsimp only at h
                  cases h
                  exact setOwner_keys_nodup owners lit.1 i hkeys
              | some j =>
                  rw [ho] at h
                  dsimp only at h
                  cases haug : augment clauses owners (lit.1 :: visited) j fuel with
                  | none =>
                      rw [haug] at h
                      dsimp only at h
                      exact ih.2 clauses rest owners visited i owners' hkeys h
                  | some owners'' =>
                      rw [haug] at h
                      dsimp only at h
                      cases h
                      exact setOwner_keys_nodup owners'' lit.1 i
                        (ih.1 clauses owners (lit.1 :: visited) j owners'' hkeys haug)

theorem listFoldl_augment_keys_nodup (clauses : List Clause) :
    ∀ (xs : List Nat) (owners : Owners), (ownerKeys owners).Nodup →
      (ownerKeys (Matching.listFoldl (fun owners i =>
        match augment clauses owners [] i (matchingFuel clauses) with
        | none => owners
        | some owners' => owners') owners xs)).Nodup := by
  intro xs
  induction xs with
  | nil =>
      intro owners hkeys
      dsimp only [Matching.listFoldl]
      exact hkeys
  | cons i xs ih =>
      intro owners hkeys
      have hstep : (ownerKeys (match augment clauses owners [] i (matchingFuel clauses) with
        | none => owners
        | some owners' => owners')).Nodup := by
        cases haug : augment clauses owners [] i (matchingFuel clauses) with
        | none =>
            dsimp only
            exact hkeys
        | some owners' =>
            dsimp only
            exact (ownerKeys_augment_nodup (matchingFuel clauses)).1 clauses owners [] i owners' hkeys haug
      dsimp only [Matching.listFoldl]
      exact ih _ hstep

theorem matchingSize_keys_nodup (clauses : List Clause) :
    (ownerKeys (matchingSize clauses)).Nodup := by
  unfold matchingSize
  apply listFoldl_augment_keys_nodup clauses (natRange (listLength clauses)) []
  exact List.Pairwise.nil

theorem ownerKeys_eq_map (owners : Owners) :
    ownerKeys owners = owners.map Prod.fst := by
  induction owners with
  | nil => rfl
  | cons row rest ih =>
      cases row with | mk a b =>
      rw [ownerKeys_cons, ih]
      dsimp only [List.map]

theorem mem_ownerKeys_iff (owners : Owners) (v : Nat) :
    v ∈ ownerKeys owners ↔ ∃ entry ∈ owners, entry.1 = v := by
  rw [ownerKeys_eq_map]
  exact mem_map_iff Prod.fst owners v

theorem listLength_ownerKeys (owners : Owners) :
    listLength (ownerKeys owners) = listLength owners := by
  rw [ownerKeys_eq_map, listLength_map_core]

theorem matchingSize_length_le_variables (clauses : List Clause) (variables : Nat)
    (hbound : clausesVariablesBound clauses variables = true) :
    listLength (matchingSize clauses) ≤ variables := by
  have hkeys := matchingSize_keys_nodup clauses
  have hmem : ∀ v ∈ ownerKeys (matchingSize clauses), v < variables := by
    intro v hv
    obtain ⟨entry, hentry, heq⟩ := (mem_ownerKeys_iff (matchingSize clauses) v).mp hv
    have hvalid := matchingSize_valid clauses variables hbound
    have hentryValid := listAll_mem hvalid hentry
    have hall := (boolAnd_eq_true_iff _ _).mp hentryValid
    have hinner := (boolAnd_eq_true_iff _ _).mp hall.2
    have hvlt := (natLtB_eq_true_iff _ _).mp hinner.1
    cases entry with | mk x c =>
      rw [heq] at hvlt
      exact hvlt
  have hlen := length_le_of_nodup_bounded variables (ownerKeys (matchingSize clauses)) hkeys hmem
  have hlen' : listLength (ownerKeys (matchingSize clauses)) ≤ variables := by
    rw [listLength_eq_length]
    exact hlen
  have hkeysLen : listLength (ownerKeys (matchingSize clauses)) = listLength (matchingSize clauses) :=
    listLength_ownerKeys (matchingSize clauses)
  rw [hkeysLen] at hlen'
  exact hlen'

end SFT.EchoContributions.MatchingKeys