import SFT.Computation.DynamicProgrammingTrace
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.NatPrelude

namespace SFT.EchoContributions.Matching
open SFT.EchoContributions.NatPrelude (listLength listMap listMap_length listLength_cons listLength_nil listAppend nat_le_add_right listAny)
open SFT.EchoContributions.Prelude (natEq natLtB natRange listAll listAll_cons listAll_mem)

abbrev Literal := Nat × Bool
abbrev Clause := List Literal
abbrev MatchEntry := Nat × Nat
abbrev Owners := List MatchEntry

def boolNot (b : Bool) : Bool := match b with
  | false => true
  | true => false

def boolAnd (a b : Bool) : Bool := match a with
  | false => false
  | true => b

def boolXor (a b : Bool) : Bool := match a with
  | false => b
  | true => boolNot b

def getClause : List Clause → Nat → Clause
  | [], _ => []
  | c :: cs, 0 => c
  | _ :: cs, n+1 => getClause cs n

def lookupOwner : Owners → Nat → Option Nat
  | [], _ => none
  | (x,c) :: rest, v =>
    if natEq x v then some c else lookupOwner rest v

def setOwner : Owners → Nat → Nat → Owners
  | [], v, c => [(v,c)]
  | (x,d) :: rest, v, c =>
    if natEq x v then (v,c) :: rest else (x,d) :: setOwner rest v c

def incident (clause : Clause) (v : Nat) : Bool :=
  listAny (fun lit => natEq lit.1 v) clause

def validMatching (clauses : List Clause) (variables : Nat) (owners : Owners) : Bool :=
  listAll (fun (v,c) =>
    boolAnd (natLtB c (listLength clauses))
      (boolAnd (natLtB v variables) (incident (getClause clauses c) v))) owners

mutual
  def augment (clauses : List Clause) (owners : Owners) (visited : List Nat) (i : Nat) (fuel : Nat) : Option Owners :=
    match fuel with
    | 0 => none
    | fuel + 1 =>
      if natEq i (listLength clauses) then none
      else augmentClause clauses (getClause clauses i) owners visited i fuel

  def augmentClause (clauses : List Clause) (clause : Clause) (owners : Owners) (visited : List Nat) (i : Nat) (fuel : Nat) : Option Owners :=
    match fuel with
    | 0 => none
    | fuel + 1 =>
      match clause with
      | [] => none
      | lit :: rest =>
        let v := lit.1
        if listAny (fun x => natEq x v) visited then augmentClause clauses rest owners visited i fuel
        else
          match lookupOwner owners v with
          | none => some (setOwner owners v i)
          | some j =>
            match augment clauses owners (v :: visited) j fuel with
            | none => augmentClause clauses rest owners visited i fuel
            | some owners' => some (setOwner owners' v i)
end

def listFoldl {α β : Type} (f : β → α → β) (init : β) : List α → β
  | [] => init
  | x :: xs => listFoldl f (f init x) xs

def matchingFuel (clauses : List Clause) : Nat :=
  (listLength clauses + 1) * (listLength clauses + 1)

def matchingSize (clauses : List Clause) : Owners :=
  listFoldl (fun owners i =>
    match augment clauses owners [] i (matchingFuel clauses) with
    | none => owners
    | some owners' => owners') [] (natRange (listLength clauses))

theorem lookupOwner_nil (v : Nat) : lookupOwner [] v = none := by rfl

theorem lookupOwner_cons (x c : Nat) (rest : Owners) (v : Nat) :
    lookupOwner ((x,c) :: rest) v = if natEq x v then some c else lookupOwner rest v := by rfl

theorem setOwner_nil (v c : Nat) : setOwner [] v c = [(v,c)] := by rfl

theorem setOwner_cons (x d : Nat) (rest : Owners) (v c : Nat) :
    setOwner ((x,d) :: rest) v c = if natEq x v then (v,c) :: rest else (x,d) :: setOwner rest v c := by rfl

theorem setOwner_length (owners : Owners) (v c : Nat) :
    listLength (setOwner owners v c) ≤ listLength owners + 1 := by
  induction owners with
  | nil => exact Nat.le_refl _
  | cons row rest ih =>
    cases row with
    | mk x d =>
      by_cases h : natEq x v = true
      · rw [setOwner, if_pos h, listLength_cons]
        exact nat_le_add_right _ _
      · rw [setOwner, if_neg h]
        change 1 + listLength (setOwner rest v c) ≤ (1 + listLength rest) + 1
        calc
          1 + listLength (setOwner rest v c) ≤ 1 + (listLength rest + 1) :=
            Nat.add_le_add_left ih 1
          _ = (1 + listLength rest) + 1 := by rw [Nat.add_assoc]

theorem setOwner_valid (clauses : List Clause) (variables : Nat) (owners : Owners)
    (hvalid : validMatching clauses variables owners)
    (v c : Nat) (hv : natLtB v variables = true)
    (hc : natLtB c (listLength clauses) = true)
    (hinc : incident (getClause clauses c) v = true) :
    validMatching clauses variables (setOwner owners v c) = true := by
  have hnew : boolAnd (natLtB c (listLength clauses))
      (boolAnd (natLtB v variables) (incident (getClause clauses c) v)) = true := by
    rw [hc, hv, hinc]
    rfl
  unfold validMatching at hvalid ⊢
  induction owners with
  | nil =>
    rw [setOwner]
    exact (listAll_cons _ _ _).mpr ⟨hnew, rfl⟩
  | cons row rest ih =>
    cases row with
    | mk x d =>
      by_cases h : natEq x v = true
      · rw [setOwner, if_pos h]
        have hsplit := (listAll_cons _ _ _).mp hvalid
        exact (listAll_cons _ _ _).mpr ⟨hnew, hsplit.2⟩
      · rw [setOwner, if_neg h]
        have hsplit := (listAll_cons _ _ _).mp hvalid
        exact (listAll_cons _ _ _).mpr ⟨hsplit.1, ih hsplit.2⟩

theorem lookupOwner_setOwner_some (owners : Owners) (v c j : Nat)
    (h : lookupOwner owners v = some j) :
    lookupOwner (setOwner owners v c) v = some c := by
  induction owners with
  | nil => cases h
  | cons row rest ih =>
    cases row with
    | mk x d =>
      unfold lookupOwner at h
      by_cases hxv : natEq x v = true
      · rw [setOwner, if_pos hxv, lookupOwner_cons, SFT.EchoContributions.Prelude.natEq_refl, if_pos rfl]
      · rw [if_neg hxv] at h
        rw [setOwner, if_neg hxv, lookupOwner_cons, if_neg hxv]
        exact ih h

theorem setOwner_length_eq_of_some (owners : Owners) (v c j : Nat)
    (h : lookupOwner owners v = some j) :
    listLength (setOwner owners v c) = listLength owners := by
  induction owners with
  | nil => cases h
  | cons row rest ih =>
    cases row with
    | mk x d =>
      unfold lookupOwner at h
      by_cases hxv : natEq x v = true
      · rw [setOwner, if_pos hxv, listLength_cons, listLength_cons]
      · rw [if_neg hxv] at h
        rw [setOwner, if_neg hxv, listLength_cons, listLength_cons, ih h]

theorem setOwner_length_eq_of_none (owners : Owners) (v c : Nat)
    (h : lookupOwner owners v = none) :
    listLength (setOwner owners v c) = listLength owners + 1 := by
  induction owners with
  | nil => rfl
  | cons row rest ih =>
    cases row with
    | mk x d =>
      unfold lookupOwner at h
      by_cases hxv : natEq x v = true
      · rw [if_pos hxv] at h
        cases h
      · rw [if_neg hxv] at h
        rw [setOwner, if_neg hxv, listLength_cons, listLength_cons, ih h]
        exact (Nat.add_assoc 1 (listLength rest) 1).symm

theorem lookupOwner_eq_lookupFirst (owners : Owners) (v : Nat) :
    lookupOwner owners v = SFT.InformationScience.EncodingMaps.lookupFirst owners v := by
  induction owners with
  | nil => rfl
  | cons row rest ih =>
    cases row with
    | mk x c =>
      unfold lookupOwner SFT.InformationScience.EncodingMaps.lookupFirst
      by_cases h : x = v
      · have hn : natEq x v = true :=
          (SFT.EchoContributions.Prelude.natEq_true_iff x v).mpr h
        rw [if_pos h, if_pos hn]
      · have hn : ¬ natEq x v = true := by
          intro hntrue
          apply h
          exact (SFT.EchoContributions.Prelude.natEq_true_iff x v).mp hntrue
        rw [if_neg h, if_neg hn, ih]

theorem augment_length_le_fuel (fuel : Nat) :
    (∀ (clauses : List Clause) (owners : Owners) (visited : List Nat) (i : Nat)
        (owners' : Owners),
        augment clauses owners visited i fuel = some owners' →
          listLength owners' ≤ listLength owners + fuel) ∧
    (∀ (clauses : List Clause) (clause : Clause) (owners : Owners) (visited : List Nat)
        (i : Nat) (owners' : Owners),
        augmentClause clauses clause owners visited i fuel = some owners' →
          listLength owners' ≤ listLength owners + fuel) := by
  induction fuel with
  | zero =>
      constructor
      · intro clauses owners visited i owners' h
        unfold augment at h
        cases h
      · intro clauses clause owners visited i owners' h
        unfold augmentClause at h
        cases h
  | succ fuel ih =>
      constructor
      · intro clauses owners visited i owners' h
        unfold augment at h
        by_cases hi : natEq i (listLength clauses) = true
        · rw [if_pos hi] at h
          cases h
        · rw [if_neg hi] at h
          have hlen := ih.2 clauses (getClause clauses i) owners visited i owners' h
          exact Nat.le_trans hlen
            (Nat.add_le_add_left (Nat.le_succ fuel) (listLength owners))
      · intro clauses clause owners visited i owners' h
        unfold augmentClause at h
        cases clause with
        | nil => cases h
        | cons lit rest =>
            dsimp only [augmentClause] at h
            by_cases hv : listAny (fun x => natEq x lit.1) visited = true
            · rw [if_pos hv] at h
              have hlen := ih.2 clauses rest owners visited i owners' h
              exact Nat.le_trans hlen
                (Nat.add_le_add_left (Nat.le_succ fuel) (listLength owners))
            · rw [if_neg hv] at h
              cases ho : lookupOwner owners lit.1 with
              | none =>
                  rw [ho] at h
                  dsimp only at h
                  cases h
                  have hlen := setOwner_length owners lit.1 i
                  exact Nat.le_trans hlen
                    (Nat.add_le_add_left (Nat.succ_le_succ (Nat.zero_le fuel))
                      (listLength owners))
              | some j =>
                  rw [ho] at h
                  dsimp only at h
                  cases haug : augment clauses owners (lit.1 :: visited) j fuel with
                  | none =>
                      rw [haug] at h
                      dsimp only at h
                      have hlen := ih.2 clauses rest owners visited i owners' h
                      exact Nat.le_trans hlen
                        (Nat.add_le_add_left (Nat.le_succ fuel) (listLength owners))
                  | some owners'' =>
                      rw [haug] at h
                      dsimp only at h
                      cases h
                      have hrec := ih.1 clauses owners (lit.1 :: visited) j owners'' haug
                      have hset := setOwner_length owners'' lit.1 i
                      rw [← Nat.add_assoc]
                      exact Nat.le_trans hset (Nat.add_le_add_right hrec 1)

theorem listFoldl_augment_length_le (clauses : List Clause) (fuel : Nat)
    (xs : List Nat) (owners : Owners) :
    listLength (listFoldl
      (fun owners i => match augment clauses owners [] i fuel with
        | none => owners
        | some owners' => owners') owners xs) ≤
      listLength owners + listLength xs * fuel := by
  induction xs generalizing owners with
  | nil =>
      dsimp only [listFoldl]
      rw [listLength_nil, Nat.zero_mul, Nat.add_zero]
      exact Nat.le_refl _
  | cons i xs ih =>
      have hstep : listLength
          (match augment clauses owners [] i fuel with
            | none => owners
            | some owners' => owners') ≤ listLength owners + fuel := by
        cases haug : augment clauses owners [] i fuel with
        | none =>
            dsimp only
            exact nat_le_add_right _ _
        | some owners' =>
            dsimp only
            exact (augment_length_le_fuel fuel).1 clauses owners [] i owners' haug
      have ih' := ih
        (match augment clauses owners [] i fuel with
          | none => owners
          | some owners' => owners')
      have htrans := Nat.add_le_add_right hstep (listLength xs * fuel)
      have hfinal := Nat.le_trans ih' htrans
      dsimp only [listFoldl]
      rw [listLength_cons,
        SFT.EchoContributions.Prelude.nat_add_mul,
        SFT.EchoContributions.NatPrelude.nat_one_mul,
        ← Nat.add_assoc]
      exact hfinal

theorem matchingSize_length_le (clauses : List Clause) :
    listLength (matchingSize clauses) ≤
      listLength (natRange (listLength clauses)) * matchingFuel clauses := by
  unfold matchingSize
  have h := listFoldl_augment_length_le clauses (matchingFuel clauses)
    (natRange (listLength clauses)) []
  rw [listLength_nil, Nat.zero_add] at h
  exact h

theorem natRangeAux_length (n : Nat) (acc : List Nat) :
    listLength (SFT.EchoContributions.Prelude.natRangeAux n acc) = listLength acc + n := by
  induction n generalizing acc with
  | zero =>
      dsimp only [SFT.EchoContributions.Prelude.natRangeAux]
      rw [Nat.add_zero]
  | succ n ih =>
      have h := ih (n :: acc)
      dsimp only [SFT.EchoContributions.Prelude.natRangeAux]
      rw [h, listLength_cons]
      calc
        (1 + listLength acc) + n = 1 + (listLength acc + n) := Nat.add_assoc _ _ _
        _ = (listLength acc + n) + 1 := Nat.add_comm _ _
        _ = listLength acc + (n + 1) := Nat.add_assoc _ _ _

theorem natRange_length (n : Nat) : listLength (natRange n) = n := by
  unfold natRange
  have h := natRangeAux_length n []
  rw [listLength_nil, Nat.zero_add] at h
  exact h

theorem matchingSize_length_le_clauses (clauses : List Clause) :
    listLength (matchingSize clauses) ≤
      listLength clauses * matchingFuel clauses := by
  have h := matchingSize_length_le clauses
  rw [natRange_length] at h
  exact h

theorem matchingSize_length_le_cubic (clauses : List Clause) :
    listLength (matchingSize clauses) ≤
      listLength clauses * ((listLength clauses + 1) * (listLength clauses + 1)) := by
  exact matchingSize_length_le_clauses clauses

theorem natLtB_eq_true_iff (a b : Nat) : natLtB a b = true ↔ a < b := by
  induction a generalizing b with
  | zero =>
      cases b with
      | zero =>
          constructor
          · intro h
            cases h
          · intro h
            exact False.elim (Nat.not_lt_zero 0 h)
      | succ b =>
          constructor
          · intro h
            exact Nat.zero_lt_succ _
          · intro h
            rfl
  | succ a ih =>
      cases b with
      | zero =>
          constructor
          · intro h
            cases h
          · intro h
            exact False.elim (Nat.not_lt_zero _ h)
      | succ b =>
          dsimp only [SFT.EchoContributions.Prelude.natLtB]
          constructor
          · intro h
            exact Nat.succ_lt_succ ((ih b).mp h)
          · intro h
            exact (ih b).mpr (Nat.lt_of_succ_lt_succ h)

def clausesVariablesBound (clauses : List Clause) (variables : Nat) : Bool :=
  listAll (fun c => listAll (fun lit => natLtB lit.1 variables) c) clauses

theorem getClause_mem (clauses : List Clause) (i : Nat)
    (hi : i < listLength clauses) : getClause clauses i ∈ clauses := by
  induction clauses generalizing i with
  | nil =>
      exact False.elim (Nat.not_lt_zero i hi)
  | cons c cs ih =>
      cases i with
      | zero => exact List.Mem.head _
      | succ i =>
          have hi' : i < listLength cs := by
            rw [listLength_cons] at hi
            rw [Nat.add_comm 1 (listLength cs)] at hi
            exact Nat.lt_of_succ_lt_succ hi
          exact List.Mem.tail _ (ih i hi')

theorem natLtB_of_mem_getClause (clauses : List Clause) (variables i : Nat)
    (hbound : clausesVariablesBound clauses variables = true)
    (hi : i < listLength clauses) (lit : Literal)
    (hlit : lit ∈ getClause clauses i) : natLtB lit.1 variables = true := by
  have hmem : getClause clauses i ∈ clauses := getClause_mem clauses i hi
  have hall := listAll_mem hbound hmem
  exact listAll_mem hall hlit

theorem incident_of_mem (clause : Clause) (lit : Literal) (hlit : lit ∈ clause) :
    incident clause lit.1 = true := by
  unfold incident
  apply (SFT.EchoContributions.NatPrelude.listAny_true_iff
    (fun x => natEq x.1 lit.1) clause).mpr
  exact ⟨lit, hlit, SFT.EchoContributions.Prelude.natEq_refl _⟩

theorem getClause_eq_nil_of_ge (clauses : List Clause) (i : Nat)
    (hi : listLength clauses ≤ i) : getClause clauses i = [] := by
  induction clauses generalizing i with
  | nil => rfl
  | cons c cs ih =>
      cases i with
      | zero =>
          rw [listLength_cons] at hi
          rw [Nat.add_comm 1 (listLength cs)] at hi
          exact False.elim (Nat.not_succ_le_zero _ hi)
      | succ i =>
          have hi' : listLength cs ≤ i := by
            rw [listLength_cons] at hi
            rw [Nat.add_comm 1 (listLength cs)] at hi
            exact Nat.le_of_succ_le_succ hi
          dsimp only [getClause]
          exact ih i hi'

theorem augmentClause_nil (clauses : List Clause) (owners : Owners)
    (visited : List Nat) (i fuel : Nat) :
    augmentClause clauses [] owners visited i fuel = none := by
  cases fuel with
  | zero => rfl
  | succ fuel => rfl

theorem augment_eq_none_of_ge (clauses : List Clause) (owners : Owners)
    (visited : List Nat) (j fuel : Nat) (hge : listLength clauses ≤ j) :
    augment clauses owners visited j fuel = none := by
  cases fuel with
  | zero => rfl
  | succ fuel =>
      dsimp only [augment]
      by_cases heq : natEq j (listLength clauses) = true
      · rw [if_pos heq]
      · rw [if_neg heq]
        have hnil : getClause clauses j = [] := getClause_eq_nil_of_ge clauses j hge
        rw [hnil]
        exact augmentClause_nil clauses owners visited j fuel

theorem augment_valid_and_augmentClause_valid (fuel : Nat) :
    (∀ (clauses : List Clause) (variables : Nat) (owners : Owners) (visited : List Nat)
        (i : Nat) (owners' : Owners),
        validMatching clauses variables owners = true →
        clausesVariablesBound clauses variables = true →
        i < listLength clauses →
        augment clauses owners visited i fuel = some owners' →
        validMatching clauses variables owners' = true) ∧
    (∀ (clauses : List Clause) (variables : Nat) (clause : Clause) (owners : Owners)
        (visited : List Nat) (i : Nat) (owners' : Owners),
        validMatching clauses variables owners = true →
        clausesVariablesBound clauses variables = true →
        i < listLength clauses →
        (∀ lit, lit ∈ clause → lit ∈ getClause clauses i) →
        augmentClause clauses clause owners visited i fuel = some owners' →
        validMatching clauses variables owners' = true) := by
  induction fuel with
  | zero =>
      constructor
      · intro clauses variables owners visited i owners' hvalid hbound hi h
        unfold augment at h
        cases h
      · intro clauses variables clause owners visited i owners' hvalid hbound hi hsub h
        unfold augmentClause at h
        cases h
  | succ fuel ih =>
      constructor
      · intro clauses variables owners visited i owners' hvalid hbound hi h
        unfold augment at h
        by_cases hieq : natEq i (listLength clauses) = true
        · have heq : i = listLength clauses :=
            (SFT.EchoContributions.Prelude.natEq_true_iff _ _).mp hieq
          rw [heq] at hi
          exact False.elim (Nat.lt_irrefl _ hi)
        · rw [if_neg hieq] at h
          have hinc : ∀ lit, lit ∈ getClause clauses i → lit ∈ getClause clauses i := by
            intro lit hlit
            exact hlit
          exact ih.2 clauses variables (getClause clauses i) owners visited i owners'
            hvalid hbound hi hinc h
      · intro clauses variables clause owners visited i owners' hvalid hbound hi hsub h
        unfold augmentClause at h
        cases clause with
        | nil => cases h
        | cons lit rest =>
            dsimp only [augmentClause] at h
            by_cases hv : listAny (fun x => natEq x lit.1) visited = true
            · rw [if_pos hv] at h
              have hsubRest : ∀ x, x ∈ rest → x ∈ getClause clauses i := by
                intro x hx
                exact hsub x (List.Mem.tail _ hx)
              exact ih.2 clauses variables rest owners visited i owners'
                hvalid hbound hi hsubRest h
            · rw [if_neg hv] at h
              cases ho : lookupOwner owners lit.1 with
              | none =>
                  rw [ho] at h
                  dsimp only at h
                  cases h
                  exact setOwner_valid clauses variables owners hvalid lit.1 i
                    (natLtB_of_mem_getClause clauses variables i hbound hi lit
                      (hsub lit (List.Mem.head _)))
                    ((natLtB_eq_true_iff _ _).mpr hi)
                    (incident_of_mem _ _ (hsub lit (List.Mem.head _)))
              | some j =>
                  rw [ho] at h
                  dsimp only at h
                  cases haug : augment clauses owners (lit.1 :: visited) j fuel with
                  | none =>
                      rw [haug] at h
                      dsimp only at h
                      have hsubRest : ∀ x, x ∈ rest → x ∈ getClause clauses i := by
                        intro x hx
                        exact hsub x (List.Mem.tail _ hx)
                      exact ih.2 clauses variables rest owners visited i owners'
                        hvalid hbound hi hsubRest h
                  | some owners'' =>
                      rw [haug] at h
                      dsimp only at h
                      cases h
                      by_cases hj : j < listLength clauses
                      · have hrec := ih.1 clauses variables owners (lit.1 :: visited) j owners''
                          hvalid hbound hj haug
                        exact setOwner_valid clauses variables owners'' hrec lit.1 i
                          (natLtB_of_mem_getClause clauses variables i hbound hi lit
                            (hsub lit (List.Mem.head _)))
                          ((natLtB_eq_true_iff i (listLength clauses)).mpr hi)
                          (incident_of_mem _ _ (hsub lit (List.Mem.head _)))
                      · have hge : listLength clauses ≤ j := Nat.le_of_not_gt hj
                        have hnone := augment_eq_none_of_ge clauses owners (lit.1 :: visited) j fuel hge
                        rw [haug] at hnone
                        cases hnone

theorem natRangeAux_lt_of_mem (n : Nat) (acc : List Nat) (i : Nat)
    (h : i ∈ SFT.EchoContributions.Prelude.natRangeAux n acc) : i ∈ acc ∨ i < n := by
  induction n generalizing acc with
  | zero =>
      dsimp only [SFT.EchoContributions.Prelude.natRangeAux] at h
      exact Or.inl h
  | succ n ih =>
      dsimp only [SFT.EchoContributions.Prelude.natRangeAux] at h
      have h' := ih (n :: acc) h
      cases h' with
      | inl hmem =>
          cases hmem with
          | head =>
              exact Or.inr (Nat.lt_succ_self _)
          | tail _ hmem => exact Or.inl hmem
      | inr hlt => exact Or.inr (Nat.lt_trans hlt (Nat.lt_succ_self n))

theorem natRange_lt_of_mem (n i : Nat) (h : i ∈ natRange n) : i < n := by
  dsimp only [natRange] at h
  have h' := natRangeAux_lt_of_mem n [] i h
  cases h' with
  | inl hmem => cases hmem
  | inr hlt => exact hlt

theorem listFoldl_augment_valid (clauses : List Clause) (variables : Nat) :
    ∀ (xs : List Nat) (owners : Owners),
      validMatching clauses variables owners = true →
      clausesVariablesBound clauses variables = true →
      (∀ i, i ∈ xs → i < listLength clauses) →
      validMatching clauses variables
        (listFoldl
          (fun owners i => match augment clauses owners [] i (matchingFuel clauses) with
            | none => owners
            | some owners' => owners') owners xs) = true := by
  intro xs
  induction xs with
  | nil =>
      intro owners hvalid hbound hxs
      dsimp only [listFoldl]
      exact hvalid
  | cons i xs ih =>
      intro owners hvalid hbound hxs
      have hi : i < listLength clauses := hxs i (List.Mem.head _)
      have hxs' : ∀ j, j ∈ xs → j < listLength clauses := by
        intro j hj
        exact hxs j (List.Mem.tail _ hj)
      have hstep_valid : validMatching clauses variables
          (match augment clauses owners [] i (matchingFuel clauses) with
            | none => owners
            | some owners' => owners') = true := by
        cases haug : augment clauses owners [] i (matchingFuel clauses) with
        | none =>
            dsimp only
            exact hvalid
        | some owners' =>
            dsimp only
            exact (augment_valid_and_augmentClause_valid (matchingFuel clauses)).1
              clauses variables owners [] i owners' hvalid hbound hi haug
      have ih' := ih
        (match augment clauses owners [] i (matchingFuel clauses) with
          | none => owners
          | some owners' => owners') hstep_valid hbound hxs'
      dsimp only [listFoldl]
      exact ih'

theorem matchingSize_valid (clauses : List Clause) (variables : Nat)
    (hbound : clausesVariablesBound clauses variables = true) :
    validMatching clauses variables (matchingSize clauses) = true := by
  unfold matchingSize
  apply listFoldl_augment_valid clauses variables (natRange (listLength clauses)) []
  · unfold validMatching
    exact SFT.EchoContributions.Prelude.listAll_nil _
  · exact hbound
  · intro i hi
    exact natRange_lt_of_mem (listLength clauses) i hi

theorem natLtB_mono {a b c : Nat} (h : natLtB a b = true) (hbc : b ≤ c) :
    natLtB a c = true := by
  have hab : a < b := (natLtB_eq_true_iff _ _).mp h
  exact (natLtB_eq_true_iff _ _).mpr (Nat.lt_of_lt_of_le hab hbc)

theorem boolAnd_eq_true_iff (a b : Bool) : boolAnd a b = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

theorem validEntry_mono_variables (clauses : List Clause) (old new : Nat)
    (row : MatchEntry) (hle : old ≤ new)
    (h : boolAnd (natLtB row.2 (listLength clauses))
      (boolAnd (natLtB row.1 old) (incident (getClause clauses row.2) row.1)) = true) :
    boolAnd (natLtB row.2 (listLength clauses))
      (boolAnd (natLtB row.1 new) (incident (getClause clauses row.2) row.1)) = true := by
  have houter := (boolAnd_eq_true_iff _ _).mp h
  have hc : natLtB row.2 (listLength clauses) = true := houter.1
  have hinner := (boolAnd_eq_true_iff _ _).mp houter.2
  have hv : natLtB row.1 old = true := hinner.1
  have hi : incident (getClause clauses row.2) row.1 = true := hinner.2
  have hnew := natLtB_mono hv hle
  apply (boolAnd_eq_true_iff _ _).mpr
  exact ⟨hc, (boolAnd_eq_true_iff _ _).mpr ⟨hnew, hi⟩⟩

theorem validMatching_mono_variables (clauses : List Clause) (old new : Nat) (owners : Owners)
    (hle : old ≤ new) (h : validMatching clauses old owners = true) :
    validMatching clauses new owners = true := by
  induction owners with
  | nil => exact h
  | cons row rest ih =>
      unfold validMatching at h ⊢
      have hsplit := (listAll_cons _ _ _).mp h
      exact (listAll_cons _ _ _).mpr
        ⟨validEntry_mono_variables clauses old new row hle hsplit.1, ih hsplit.2⟩

theorem validMatching_append (clauses : List Clause) (variables : Nat) :
    ∀ (owners1 owners2 : Owners),
      validMatching clauses variables owners1 = true →
      validMatching clauses variables owners2 = true →
      validMatching clauses variables (owners1 ++ owners2) = true := by
  intro owners1
  induction owners1 with
  | nil =>
      intro owners2 h1 h2
      exact h2
  | cons row rest ih =>
      intro owners2 h1 h2
      unfold validMatching at h1 ⊢
      have hsplit := (listAll_cons _ _ _).mp h1
      exact (listAll_cons _ _ _).mpr ⟨hsplit.1, ih owners2 hsplit.2 h2⟩

theorem getClause_append_left (xs ys : List Clause) (i : Nat)
    (hi : i < listLength xs) : getClause (xs ++ ys) i = getClause xs i := by
  induction xs generalizing i with
  | nil => exact False.elim (Nat.not_lt_zero i hi)
  | cons x xs ih =>
      cases i with
      | zero => rfl
      | succ i =>
          have hi' : i < listLength xs := by
            rw [listLength_cons] at hi
            rw [Nat.add_comm 1 (listLength xs)] at hi
            exact Nat.lt_of_succ_lt_succ hi
          dsimp only [getClause]
          exact ih i hi'

theorem getClause_append_right (xs ys : List Clause) (r : Nat)
    (hr : r < listLength ys) :
    getClause (xs ++ ys) (listLength xs + r) = getClause ys r := by
  induction xs generalizing r with
  | nil =>
      rw [listLength_nil, Nat.zero_add]
      rfl
  | cons x xs ih =>
      have h := ih r hr
      rw [listLength_cons, Nat.add_assoc, Nat.add_comm 1 (listLength xs + r)]
      exact h

theorem getClause_map (xs : List Clause) (f : Clause → Clause) (r : Nat)
    (hr : r < listLength xs) : getClause (xs.map f) r = f (getClause xs r) := by
  induction xs generalizing r with
  | nil => exact False.elim (Nat.not_lt_zero r hr)
  | cons c cs ih =>
      cases r with
      | zero => rfl
      | succ r =>
          have hr' : r < listLength cs := by
            rw [listLength_cons] at hr
            rw [Nat.add_comm 1 (listLength cs)] at hr
            exact Nat.lt_of_succ_lt_succ hr
          dsimp only [getClause, List.map]
          exact ih r hr'

theorem listLength_append_local {α : Type} (xs ys : List α) :
    listLength (xs ++ ys) = listLength xs + listLength ys := by
  induction xs with
  | nil =>
      change listLength ys = 0 + listLength ys
      rw [Nat.zero_add]
  | cons x xs ih =>
      change 1 + listLength (xs ++ ys) = (1 + listLength xs) + listLength ys
      rw [ih, Nat.add_assoc]

theorem listLength_map_local {α β : Type} (f : α → β) (xs : List α) :
    listLength (xs.map f) = listLength xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      change 1 + listLength (xs.map f) = 1 + listLength xs
      rw [ih]

def shiftClause (offset : Nat) (c : Clause) : Clause :=
  c.map (fun (i,b) => (i+offset,b))

def tripleClauses : List Clause :=
  [[(0,true),(1,true),(2,true)],
   [(0,true),(1,true),(2,false)],
   [(0,true),(1,false),(2,true)],
   [(0,true),(1,false),(2,false)],
   [(0,false),(1,true),(2,true)],
   [(0,false),(1,true),(2,false)],
   [(0,false),(1,false),(2,true)]]

def disjointTriples : Nat → List Clause
  | 0 => []
  | t+1 => disjointTriples t ++ (tripleClauses.map (shiftClause (3*t)))

def tripleMatching : Nat → Owners
  | 0 => []
  | t+1 => tripleMatching t ++ [(3*t,7*t),(3*t+1,7*t+1),(3*t+2,7*t+2)]

theorem listLength_tripleClauses : listLength tripleClauses = 7 := by decide

theorem listLength_disjointTriples (t : Nat) :
    listLength (disjointTriples t) = 7*t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      dsimp only [disjointTriples]
      rw [listLength_append_local, listLength_map_local, ih, listLength_tripleClauses]
      rw [Nat.mul_succ]

theorem listLength_tripleMatching (t : Nat) :
    listLength (tripleMatching t) = 3*t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      dsimp only [tripleMatching]
      rw [listLength_append_local, ih]
      have hlen : listLength [(3*t,7*t),(3*t+1,7*t+1),(3*t+2,7*t+2)] = 3 := by rfl
      rw [hlen, Nat.mul_succ]

theorem getClause_disjointTriples_old (t i : Nat)
    (hi : i < listLength (disjointTriples t)) :
    getClause (disjointTriples (t+1)) i = getClause (disjointTriples t) i := by
  dsimp only [disjointTriples]
  exact getClause_append_left _ _ i hi

theorem getClause_disjointTriples_new (t r : Nat) (hr : r < 7) :
    getClause (disjointTriples (t+1)) (7*t+r) =
      shiftClause (3*t) (getClause tripleClauses r) := by
  have hlen : listLength (disjointTriples t) = 7*t := listLength_disjointTriples t
  have hmap : listLength (tripleClauses.map (shiftClause (3*t))) = 7 := by
    rw [listLength_map_local, listLength_tripleClauses]
  have hr' : r < listLength (tripleClauses.map (shiftClause (3*t))) := by
    rw [hmap]
    exact hr
  dsimp only [disjointTriples]
  rw [← hlen]
  have happend := getClause_append_right (disjointTriples t)
    (tripleClauses.map (shiftClause (3*t))) r hr'
  rw [happend]
  have hget := getClause_map tripleClauses (shiftClause (3*t)) r (by
    rw [listLength_tripleClauses]
    exact hr)
  exact hget

theorem triple_variable_mem (r : Nat) (hr : r < 3) :
    ∃ b : Bool, (r,b) ∈ getClause tripleClauses r := by
  cases r with
  | zero =>
      exact ⟨true, by
        dsimp only [getClause, tripleClauses]
        exact List.Mem.head _⟩
  | succ r =>
      cases r with
      | zero =>
          exact ⟨true, by
            dsimp only [getClause, tripleClauses]
            exact List.Mem.tail _ (List.Mem.head _)⟩
      | succ r =>
          cases r with
          | zero =>
              exact ⟨true, by
                dsimp only [getClause, tripleClauses]
                exact List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))⟩
          | succ r =>
              have hzero : r < 0 := by
                exact Nat.lt_of_succ_lt_succ
                  (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ hr))
              exact False.elim (Nat.not_lt_zero r hzero)

theorem mem_shiftClause (offset : Nat) (c : Clause) (lit : Literal)
    (h : lit ∈ c) : (lit.1+offset,lit.2) ∈ shiftClause offset c := by
  induction c generalizing lit with
  | nil => cases h
  | cons x xs ih =>
      cases h with
      | head =>
          dsimp only [shiftClause, List.map]
          exact List.Mem.head _
      | tail _ h =>
          dsimp only [shiftClause, List.map]
          exact List.Mem.tail _ (ih lit h)

theorem incident_shifted_triple (t r : Nat) (hr : r < 3) :
    incident (shiftClause (3*t) (getClause tripleClauses r)) (3*t+r) = true := by
  obtain ⟨b, hb⟩ := triple_variable_mem r hr
  have hmem := mem_shiftClause (3*t) (getClause tripleClauses r) (r,b) hb
  have hmem' : (3*t+r,b) ∈ shiftClause (3*t) (getClause tripleClauses r) := by
    rw [← Nat.add_comm r (3*t)]
    exact hmem
  exact incident_of_mem _ _ hmem'

theorem validEntry_mono_clauses (clauses1 clauses2 : List Clause) (variables : Nat)
    (row : MatchEntry) (hlen : listLength clauses1 ≤ listLength clauses2)
    (hget : ∀ i, i < listLength clauses1 → getClause clauses2 i = getClause clauses1 i)
    (h : boolAnd (natLtB row.2 (listLength clauses1))
      (boolAnd (natLtB row.1 variables) (incident (getClause clauses1 row.2) row.1)) = true) :
    boolAnd (natLtB row.2 (listLength clauses2))
      (boolAnd (natLtB row.1 variables) (incident (getClause clauses2 row.2) row.1)) = true := by
  have houter := (boolAnd_eq_true_iff _ _).mp h
  have hc1 : natLtB row.2 (listLength clauses1) = true := houter.1
  have hinner := (boolAnd_eq_true_iff _ _).mp houter.2
  have hv : natLtB row.1 variables = true := hinner.1
  have hi : incident (getClause clauses1 row.2) row.1 = true := hinner.2
  have hc2 : natLtB row.2 (listLength clauses2) = true := by
    apply (natLtB_eq_true_iff _ _).mpr
    exact Nat.lt_of_lt_of_le ((natLtB_eq_true_iff _ _).mp hc1) hlen
  have hget' := hget row.2 ((natLtB_eq_true_iff _ _).mp hc1)
  apply (boolAnd_eq_true_iff _ _).mpr
  apply And.intro hc2
  apply (boolAnd_eq_true_iff _ _).mpr
  apply And.intro hv
  rw [← hget'] at hi
  exact hi

theorem validMatching_mono_clauses (clauses1 clauses2 : List Clause) (variables : Nat)
    (owners : Owners) (hlen : listLength clauses1 ≤ listLength clauses2)
    (hget : ∀ i, i < listLength clauses1 → getClause clauses2 i = getClause clauses1 i)
    (h : validMatching clauses1 variables owners = true) :
    validMatching clauses2 variables owners = true := by
  induction owners with
  | nil => exact h
  | cons row rest ih =>
      unfold validMatching at h ⊢
      have hsplit := (listAll_cons _ _ _).mp h
      exact (listAll_cons _ _ _).mpr
        ⟨validEntry_mono_clauses clauses1 clauses2 variables row hlen hget hsplit.1,
         ih hsplit.2⟩

theorem validMatching_tripleEntry (t r : Nat) (hr : r < 3) :
    boolAnd (natLtB (7*t+r) (listLength (disjointTriples (t+1))))
      (boolAnd (natLtB (3*t+r) (3*(t+1)))
        (incident (getClause (disjointTriples (t+1)) (7*t+r)) (3*t+r))) = true := by
  apply (boolAnd_eq_true_iff _ _).mpr
  constructor
  · apply (natLtB_eq_true_iff _ _).mpr
    rw [listLength_disjointTriples, Nat.mul_succ]
    exact Nat.add_lt_add_left (Nat.lt_trans hr (by decide)) (7*t)
  · apply (boolAnd_eq_true_iff _ _).mpr
    constructor
    · apply (natLtB_eq_true_iff _ _).mpr
      rw [Nat.mul_succ]
      exact Nat.add_lt_add_left hr (3*t)
    · have hr7 : r < 7 := Nat.lt_trans hr (by decide)
      have hget := getClause_disjointTriples_new t r hr7
      rw [hget]
      exact incident_shifted_triple t r hr

theorem validMatching_tripleComponent (t : Nat) :
    validMatching (disjointTriples (t+1)) (3*(t+1))
      [(3*t,7*t),(3*t+1,7*t+1),(3*t+2,7*t+2)] = true := by
  unfold validMatching
  apply (listAll_cons _ _ _).mpr
  constructor
  · exact validMatching_tripleEntry t 0 (by decide)
  · apply (listAll_cons _ _ _).mpr
    constructor
    · exact validMatching_tripleEntry t 1 (by decide)
    · apply (listAll_cons _ _ _).mpr
      constructor
      · exact validMatching_tripleEntry t 2 (by decide)
      · exact SFT.EchoContributions.Prelude.listAll_nil _

theorem tripleMatching_valid (t : Nat) :
    validMatching (disjointTriples t) (3*t) (tripleMatching t) = true := by
  induction t with
  | zero =>
      unfold validMatching
      exact SFT.EchoContributions.Prelude.listAll_nil _
  | succ t ih =>
      dsimp only [tripleMatching, disjointTriples]
      apply validMatching_append
      · have hlen : listLength (disjointTriples t) ≤ listLength (disjointTriples (t+1)) := by
          rw [listLength_disjointTriples, listLength_disjointTriples, Nat.mul_succ]
          exact nat_le_add_right _ _
        have hget : ∀ i, i < listLength (disjointTriples t) →
            getClause (disjointTriples (t+1)) i = getClause (disjointTriples t) i := by
          intro i hi
          exact getClause_disjointTriples_old t i hi
        have holdClauses := validMatching_mono_clauses (disjointTriples t)
          (disjointTriples (t+1)) (3*t) (tripleMatching t) hlen hget ih
        have hle : 3*t ≤ 3*(t+1) := by
          rw [Nat.mul_succ]
          exact nat_le_add_right _ _
        exact validMatching_mono_variables (disjointTriples (t+1)) (3*t) (3*(t+1))
          (tripleMatching t) hle holdClauses
      · exact validMatching_tripleComponent t

theorem deficiency_disjointTriples_add (t : Nat) :
    listLength (disjointTriples t) = listLength (tripleMatching t) + 4*t := by
  rw [listLength_disjointTriples, listLength_tripleMatching]
  rw [Nat.add_comm (3*t) (4*t)]
  rw [← SFT.EchoContributions.Prelude.nat_add_mul]

theorem matchingSize_disjointTriples_one : listLength (matchingSize (disjointTriples 1)) = 3 := by decide

theorem matchingSize_disjointTriples_two : listLength (matchingSize (disjointTriples 2)) = 6 := by decide

theorem matchingSize_disjointTriples_three : listLength (matchingSize (disjointTriples 3)) = 9 := by decide

theorem matchingSize_disjointTriples_four : listLength (matchingSize (disjointTriples 4)) = 12 := by decide

theorem matchingSize_disjointTriples_one_eq : listLength (matchingSize (disjointTriples 1)) = listLength (tripleMatching 1) := by decide

end SFT.EchoContributions.Matching
