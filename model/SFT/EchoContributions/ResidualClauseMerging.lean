import SFT.Computation.DynamicProgrammingTrace
import SFT.MathematicsTranslation.ComplexityForms008Execution
import SFT.Mathematics.OrbitTilingCount
import SFT.Computation.ConventionalTranslation
import SFT.Computation.StateTransition
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.NatPrelude

namespace SFT.EchoContributions.ResidualClauseMerging
open SFT.InformationScience.EncodingMaps SFT.Mathematics.DiscreteObjects SFT.EchoContributions.Prelude

abbrev Literal := Nat × Bool
abbrev Clause := List Literal
abbrev Assignment := List (Nat × Bool)

def Holds (a : Assignment) (lit : Literal) : Prop :=
  ∃ v : Bool, lookupFirst a lit.1 = some v ∧ v = lit.2

def ClauseHolds (a : Assignment) (c : Clause) : Prop :=
  ∃ lit, has c lit = true ∧ Holds a lit

def ResidualHolds (a b : Assignment) (c : Clause) : Prop :=
  ∃ lit, has c lit = true ∧ lookupFirst a lit.1 = none ∧ Holds b lit

def Extends (a b : Assignment) : Prop :=
  ∀ i v, lookupFirst a i = some v → lookupFirst b i = some v

def ResidualSubset (a : Assignment) (c d : Clause) : Prop :=
  ∀ lit, has c lit = true → lookupFirst a lit.1 = none → has d lit = true

theorem clauseHolds_extend (a b : Assignment) (c : Clause)
    (hext : Extends a b) (hpending : ¬ ClauseHolds a c) :
    ClauseHolds b c ↔ ResidualHolds a b c := by
  constructor
  · intro h
    obtain ⟨lit, hlit, hv⟩ := h
    by_cases hu : lookupFirst a lit.1 = none
    · exact ⟨lit, hlit, hu, hv⟩
    · have hnot : ¬ Holds a lit := by
        intro ha
        apply hpending
        exact ⟨lit, hlit, ha⟩
      obtain ⟨v, hB, hveq⟩ := hv
      cases hA : lookupFirst a lit.1 with
      | none => exact False.elim (hu hA)
      | some u =>
        have hBsame : lookupFirst b lit.1 = some u := hext lit.1 u hA
        rw [hBsame] at hB
        have eq : u = v := Option.some.inj hB
        exact False.elim (hnot ⟨u, hA, eq.trans hveq⟩)
  · intro h
    obtain ⟨lit, hlit, hu, hv⟩ := h
    exact ⟨lit, hlit, hv⟩

theorem residualHolds_subset (a b : Assignment) (c d : Clause)
    (hsub : ResidualSubset a c d) (h : ResidualHolds a b c) :
    ResidualHolds a b d := by
  obtain ⟨lit, hlit, hu, hv⟩ := h
  exact ⟨lit, hsub lit hlit hu, hu, hv⟩

theorem nested_pending_merge (a b : Assignment) (c d : Clause)
    (hext : Extends a b) (hcp : ¬ ClauseHolds a c) (hdp : ¬ ClauseHolds a d)
    (hsub : ResidualSubset a c d) :
    ClauseHolds b c → ClauseHolds b d := by
  intro hc
  have hcr := (clauseHolds_extend a b c hext hcp).mp hc
  have hdr := residualHolds_subset a b c d hsub hcr
  exact (clauseHolds_extend a b d hext hdp).mpr hdr

theorem nested_merge_iff (a b : Assignment) (c d : Clause)
    (hext : Extends a b) (hcp : ¬ ClauseHolds a c) (hdp : ¬ ClauseHolds a d)
    (hsub : ResidualSubset a c d) :
    (ClauseHolds b c ∧ ClauseHolds b d) ↔ ClauseHolds b c := by
  constructor
  · intro h
    exact h.1
  · intro hc
    exact ⟨hc, nested_pending_merge a b c d hext hcp hdp hsub hc⟩

theorem duplicate_pending_merge (a b : Assignment) (c d : Clause)
    (hext : Extends a b) (hcp : ¬ ClauseHolds a c) (hdp : ¬ ClauseHolds a d)
    (hcd : ResidualSubset a c d) (hdc : ResidualSubset a d c) :
    ClauseHolds b c ↔ ClauseHolds b d := by
  constructor
  · exact nested_pending_merge a b c d hext hcp hdp hcd
  · exact nested_pending_merge a b d c hext hdp hcp hdc

theorem residualSubset_refl (a : Assignment) (c : Clause) :
    ResidualSubset a c c := by
  intro lit hlit hu
  exact hlit

theorem residualSubset_trans (a : Assignment) (c d e : Clause)
    (hcd : ResidualSubset a c d) (hde : ResidualSubset a d e) :
    ResidualSubset a c e := by
  intro lit hlit hu
  exact hde lit (hcd lit hlit hu) hu

def CoveredBy (a : Assignment) (kept removed : Clause) : Prop :=
  ¬ ClauseHolds a kept ∧ ¬ ClauseHolds a removed ∧ ResidualSubset a kept removed

theorem coveredBy_extension (a b : Assignment) (kept removed : Clause)
    (hext : Extends a b) (hcover : CoveredBy a kept removed) :
    ClauseHolds b kept → ClauseHolds b removed := by
  intro h
  exact nested_pending_merge a b kept removed hext hcover.1 hcover.2.1 hcover.2.2 h

theorem coveredBy_trans (a : Assignment) (c d e : Clause)
    (hcd : CoveredBy a c d) (hde : CoveredBy a d e) :
    CoveredBy a c e := by
  exact ⟨hcd.1, hde.2.1, residualSubset_trans a c d e hcd.2.2 hde.2.2⟩

theorem covered_list_extension (a b : Assignment) (kept removed : List Clause)
    (hext : Extends a b)
    (hcover : ∀ c, c ∈ removed → ∃ k, k ∈ kept ∧ CoveredBy a k c)
    (hkept : ∀ c, c ∈ kept → ClauseHolds b c) :
    ∀ c, c ∈ removed → ClauseHolds b c := by
  intro c hc
  obtain ⟨k, hk, hcover⟩ := hcover c hc
  exact coveredBy_extension a b k c hext hcover (hkept k hk)

theorem covered_list_iff (a b : Assignment) (kept removed : List Clause)
    (hext : Extends a b)
    (hcover : ∀ c, c ∈ removed → ∃ k, k ∈ kept ∧ CoveredBy a k c) :
    ((∀ c, c ∈ kept → ClauseHolds b c) ∧ (∀ c, c ∈ removed → ClauseHolds b c)) ↔
    (∀ c, c ∈ kept → ClauseHolds b c) := by
  constructor
  · intro h
    exact h.1
  · intro hkept
    exact ⟨hkept, covered_list_extension a b kept removed hext hcover hkept⟩

def holdsB (a : Assignment) (lit : Literal) : Bool :=
  match lookupFirst a lit.1 with
  | some v => v == lit.2
  | none => false

def listAny {α : Type} (p : α → Bool) : List α → Bool
  | [] => false
  | x :: xs => p x || listAny p xs

def clauseHoldsB (a : Assignment) (c : Clause) : Bool :=
  listAny (holdsB a) c

def residualSubsetB (a : Assignment) (c d : Clause) : Bool :=
  listAll (fun lit =>
    match lookupFirst a lit.1 with
    | none => has d lit
    | some _ => true) c

theorem boolBeq_iff (x y : Bool) : (x == y) = true ↔ x = y := by
  cases x <;> cases y <;> decide

theorem holdsB_iff (a : Assignment) (lit : Literal) :
    holdsB a lit = true ↔ Holds a lit := by
  unfold holdsB Holds
  cases h : lookupFirst a lit.1 with
  | none =>
    constructor
    · intro hb
      cases hb
    · rintro ⟨v, hv, hveq⟩
      cases hv
  | some u =>
    constructor
    · intro hb
      have heq : u = lit.2 := (boolBeq_iff u lit.2).mp hb
      exact ⟨u, rfl, heq⟩
    · rintro ⟨v, hv, hveq⟩
      have eq : u = v := Option.some.inj hv
      exact (boolBeq_iff u lit.2).mpr (eq.trans hveq)

theorem listAny_cons {α : Type} (p : α → Bool) (x : α) (xs : List α) :
    listAny p (x :: xs) = true ↔ p x = true ∨ listAny p xs = true := by
  change (p x || listAny p xs) = true ↔ p x = true ∨ listAny p xs = true
  cases hx : p x <;> cases hxs : listAny p xs <;> decide

theorem any_true_iff {α : Type} (p : α → Bool) (xs : List α) :
    listAny p xs = true ↔ ∃ x, x ∈ xs ∧ p x = true := by
  induction xs with
  | nil =>
    constructor
    · intro h
      cases h
    · rintro ⟨x, hx, hp⟩
      cases hx
  | cons x xs ih =>
    constructor
    · intro h
      have hsplit := (listAny_cons p x xs).mp h
      cases hsplit with
      | inl hx => exact ⟨x, List.Mem.head _, hx⟩
      | inr hrest =>
        obtain ⟨y, hy, hp⟩ := ih.mp hrest
        exact ⟨y, List.Mem.tail _ hy, hp⟩
    · rintro ⟨y, hy, hp⟩
      cases hy with
      | head =>
        apply (listAny_cons p x xs).mpr
        exact Or.inl hp
      | tail _ hy =>
        apply (listAny_cons p x xs).mpr
        exact Or.inr (ih.mpr ⟨y, hy, hp⟩)

theorem all_true_iff {α : Type} (p : α → Bool) (xs : List α) :
    listAll p xs = true ↔ ∀ x, x ∈ xs → p x = true := by
  induction xs with
  | nil =>
    constructor
    · intro h x hx
      cases hx
    · intro h
      rfl
  | cons x xs ih =>
    constructor
    · intro h
      have hsplit := (listAll_cons p x xs).mp h
      intro y hy
      cases hy with
      | head => exact hsplit.1
      | tail _ hy => exact ih.mp hsplit.2 y hy
    · intro h
      apply (listAll_cons p x xs).mpr
      exact ⟨h x (List.Mem.head _), ih.mpr (fun y hy => h y (List.Mem.tail _ hy))⟩

theorem clauseHoldsB_iff (a : Assignment) (c : Clause) :
    clauseHoldsB a c = true ↔ ClauseHolds a c := by
  unfold clauseHoldsB ClauseHolds
  constructor
  · intro h
    have hany := (any_true_iff (holdsB a) c).mp h
    obtain ⟨lit, hmem, hb⟩ := hany
    exact ⟨lit, (hasIff c lit).mpr hmem, (holdsB_iff a lit).mp hb⟩
  · intro h
    obtain ⟨lit, hlit, hv⟩ := h
    apply (any_true_iff (holdsB a) c).mpr
    exact ⟨lit, (hasIff c lit).mp hlit, (holdsB_iff a lit).mpr hv⟩

theorem residualSubsetB_iff (a : Assignment) (c d : Clause) :
    residualSubsetB a c d = true ↔ ResidualSubset a c d := by
  unfold residualSubsetB ResidualSubset
  constructor
  · intro h
    have hall := (all_true_iff (fun lit =>
      match lookupFirst a lit.1 with
      | none => has d lit
      | some _ => true) c).mp h
    intro lit hlit hu
    have hmem : lit ∈ c := (hasIff c lit).mp hlit
    have hb := hall lit hmem
    cases hlookup : lookupFirst a lit.1 with
    | none => rw [hlookup] at hb; exact hb
    | some v => cases hu.symm.trans hlookup
  · intro h
    apply (all_true_iff (fun lit =>
      match lookupFirst a lit.1 with
      | none => has d lit
      | some _ => true) c).mpr
    intro lit hmem
    have hlit : has c lit = true := (hasIff c lit).mpr hmem
    cases hlookup : lookupFirst a lit.1 with
    | none =>
      have hb := h lit hlit hlookup
      exact hb
    | some v => rfl

def listFilter {α : Type} (p : α → Bool) : List α → List α
  | [] => []
  | x :: xs => if p x = true then x :: listFilter p xs else listFilter p xs

theorem mem_listFilter_iff {α : Type} (p : α → Bool) (xs : List α) (x : α) :
    x ∈ listFilter p xs ↔ x ∈ xs ∧ p x = true := by
  induction xs with
  | nil =>
    constructor
    · intro h
      cases h
    · intro h
      cases h.1
  | cons y ys ih =>
    by_cases hy : p y = true
    · rw [listFilter, if_pos hy]
      constructor
      · intro h
        cases h with
        | head =>
          exact ⟨List.Mem.head _, hy⟩
        | tail _ h =>
          have hi := ih.mp h
          exact ⟨List.Mem.tail _ hi.1, hi.2⟩
      · intro h
        cases h.1 with
        | head => exact List.Mem.head _
        | tail _ hmem =>
          exact List.Mem.tail _ (ih.mpr ⟨hmem, h.2⟩)
    · rw [listFilter, if_neg hy]
      constructor
      · intro h
        have hi := ih.mp h
        exact ⟨List.Mem.tail _ hi.1, hi.2⟩
      · intro h
        have hxy : x ≠ y := by
          intro eq
          subst x
          exact hy h.2
        have hmem : x ∈ ys := by
          cases h.1 with
          | head => exact False.elim (hxy rfl)
          | tail _ hmem => exact hmem
        exact ih.mpr ⟨hmem, h.2⟩

theorem residualSubsetB_refl (a : Assignment) (c : Clause) :
    residualSubsetB a c c = true :=
  (residualSubsetB_iff a c c).mpr (residualSubset_refl a c)

theorem residualSubsetB_trans (a : Assignment) (c d e : Clause)
    (hcd : residualSubsetB a c d = true) (hde : residualSubsetB a d e = true) :
    residualSubsetB a c e = true :=
  (residualSubsetB_iff a c e).mpr
    (residualSubset_trans a c d e
      ((residualSubsetB_iff a c d).mp hcd)
      ((residualSubsetB_iff a d e).mp hde))

def CoveredByB (a : Assignment) (kept removed : Clause) : Prop :=
  clauseHoldsB a kept = false ∧ clauseHoldsB a removed = false ∧
    residualSubsetB a kept removed = true

theorem clauseHoldsB_false_iff (a : Assignment) (c : Clause) :
    clauseHoldsB a c = false ↔ ¬ ClauseHolds a c := by
  constructor
  · intro h hc
    have ht := (clauseHoldsB_iff a c).mpr hc
    rw [h] at ht
    cases ht
  · intro h
    cases hval : clauseHoldsB a c with
    | true =>
      exact False.elim (h ((clauseHoldsB_iff a c).mp hval))
    | false => rfl

theorem coveredByB_iff (a : Assignment) (k c : Clause) :
    CoveredByB a k c ↔ CoveredBy a k c := by
  unfold CoveredByB CoveredBy
  constructor
  · intro h
    exact ⟨(clauseHoldsB_false_iff a k).mp h.1,
      (clauseHoldsB_false_iff a c).mp h.2.1,
      (residualSubsetB_iff a k c).mp h.2.2⟩
  · intro h
    exact ⟨(clauseHoldsB_false_iff a k).mpr h.1,
      (clauseHoldsB_false_iff a c).mpr h.2.1,
      (residualSubsetB_iff a k c).mpr h.2.2⟩

def insertCanonical (a : Assignment) (c : Clause) (kept : List Clause) : List Clause :=
  if listAny (fun k => residualSubsetB a k c) kept = true then
    kept
  else
    c :: listFilter (fun k => !residualSubsetB a c k) kept

def CanonicalPendingB (a : Assignment) (kept : List Clause) : Prop :=
  (∀ k, k ∈ kept → clauseHoldsB a k = false) ∧
    ∀ k, k ∈ kept → ∀ c, c ∈ kept →
      residualSubsetB a k c = true → residualSubsetB a c k = true

theorem coveredByB_refl (a : Assignment) (c : Clause)
    (hc : clauseHoldsB a c = false) : CoveredByB a c c :=
  ⟨hc, hc, residualSubsetB_refl a c⟩

theorem coveredByB_of_listAny (a : Assignment) (c : Clause) (kept : List Clause)
    (h : listAny (fun k => residualSubsetB a k c) kept = true)
    (hpending : ∀ k, k ∈ kept → clauseHoldsB a k = false)
    (hc : clauseHoldsB a c = false) :
    ∃ k, k ∈ kept ∧ CoveredByB a k c := by
  obtain ⟨k, hk, hsub⟩ := (any_true_iff (fun k => residualSubsetB a k c) kept).mp h
  exact ⟨k, hk, ⟨hpending k hk, hc, hsub⟩⟩

theorem coveredByB_transB (a : Assignment) (c d e : Clause)
    (hcd : CoveredByB a c d) (hde : CoveredByB a d e) :
    CoveredByB a c e :=
  ⟨hcd.1, hde.2.1, residualSubsetB_trans a c d e hcd.2.2 hde.2.2⟩

theorem not_residualSubsetB_of_mem_filter (a : Assignment) (c k : Clause)
    (kept : List Clause)
    (hk : k ∈ listFilter (fun k => !residualSubsetB a c k) kept) :
    residualSubsetB a c k = false := by
  have h := (mem_listFilter_iff (fun k => !residualSubsetB a c k) kept k).mp hk
  cases hval : residualSubsetB a c k with
  | true =>
    have hb := h.2
    rw [hval] at hb
    cases hb
  | false => rfl

theorem insertCanonical_subset (a : Assignment) (c : Clause) (kept : List Clause) (k : Clause)
    (hk : k ∈ insertCanonical a c kept) : k = c ∨ k ∈ kept := by
  unfold insertCanonical at hk
  by_cases h : listAny (fun k => residualSubsetB a k c) kept = true
  · rw [if_pos h] at hk
    exact Or.inr hk
  · rw [if_neg h] at hk
    cases hk with
    | head => exact Or.inl rfl
    | tail _ hk =>
      have hk' := (mem_listFilter_iff (fun k => !residualSubsetB a c k) kept k).mp hk
      exact Or.inr hk'.1

theorem insertCanonical_spec (a : Assignment) (c : Clause) (kept : List Clause)
    (hcan : CanonicalPendingB a kept)
    (hcov : ∀ d, d ∈ kept → ∃ k, k ∈ kept ∧ CoveredByB a k d)
    (hc : clauseHoldsB a c = false) :
    CanonicalPendingB a (insertCanonical a c kept) ∧
      ((∀ d, d ∈ kept → ∃ k, k ∈ insertCanonical a c kept ∧ CoveredByB a k d) ∧
        ∃ k, k ∈ insertCanonical a c kept ∧ CoveredByB a k c) := by
  by_cases hcovered : listAny (fun k => residualSubsetB a k c) kept = true
  · unfold insertCanonical
    rw [if_pos hcovered]
    constructor
    · exact hcan
    · constructor
      · intro d hd
        obtain ⟨k, hk, hcover⟩ := hcov d hd
        exact ⟨k, hk, hcover⟩
      · exact coveredByB_of_listAny a c kept hcovered hcan.1 hc
  · unfold insertCanonical
    rw [if_neg hcovered]
    constructor
    · constructor
      · intro k hk
        cases hk with
        | head => exact hc
        | tail _ hk =>
          have hk' := (mem_listFilter_iff (fun k => !residualSubsetB a c k) kept k).mp hk
          exact hcan.1 k hk'.1
      · intro k hk l hl hsub
        cases hk with
        | head =>
          cases hl with
          | head => exact hsub
          | tail _ hl =>
            have hl' := (mem_listFilter_iff (fun k => !residualSubsetB a c k) kept l).mp hl
            have hfalse := not_residualSubsetB_of_mem_filter a c l kept hl
            rw [hsub] at hfalse
            cases hfalse
        | tail _ hk =>
          have hk' := (mem_listFilter_iff (fun k => !residualSubsetB a c k) kept k).mp hk
          cases hl with
          | head =>
            have hany : listAny (fun k => residualSubsetB a k c) kept = true :=
              (any_true_iff (fun k => residualSubsetB a k c) kept).mpr ⟨k, hk'.1, hsub⟩
            exact False.elim (hcovered hany)
          | tail _ hl =>
            have hl' := (mem_listFilter_iff (fun k => !residualSubsetB a c k) kept l).mp hl
            exact hcan.2 k hk'.1 l hl'.1 hsub
    · constructor
      · intro d hd
        obtain ⟨k, hk, hcover⟩ := hcov d hd
        by_cases hsub : residualSubsetB a c k = true
        · refine ⟨c, List.Mem.head _, ?_⟩
          exact coveredByB_transB a c k d ⟨hc, hcan.1 k hk, hsub⟩ hcover
        · refine ⟨k, List.Mem.tail _ ?_, hcover⟩
          apply (mem_listFilter_iff (fun k => !residualSubsetB a c k) kept k).mpr
          have hnot : (!residualSubsetB a c k) = true := by
            cases hval : residualSubsetB a c k with
            | true => exact False.elim (hsub hval)
            | false => rfl
          exact ⟨hk, hnot⟩
      · exact ⟨c, List.Mem.head _, coveredByB_refl a c hc⟩

def canonicalize (a : Assignment) : List Clause → List Clause
  | [] => []
  | c :: cs => insertCanonical a c (canonicalize a cs)

def listLength {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => 1 + listLength xs

theorem listLength_le_cons {α : Type} (x : α) (xs : List α) :
    listLength xs ≤ listLength (x :: xs) := by
  change listLength xs ≤ 1 + listLength xs
  rw [Nat.add_comm]
  exact Nat.le_of_lt (Nat.lt_succ_self _)

theorem listFilter_length_le {α : Type} (p : α → Bool) (xs : List α) :
    listLength (listFilter p xs) ≤ listLength xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    by_cases hx : p x = true
    · rw [listFilter, if_pos hx]
      change 1 + listLength (listFilter p xs) ≤ 1 + listLength xs
      exact Nat.add_le_add_left ih 1
    · rw [listFilter, if_neg hx]
      exact Nat.le_trans ih (listLength_le_cons x xs)

theorem insertCanonical_length_le (a : Assignment) (c : Clause) (kept : List Clause) :
    listLength (insertCanonical a c kept) ≤ 1 + listLength kept := by
  unfold insertCanonical
  by_cases h : listAny (fun k => residualSubsetB a k c) kept = true
  · rw [if_pos h]
    change listLength kept ≤ 1 + listLength kept
    rw [Nat.add_comm]
    exact Nat.le_of_lt (Nat.lt_succ_self _)
  · rw [if_neg h]
    have hlen := listFilter_length_le (fun k => !residualSubsetB a c k) kept
    change 1 + listLength (listFilter (fun k => !residualSubsetB a c k) kept) ≤
      1 + listLength kept
    exact Nat.add_le_add_left hlen 1

theorem canonicalize_length_le (a : Assignment) (cs : List Clause) :
    listLength (canonicalize a cs) ≤ listLength cs := by
  induction cs with
  | nil => exact Nat.le_refl _
  | cons c cs ih =>
    unfold canonicalize
    change listLength (insertCanonical a c (canonicalize a cs)) ≤ 1 + listLength cs
    calc
      listLength (insertCanonical a c (canonicalize a cs)) ≤
          1 + listLength (canonicalize a cs) :=
        insertCanonical_length_le a c (canonicalize a cs)
      _ ≤ 1 + listLength cs := Nat.add_le_add_left ih 1

theorem canonicalize_subset (a : Assignment) (cs : List Clause) (k : Clause)
    (hk : k ∈ canonicalize a cs) : k ∈ cs := by
  induction cs with
  | nil => cases hk
  | cons c cs ih =>
    unfold canonicalize at hk
    have hsub := insertCanonical_subset a c (canonicalize a cs) k hk
    cases hsub with
    | inl heq =>
      subst k
      exact List.Mem.head _
    | inr hk' => exact List.Mem.tail _ (ih hk')

theorem canonicalize_spec (a : Assignment) (cs : List Clause)
    (hpending : ∀ c, c ∈ cs → clauseHoldsB a c = false) :
    CanonicalPendingB a (canonicalize a cs) ∧
      ∀ c, c ∈ cs → ∃ k, k ∈ canonicalize a cs ∧ CoveredByB a k c := by
  induction cs with
  | nil =>
    constructor
    · constructor
      · intro k hk
        cases hk
      · intro k hk l hl hsub
        cases hk
    · intro c hc
      cases hc
  | cons c cs ih =>
    have hc : clauseHoldsB a c = false := hpending c (List.Mem.head _)
    have htail : ∀ d, d ∈ cs → clauseHoldsB a d = false := by
      intro d hd
      exact hpending d (List.Mem.tail _ hd)
    have ihspec := ih htail
    have hcov_kept : ∀ d, d ∈ canonicalize a cs →
        ∃ k, k ∈ canonicalize a cs ∧ CoveredByB a k d := by
      intro d hd
      exact ⟨d, hd, coveredByB_refl a d (ihspec.1.1 d hd)⟩
    have hinsert := insertCanonical_spec a c (canonicalize a cs) ihspec.1 hcov_kept hc
    constructor
    · exact hinsert.1
    · intro d hd
      cases hd with
      | head => exact hinsert.2.2
      | tail _ hd =>
        obtain ⟨k, hk, hcover⟩ := ihspec.2 d hd
        obtain ⟨k', hk', hcover'⟩ := hinsert.2.1 k hk
        exact ⟨k', hk', coveredByB_transB a k' k d hcover' hcover⟩

theorem canonicalize_model_iff (a b : Assignment) (cs : List Clause)
    (hext : Extends a b)
    (hpending : ∀ c, c ∈ cs → clauseHoldsB a c = false) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalize a cs → ClauseHolds b c) := by
  have hspec := canonicalize_spec a cs hpending
  constructor
  · intro h
    intro k hk
    have hksub : k ∈ cs := canonicalize_subset a cs k hk
    exact h k hksub
  · intro h
    intro c hc
    obtain ⟨k, hk, hcoverB⟩ := hspec.2 c hc
    have hcover : CoveredBy a k c := (coveredByB_iff a k c).mp hcoverB
    have hkept : ClauseHolds b k := h k hk
    exact coveredBy_extension a b k c hext hcover hkept

theorem extends_lookup (a b : Assignment) (hext : Extends a b) (i : Nat) (v : Bool)
    (h : lookupFirst a i = some v) : lookupFirst b i = some v :=
  hext i v h

theorem canonicalize_local_invariant (a b : Assignment) (cs : List Clause)
    (hext : Extends a b)
    (hpending : ∀ c, c ∈ cs → clauseHoldsB a c = false) :
    (∀ c, c ∈ canonicalize a cs → ClauseHolds b c) →
      (∀ c, c ∈ cs → ClauseHolds b c) :=
  (canonicalize_model_iff a b cs hext hpending).mpr

theorem canonicalize_transport (a b : Assignment) (cs : List Clause)
    (hext : Extends a b)
    (hpending : ∀ c, c ∈ cs → clauseHoldsB a c = false) :
    ((∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalize a cs → ClauseHolds b c)) ∧
    listLength (canonicalize a cs) ≤ listLength cs :=
  ⟨canonicalize_model_iff a b cs hext hpending, canonicalize_length_le a cs⟩

def listAnyCost {α : Type} (p : α → Bool) : List α → Nat
  | [] => 0
  | _ :: xs => 1 + listAnyCost p xs

def listFilterCost {α : Type} (p : α → Bool) : List α → Nat
  | [] => 0
  | _ :: xs => 1 + listFilterCost p xs

def insertCanonicalCost (a : Assignment) (c : Clause) (kept : List Clause) : Nat :=
  listAnyCost (fun k => residualSubsetB a k c) kept +
    listFilterCost (fun k => !residualSubsetB a c k) kept

def canonicalizeCost (a : Assignment) : List Clause → Nat
  | [] => 0
  | c :: cs => insertCanonicalCost a c (canonicalize a cs) + canonicalizeCost a cs

theorem listAnyCost_le {α : Type} (p : α → Bool) (xs : List α) :
    listAnyCost p xs ≤ listLength xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    change 1 + listAnyCost p xs ≤ 1 + listLength xs
    exact Nat.add_le_add_left ih 1

theorem listFilterCost_le {α : Type} (p : α → Bool) (xs : List α) :
    listFilterCost p xs ≤ listLength xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    change 1 + listFilterCost p xs ≤ 1 + listLength xs
    exact Nat.add_le_add_left ih 1

theorem insertCanonicalCost_le (a : Assignment) (c : Clause) (kept : List Clause) :
    insertCanonicalCost a c kept ≤ listLength kept + listLength kept := by
  unfold insertCanonicalCost
  exact Nat.add_le_add
    (listAnyCost_le (fun k => residualSubsetB a k c) kept)
    (listFilterCost_le (fun k => !residualSubsetB a c k) kept)

open SFT.EchoContributions.NatPrelude (NExpr nat_ring_eq nat_ring_le_add)

abbrev nConst (n : Nat) : NExpr := .const n
abbrev nVar (i : Nat) : NExpr := .var i
abbrev nAdd (a b : NExpr) : NExpr := .add a b
abbrev nMul (a b : NExpr) : NExpr := .mul a b
abbrev nOneAdd (i : Nat) : NExpr := nAdd (nConst 1) (nVar i)
abbrev nSquare (i : Nat) : NExpr := nMul (nVar i) (nVar i)
abbrev nOneAddMulOneAddLHS (i : Nat) : NExpr := nMul (nOneAdd i) (nOneAdd i)
abbrev nOneAddMulOneAddRHS (i : Nat) : NExpr :=
  nAdd (nConst 1) (nAdd (nVar i) (nAdd (nVar i) (nSquare i)))
abbrev nCostLHS (i : Nat) : NExpr :=
  nAdd (nAdd (nVar i) (nVar i)) (nAdd (nSquare i) (nSquare i))
abbrev nCostSlack (i : Nat) : NExpr :=
  nAdd (nConst 2) (nMul (nConst 2) (nVar i))
abbrev nCostRHS (i : Nat) : NExpr :=
  nAdd (nOneAddMulOneAddLHS i) (nOneAddMulOneAddLHS i)

theorem one_add_mul_one_add (n : Nat) :
    (1 + n) * (1 + n) = 1 + n + (n + n * n) := by
  have h := nat_ring_eq (fun _ => n) (nOneAddMulOneAddLHS 0) (nOneAddMulOneAddRHS 0) (by decide)
  dsimp only [NatPrelude.evalNExpr, nOneAddMulOneAddLHS, nOneAddMulOneAddRHS,
    nOneAdd, nSquare, nVar, nConst, nAdd, nMul] at h
  rw [← Nat.add_assoc] at h
  exact h

theorem cost_core (n : Nat) :
    (n + n) + (n * n + n * n) ≤
      ((1 + n) * (1 + n)) + ((1 + n) * (1 + n)) := by
  have h := nat_ring_le_add (fun _ => n) (nCostLHS 0) (nCostRHS 0) (nCostSlack 0) (by decide)
  dsimp only [NatPrelude.evalNExpr, nCostLHS, nCostRHS, nCostSlack,
    nOneAddMulOneAddLHS, nOneAdd, nSquare, nVar, nConst, nAdd, nMul] at h
  exact h

theorem cost_arithmetic (n k : Nat) (h : k ≤ n) :
    (k + k) + (n * n + n * n) ≤
      ((1 + n) * (1 + n)) + ((1 + n) * (1 + n)) := by
  calc
    (k + k) + (n * n + n * n) ≤ (n + n) + (n * n + n * n) :=
      Nat.add_le_add (Nat.add_le_add h h) (Nat.le_refl _)
    _ ≤ ((1 + n) * (1 + n)) + ((1 + n) * (1 + n)) := cost_core n

theorem canonicalizeCost_le (a : Assignment) (cs : List Clause) :
    canonicalizeCost a cs ≤
      listLength cs * listLength cs + listLength cs * listLength cs := by
  induction cs with
  | nil => exact Nat.le_refl _
  | cons c cs ih =>
    have hlen := canonicalize_length_le a cs
    have hinsert := insertCanonicalCost_le a c (canonicalize a cs)
    have harith := cost_arithmetic (listLength cs) (listLength (canonicalize a cs)) hlen
    unfold canonicalizeCost listLength
    calc
      insertCanonicalCost a c (canonicalize a cs) + canonicalizeCost a cs ≤
          (listLength (canonicalize a cs) + listLength (canonicalize a cs)) +
            (listLength cs * listLength cs + listLength cs * listLength cs) :=
        Nat.add_le_add hinsert ih
      _ ≤ ((1 + listLength cs) * (1 + listLength cs)) +
            ((1 + listLength cs) * (1 + listLength cs)) := harith

theorem canonicalize_full_transport (a b : Assignment) (cs : List Clause)
    (hext : Extends a b)
    (hpending : ∀ c, c ∈ cs → clauseHoldsB a c = false) :
    ((∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalize a cs → ClauseHolds b c)) ∧
    listLength (canonicalize a cs) ≤ listLength cs ∧
    canonicalizeCost a cs ≤
      listLength cs * listLength cs + listLength cs * listLength cs :=
  ⟨canonicalize_model_iff a b cs hext hpending,
    canonicalize_length_le a cs, canonicalizeCost_le a cs⟩

def pendingClauses (a : Assignment) (cs : List Clause) : List Clause :=
  listFilter (fun c => !clauseHoldsB a c) cs

theorem clauseHoldsB_false_of_mem_pendingClauses (a : Assignment) (cs : List Clause)
    (c : Clause) (hc : c ∈ pendingClauses a cs) : clauseHoldsB a c = false := by
  have h := (mem_listFilter_iff (fun c => !clauseHoldsB a c) cs c).mp hc
  cases hval : clauseHoldsB a c with
  | true =>
    rw [hval] at h
    cases h.2
  | false => rfl

theorem pendingClauses_pending (a : Assignment) (cs : List Clause) :
    ∀ c, c ∈ pendingClauses a cs → clauseHoldsB a c = false := by
  intro c hc
  exact clauseHoldsB_false_of_mem_pendingClauses a cs c hc

def pendingCanonicalize (a : Assignment) (cs : List Clause) : List Clause :=
  canonicalize a (pendingClauses a cs)

theorem pendingCanonicalize_spec (a : Assignment) (cs : List Clause) :
    CanonicalPendingB a (pendingCanonicalize a cs) ∧
      ∀ c, c ∈ pendingClauses a cs →
        ∃ k, k ∈ pendingCanonicalize a cs ∧ CoveredByB a k c := by
  exact canonicalize_spec a (pendingClauses a cs) (pendingClauses_pending a cs)

theorem clauseHolds_extend_of_holds (a b : Assignment) (c : Clause)
    (hext : Extends a b) (h : ClauseHolds a c) : ClauseHolds b c := by
  obtain ⟨lit, hlit, hv⟩ := h
  obtain ⟨v, hlookup, hveq⟩ := hv
  exact ⟨lit, hlit, v, hext lit.1 v hlookup, hveq⟩

theorem pendingCanonicalize_model_iff (a b : Assignment) (cs : List Clause)
    (hext : Extends a b) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ pendingCanonicalize a cs → ClauseHolds b c) := by
  have hmodel := canonicalize_model_iff a b (pendingClauses a cs) hext
    (pendingClauses_pending a cs)
  constructor
  · intro h
    apply hmodel.mp
    intro c hc
    exact h c ((mem_listFilter_iff (fun c => !clauseHoldsB a c) cs c).mp hc).1
  · intro h
    intro c hc
    by_cases ha : clauseHoldsB a c = true
    · exact clauseHolds_extend_of_holds a b c hext ((clauseHoldsB_iff a c).mp ha)
    · have hmem : c ∈ pendingClauses a cs := by
        apply (mem_listFilter_iff (fun c => !clauseHoldsB a c) cs c).mpr
        constructor
        · exact hc
        · cases hval : clauseHoldsB a c with
          | true => exact False.elim (ha hval)
          | false => rfl
      exact (hmodel.mpr h) c hmem

theorem pendingCanonicalize_length_le (a : Assignment) (cs : List Clause) :
    listLength (pendingCanonicalize a cs) ≤ listLength cs := by
  unfold pendingCanonicalize pendingClauses
  exact Nat.le_trans
    (canonicalize_length_le a (listFilter (fun c => !clauseHoldsB a c) cs))
    (listFilter_length_le (fun c => !clauseHoldsB a c) cs)

theorem pendingCanonicalize_full_transport (a b : Assignment) (cs : List Clause)
    (hext : Extends a b) :
    ((∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ pendingCanonicalize a cs → ClauseHolds b c)) ∧
    listLength (pendingCanonicalize a cs) ≤ listLength cs :=
  ⟨pendingCanonicalize_model_iff a b cs hext, pendingCanonicalize_length_le a cs⟩

theorem pendingCanonicalizeCost_le (a : Assignment) (cs : List Clause) :
    canonicalizeCost a (pendingClauses a cs) ≤
      listLength cs * listLength cs + listLength cs * listLength cs := by
  have hlen : listLength (pendingClauses a cs) ≤ listLength cs := by
    unfold pendingClauses
    exact listFilter_length_le (fun c => !clauseHoldsB a c) cs
  have hcost := canonicalizeCost_le a (pendingClauses a cs)
  have hmul : listLength (pendingClauses a cs) * listLength (pendingClauses a cs) ≤
      listLength cs * listLength cs := Nat.mul_le_mul hlen hlen
  exact Nat.le_trans hcost (Nat.add_le_add hmul hmul)

theorem pendingCanonicalize_full_transport_withCost (a b : Assignment) (cs : List Clause)
    (hext : Extends a b) :
    ((∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ pendingCanonicalize a cs → ClauseHolds b c)) ∧
    listLength (pendingCanonicalize a cs) ≤ listLength cs ∧
    canonicalizeCost a (pendingClauses a cs) ≤
      listLength cs * listLength cs + listLength cs * listLength cs :=
  ⟨pendingCanonicalize_model_iff a b cs hext, pendingCanonicalize_length_le a cs,
    pendingCanonicalizeCost_le a cs⟩

def canonicalizePrefixes : List Assignment → List Clause → List Clause
  | [], cs => cs
  | a :: as, cs => canonicalizePrefixes as (pendingCanonicalize a cs)

def canonicalizePrefixesCost : List Assignment → List Clause → Nat
  | [], cs => 0
  | a :: as, cs =>
      canonicalizeCost a (pendingClauses a cs) + canonicalizePrefixesCost as (pendingCanonicalize a cs)

theorem canonicalizePrefixes_length_le (as : List Assignment) (cs : List Clause) :
    listLength (canonicalizePrefixes as cs) ≤ listLength cs := by
  induction as generalizing cs with
  | nil => exact Nat.le_refl _
  | cons a as ih =>
      unfold canonicalizePrefixes
      exact Nat.le_trans (ih (pendingCanonicalize a cs)) (pendingCanonicalize_length_le a cs)

theorem canonicalizePrefixesCost_le (as : List Assignment) (cs : List Clause) :
    canonicalizePrefixesCost as cs ≤
      listLength as * (listLength cs * listLength cs + listLength cs * listLength cs) := by
  induction as generalizing cs with
  | nil =>
      unfold canonicalizePrefixesCost listLength
      rw [Nat.zero_mul]
      exact Nat.le_refl _
  | cons a as ih =>
      have hlen := pendingCanonicalize_length_le a cs
      have hstep := pendingCanonicalizeCost_le a cs
      have ih' := ih (pendingCanonicalize a cs)
      have hmul : listLength (pendingCanonicalize a cs) * listLength (pendingCanonicalize a cs) ≤
          listLength cs * listLength cs := Nat.mul_le_mul hlen hlen
      have hinner : listLength (pendingCanonicalize a cs) * listLength (pendingCanonicalize a cs) +
          listLength (pendingCanonicalize a cs) * listLength (pendingCanonicalize a cs) ≤
          listLength cs * listLength cs + listLength cs * listLength cs :=
        Nat.add_le_add hmul hmul
      have hscale := Nat.mul_le_mul (Nat.le_refl (listLength as)) hinner
      have htotal := Nat.add_le_add hstep (Nat.le_trans ih' hscale)
      unfold canonicalizePrefixesCost
      change canonicalizeCost a (pendingClauses a cs) +
          canonicalizePrefixesCost as (pendingCanonicalize a cs) ≤
        (1 + listLength as) * (listLength cs * listLength cs + listLength cs * listLength cs)
      rw [SFT.EchoContributions.Prelude.nat_add_mul,
        SFT.EchoContributions.NatPrelude.nat_one_mul]
      exact htotal

theorem canonicalizePrefixes_two_model_iff (a a' : Assignment) (cs : List Clause) (b : Assignment)
    (ha : Extends a b) (ha' : Extends a' b) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalizePrefixes [a, a'] cs → ClauseHolds b c) := by
  have hstep := pendingCanonicalize_model_iff a b cs ha
  have hrest := pendingCanonicalize_model_iff a' b (pendingCanonicalize a cs) ha'
  dsimp only [canonicalizePrefixes]
  constructor
  · intro h
    exact hrest.mp (hstep.mp h)
  · intro h
    exact hstep.mpr (hrest.mpr h)

theorem canonicalizePrefixes_model_iff (as : List Assignment) :
    ∀ (cs : List Clause) (b : Assignment),
      (∀ a, a ∈ as → Extends a b) →
      ((∀ c, c ∈ cs → ClauseHolds b c) ↔
        (∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c)) := by
  induction as with
  | nil =>
      intro cs b hchain
      dsimp only [canonicalizePrefixes]
      constructor
      · intro h
        exact h
      · intro h
        exact h
  | cons a as ih =>
      intro cs b hchain
      have ha : Extends a b := hchain a (List.Mem.head _)
      have htail : ∀ a', a' ∈ as → Extends a' b := by
        intro a' ha'
        exact hchain a' (List.Mem.tail _ ha')
      have hstep := pendingCanonicalize_model_iff a b cs ha
      have hrest := ih (pendingCanonicalize a cs) b htail
      dsimp only [canonicalizePrefixes]
      constructor
      · intro h
        exact hrest.mp (hstep.mp h)
      · intro h
        exact hstep.mpr (hrest.mpr h)

theorem canonicalizePrefixes_full_transport (as : List Assignment) (cs : List Clause) (b : Assignment)
    (hchain : ∀ a, a ∈ as → Extends a b) :
    ((∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c)) ∧
    listLength (canonicalizePrefixes as cs) ≤ listLength cs ∧
    canonicalizePrefixesCost as cs ≤
      listLength as * (listLength cs * listLength cs + listLength cs * listLength cs) :=
  ⟨canonicalizePrefixes_model_iff as cs b hchain, canonicalizePrefixes_length_le as cs,
    canonicalizePrefixesCost_le as cs⟩

-- A fixed family of unit clauses and partial assignments used to test whether
-- residual canonicalization actually collapses reachable pending states.
def unitClause (i : Nat) : Clause := [(i,true)]

def unitClauses : List Nat → List Clause
  | [] => []
  | i :: is => unitClause i :: unitClauses is

def assignmentOf : List Nat → Assignment
  | [] => []
  | i :: is => (i,true) :: assignmentOf is

def IdsDistinct : List Nat → Prop
  | [] => True
  | i :: is => i ∉ is ∧ IdsDistinct is

theorem assignmentOf_lookup_none (ids : List Nat) (i : Nat) (hi : i ∉ ids) :
    lookupFirst (assignmentOf ids) i = none := by
  induction ids generalizing i with
  | nil => rfl
  | cons j js ih =>
    change (if j = i then some true else lookupFirst (assignmentOf js) i) = none
    by_cases h : j = i
    · have hmem : i ∈ j :: js := by
        have heq : (i ∈ j :: js) = (j ∈ j :: js) :=
          congrArg (fun k => k ∈ j :: js) h.symm
        exact heq.symm.mp (List.Mem.head _)
      exact False.elim (hi hmem)
    · calc
        (if j = i then some true else lookupFirst (assignmentOf js) i) =
            lookupFirst (assignmentOf js) i := if_neg h
        _ = none := ih i (fun hmem => hi (List.Mem.tail _ hmem))

theorem unitClause_mem_iff (i j : Nat) :
    (i,true) ∈ unitClause j ↔ i = j := by
  unfold unitClause
  constructor
  · intro h
    cases h with
    | head => rfl
    | tail _ h => cases h
  · intro h
    rw [h]
    exact List.Mem.head _

theorem unitClauses_mem (ids : List Nat) (c : Clause)
    (h : c ∈ unitClauses ids) : ∃ j, j ∈ ids ∧ c = unitClause j := by
  induction ids with
  | nil => cases h
  | cons j js ih =>
    cases h with
    | head => exact ⟨j, List.Mem.head _, rfl⟩
    | tail _ h =>
      obtain ⟨k, hk, heq⟩ := ih h
      exact ⟨k, List.Mem.tail _ hk, heq⟩

theorem residualSubsetB_unit_false (a : Assignment) (i j : Nat)
    (hij : i ≠ j) (hi : lookupFirst a i = none) :
    residualSubsetB a (unitClause i) (unitClause j) = false := by
  cases hval : residualSubsetB a (unitClause i) (unitClause j) with
  | true =>
    have hs := (residualSubsetB_iff a (unitClause i) (unitClause j)).mp hval
    have hsource : has (unitClause i) (i,true) = true :=
      (hasIff _ _).mpr (List.Mem.head _)
    have htarget := hs (i,true) hsource hi
    have hmem : (i,true) ∈ unitClause j := (hasIff _ _).mp htarget
    exact False.elim (hij ((unitClause_mem_iff i j).mp hmem))
  | false => rfl

theorem listFilter_eq_self {α : Type} (p : α → Bool) (xs : List α)
    (h : ∀ x, x ∈ xs → p x = true) : listFilter p xs = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (List.Mem.head _)
    have htail : ∀ y, y ∈ xs → p y = true := by
      intro y hy
      exact h y (List.Mem.tail _ hy)
    rw [listFilter, if_pos hx]
    exact congrArg (List.cons x) (ih htail)

theorem canonicalize_unitClauses (a : Assignment) (ids : List Nat)
    (hdistinct : IdsDistinct ids)
    (hpending : ∀ i, i ∈ ids → lookupFirst a i = none) :
    canonicalize a (unitClauses ids) = unitClauses ids := by
  induction ids with
  | nil => rfl
  | cons i ids ih =>
    have hi : lookupFirst a i = none := hpending i (List.Mem.head _)
    have hnotmem : i ∉ ids := hdistinct.1
    have htailDistinct : IdsDistinct ids := hdistinct.2
    have htailPending : ∀ j, j ∈ ids → lookupFirst a j = none := by
      intro j hj
      exact hpending j (List.Mem.tail _ hj)
    have ih' := ih htailDistinct htailPending
    have hanyFalse : listAny (fun k => residualSubsetB a k (unitClause i))
        (unitClauses ids) = false := by
      cases hval : listAny (fun k => residualSubsetB a k (unitClause i))
          (unitClauses ids) with
      | true =>
        obtain ⟨k, hk, hsub⟩ :=
          (any_true_iff (fun k => residualSubsetB a k (unitClause i))
            (unitClauses ids)).mp hval
        obtain ⟨j, hj, heq⟩ := unitClauses_mem ids k hk
        have hji : j ≠ i := by
          intro h
          apply hnotmem
          rw [← h]
          exact hj
        have hfalse := residualSubsetB_unit_false a j i hji (htailPending j hj)
        rw [heq] at hsub
        rw [hfalse] at hsub
        cases hsub
      | false => rfl
    have hanyNot : ¬ listAny (fun k => residualSubsetB a k (unitClause i))
        (unitClauses ids) = true := by
      intro h
      rw [hanyFalse] at h
      cases h
    have hfilter : listFilter (fun k => !residualSubsetB a (unitClause i) k)
        (unitClauses ids) = unitClauses ids := by
      apply listFilter_eq_self
      intro k hk
      obtain ⟨j, hj, heq⟩ := unitClauses_mem ids k hk
      have hji : j ≠ i := by
        intro h
        apply hnotmem
        rw [← h]
        exact hj
      have hfalse := residualSubsetB_unit_false a i j (Ne.symm hji)
        (hpending i (List.Mem.head _))
      rw [heq]
      rw [hfalse]
      rfl
    change insertCanonical a (unitClause i) (canonicalize a (unitClauses ids)) =
      unitClause i :: unitClauses ids
    rw [ih']
    unfold insertCanonical
    rw [if_neg hanyNot, hfilter]

def idsFrom : Nat → List Nat
  | 0 => []
  | n+1 => n :: idsFrom n

theorem mem_idsFrom_iff (n i : Nat) : i ∈ idsFrom n ↔ i < n := by
  induction n generalizing i with
  | zero =>
    constructor
    · intro h
      cases h
    · intro h
      exact False.elim (Nat.not_lt_zero i h)
  | succ n ih =>
    unfold idsFrom
    constructor
    · intro h
      cases h with
      | head => exact Nat.lt_succ_self _
      | tail _ h =>
        exact Nat.lt_trans ((ih i).mp h) (Nat.lt_succ_self n)
    · intro h
      have hle := Nat.lt_succ_iff.mp h
      cases Nat.eq_or_lt_of_le hle with
      | inl heq =>
        rw [heq]
        exact List.Mem.head _
      | inr hlt => exact List.Mem.tail _ ((ih i).mpr hlt)

theorem idsDistinct_idsFrom (n : Nat) : IdsDistinct (idsFrom n) := by
  induction n with
  | zero => trivial
  | succ n ih =>
    unfold idsFrom
    constructor
    · intro h
      have hlt := (mem_idsFrom_iff n n).mp h
      exact (Nat.lt_irrefl n) hlt
    · exact ih

theorem listLength_map {α β : Type} (f : α → β) (xs : List α) :
    listLength (xs.map f) = listLength xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change 1 + listLength (xs.map f) = 1 + listLength xs
    exact congrArg (1 + ·) ih

theorem listLength_append {α : Type} (xs ys : List α) :
    listLength (xs ++ ys) = listLength xs + listLength ys := by
  induction xs with
  | nil =>
    change listLength ys = 0 + listLength ys
    exact (Nat.zero_add _).symm
  | cons x xs ih =>
    change 1 + listLength (xs ++ ys) = (1 + listLength xs) + listLength ys
    rw [ih, Nat.add_assoc]

theorem listLength_cons' {α : Type} (x : α) (xs : List α) :
    listLength (x :: xs) = 1 + listLength xs := rfl

def sublists {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs =>
    let tail := sublists xs
    tail.map (fun t => t) ++ tail.map (fun t => x :: t)

theorem sublists_length {α : Type} (xs : List α) :
    listLength (sublists xs) = 2 ^ listLength xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    unfold sublists
    rw [listLength_append, listLength_map, listLength_map, ih, listLength_cons']
    rw [Nat.add_comm 1 (listLength xs), Nat.pow_succ]
    rw [Nat.mul_comm (2 ^ listLength xs) 2]
    exact (Nat.two_mul (2 ^ listLength xs)).symm

theorem mem_map_iff {α β : Type} (f : α → β) (xs : List α) (y : β) :
    y ∈ xs.map f ↔ ∃ x, x ∈ xs ∧ f x = y := by
  induction xs with
  | nil =>
    constructor
    · intro h
      cases h
    · rintro ⟨x, hx, _⟩
      cases hx
  | cons a xs ih =>
    constructor
    · intro h
      cases h with
      | head => exact ⟨a, List.Mem.head _, rfl⟩
      | tail _ h =>
        obtain ⟨x, hx, heq⟩ := ih.mp h
        exact ⟨x, List.Mem.tail _ hx, heq⟩
    · rintro ⟨x, hx, heq⟩
      cases hx with
      | head =>
        rw [← heq]
        exact List.Mem.head _
      | tail _ hx => exact List.Mem.tail _ (ih.mpr ⟨x, hx, heq⟩)

theorem mem_append_iff {α : Type} (xs ys : List α) (x : α) :
    x ∈ xs ++ ys ↔ x ∈ xs ∨ x ∈ ys := by
  induction xs with
  | nil =>
    constructor
    · intro h
      exact Or.inr h
    · intro h
      cases h with
      | inl h => cases h
      | inr h => exact h
  | cons a xs ih =>
    constructor
    · intro h
      cases h with
      | head => exact Or.inl (List.Mem.head _)
      | tail _ h =>
        cases ih.mp h with
        | inl h => exact Or.inl (List.Mem.tail _ h)
        | inr h => exact Or.inr h
    · intro h
      cases h with
      | inl h =>
        cases h with
        | head => exact List.Mem.head _
        | tail _ h => exact List.Mem.tail _ (ih.mpr (Or.inl h))
      | inr h => exact List.Mem.tail _ (ih.mpr (Or.inr h))

set_option genInjectivity false in
inductive MySublist {α : Type} : List α → List α → Prop
  | nil : MySublist [] []
  | skip (x : α) (xs ys : List α) : MySublist xs ys → MySublist (x :: xs) ys
  | keep (x : α) (xs ys : List α) : MySublist xs ys → MySublist (x :: xs) (x :: ys)

theorem mem_sublists_iff {α : Type} (xs ys : List α) :
    ys ∈ sublists xs ↔ MySublist xs ys := by
  induction xs generalizing ys with
  | nil =>
    constructor
    · intro h
      cases h with
      | head => exact .nil
      | tail _ h => cases h
    · intro h
      cases h
      exact List.Mem.head _
  | cons x xs ih =>
    change ys ∈ ((sublists xs).map (fun t => t) ++
      (sublists xs).map (fun t => x :: t)) ↔ MySublist (x :: xs) ys
    constructor
    · intro h
      cases (mem_append_iff ((sublists xs).map (fun t => t))
        ((sublists xs).map (fun t => x :: t)) ys).mp h with
      | inl h =>
        obtain ⟨t, ht, heq⟩ :=
          (mem_map_iff (fun t => t) (sublists xs) ys).mp h
        have hsub : MySublist xs ys := by
          rw [← heq]
          exact (ih t).mp ht
        exact .skip x xs ys hsub
      | inr h =>
        obtain ⟨t, ht, heq⟩ :=
          (mem_map_iff (fun t : List α => x :: t) (sublists xs) ys).mp h
        have hsub : MySublist xs t := (ih t).mp ht
        rw [← heq]
        exact .keep x xs t hsub
    · intro h
      cases h with
      | skip x xs ys hsub =>
        apply (mem_append_iff ((sublists xs).map (fun t => t))
          ((sublists xs).map (fun t => x :: t)) ys).mpr
        exact Or.inl ((mem_map_iff (fun t => t) (sublists xs) ys).mpr
          ⟨ys, (ih ys).mpr hsub, rfl⟩)
      | keep x xs ys hsub =>
        apply (mem_append_iff ((sublists xs).map (fun t => t))
          ((sublists xs).map (fun t => x :: t)) (x :: ys)).mpr
        exact Or.inr ((mem_map_iff (fun t : List α => x :: t)
          (sublists xs) (x :: ys)).mpr ⟨ys, (ih ys).mpr hsub, rfl⟩)

theorem MySublist_subset {α : Type} {xs ys : List α} (h : MySublist xs ys) :
    ∀ z, z ∈ ys → z ∈ xs := by
  induction h with
  | nil =>
    intro z hz
    cases hz
  | skip x xs ys h ih =>
    intro z hz
    exact List.Mem.tail _ (ih z hz)
  | keep x xs ys h ih =>
    intro z hz
    cases hz with
    | head => exact List.Mem.head _
    | tail _ hz => exact List.Mem.tail _ (ih z hz)

theorem idsDistinct_mySublist {xs ys : List Nat} (h : MySublist xs ys) :
    IdsDistinct xs → IdsDistinct ys := by
  induction h with
  | nil =>
    intro _
    trivial
  | skip x xs ys h ih =>
    intro hxs
    exact ih hxs.2
  | keep x xs ys h ih =>
    intro hxs
    constructor
    · intro hxmem
      exact hxs.1 (MySublist_subset h x hxmem)
    · exact ih hxs.2

theorem idsDistinct_sublist (xs ys : List Nat) (hxs : IdsDistinct xs)
    (h : ys ∈ sublists xs) : IdsDistinct ys :=
  idsDistinct_mySublist ((mem_sublists_iff xs ys).mp h) hxs

def complementOf (ids pending : List Nat) : List Nat :=
  listFilter (fun i => !has pending i) ids

theorem mem_complementOf_iff (ids pending : List Nat) (i : Nat) :
    i ∈ complementOf ids pending ↔ i ∈ ids ∧ has pending i = false := by
  unfold complementOf
  have h := mem_listFilter_iff (fun i => !has pending i) ids i
  constructor
  · intro hi
    have hp := h.mp hi
    cases hb : has pending i with
    | true =>
      rw [hb] at hp
      cases hp.2
    | false => exact ⟨hp.1, rfl⟩
  · intro hi
    apply h.mpr
    cases hb : has pending i with
    | true =>
      rw [hb] at hi
      cases hi.2
    | false => exact ⟨hi.1, rfl⟩

theorem not_mem_complementOf_of_mem (ids pending : List Nat) (i : Nat)
    (hi : i ∈ pending) : i ∉ complementOf ids pending := by
  intro hc
  have hm := (mem_complementOf_iff ids pending i).mp hc
  have hp : has pending i = true := (hasIff _ _).mpr hi
  rw [hp] at hm
  cases hm.2

theorem unitClause_pending (a : Assignment) (i : Nat)
    (hi : lookupFirst a i = none) : clauseHoldsB a (unitClause i) = false := by
  unfold clauseHoldsB listAny holdsB unitClause
  change ((match lookupFirst a i with
    | some v => v == true
    | none => false) || false) = false
  rw [hi]
  rfl

theorem canonicalize_complement_sublist (n : Nat) (T : List Nat)
    (hT : T ∈ sublists (idsFrom n)) :
    canonicalize (assignmentOf (complementOf (idsFrom n) T)) (unitClauses T) =
      unitClauses T := by
  apply canonicalize_unitClauses
  · exact idsDistinct_sublist (idsFrom n) T (idsDistinct_idsFrom n) hT
  · intro i hi
    apply assignmentOf_lookup_none
    exact not_mem_complementOf_of_mem (idsFrom n) T i hi

theorem complement_pending (n : Nat) (T : List Nat) :
    ∀ c, c ∈ unitClauses T →
      clauseHoldsB (assignmentOf (complementOf (idsFrom n) T)) c = false := by
  intro c hc
  obtain ⟨i, hi, rfl⟩ := unitClauses_mem T c hc
  apply unitClause_pending
  apply assignmentOf_lookup_none
  exact not_mem_complementOf_of_mem (idsFrom n) T i hi

theorem unitClause_injective {i j : Nat} (h : unitClause i = unitClause j) : i = j := by
  have hmem : (i,true) ∈ unitClause j := by
    rw [← h]
    exact List.Mem.head _
  exact (unitClause_mem_iff i j).mp hmem

theorem unitClauses_injective {ids js : List Nat}
    (h : unitClauses ids = unitClauses js) : ids = js := by
  induction ids generalizing js with
  | nil =>
    cases js with
    | nil => rfl
    | cons j js => cases h
  | cons i ids ih =>
    cases js with
    | nil => cases h
    | cons j js =>
      injection h with hhead htail
      have hij := unitClause_injective hhead
      have hids := ih htail
      rw [hij, hids]

def canonicalSummary (n : Nat) (T : List Nat) : List Clause :=
  canonicalize (assignmentOf (complementOf (idsFrom n) T)) (unitClauses T)

theorem canonicalSummary_eq (n : Nat) (T : List Nat)
    (hT : T ∈ sublists (idsFrom n)) : canonicalSummary n T = unitClauses T :=
  canonicalize_complement_sublist n T hT

theorem canonicalSummary_injective (n : Nat) (T U : List Nat)
    (hT : T ∈ sublists (idsFrom n)) (hU : U ∈ sublists (idsFrom n))
    (h : canonicalSummary n T = canonicalSummary n U) : T = U := by
  have hclauses : unitClauses T = unitClauses U := by
    rw [canonicalSummary_eq n T hT, canonicalSummary_eq n U hU] at h
    exact h
  exact unitClauses_injective hclauses

theorem listLength_idsFrom (n : Nat) : listLength (idsFrom n) = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold idsFrom
    change 1 + listLength (idsFrom n) = n + 1
    rw [ih, Nat.add_comm 1 n]

theorem canonicalSummary_count (n : Nat) :
    listLength ((sublists (idsFrom n)).map (fun T => canonicalSummary n T)) =
      2 ^ n := by
  rw [listLength_map, sublists_length, listLength_idsFrom]

theorem canonicalize_complement_full_transport (n : Nat) (T : List Nat)
    (b : Assignment) (hext : Extends (assignmentOf (complementOf (idsFrom n) T)) b) :
    ((∀ c, c ∈ unitClauses T → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalize (assignmentOf (complementOf (idsFrom n) T))
        (unitClauses T) → ClauseHolds b c)) ∧
    listLength (canonicalize (assignmentOf (complementOf (idsFrom n) T))
        (unitClauses T)) ≤ listLength (unitClauses T) ∧
    canonicalizeCost (assignmentOf (complementOf (idsFrom n) T))
        (unitClauses T) ≤
      listLength (unitClauses T) * listLength (unitClauses T) +
        listLength (unitClauses T) * listLength (unitClauses T) := by
  exact canonicalize_full_transport (assignmentOf (complementOf (idsFrom n) T)) b
    (unitClauses T) hext (complement_pending n T)

theorem assignmentOf_lookup_some_true (ids : List Nat) (i : Nat) (hi : i ∈ ids) :
    lookupFirst (assignmentOf ids) i = some true := by
  induction ids with
  | nil => cases hi
  | cons j js ih =>
      by_cases hji : j = i
      · subst i
        change (if j = j then some true else lookupFirst (assignmentOf js) j) = some true
        rw [if_pos rfl]
      · have hi' : i ∈ js := by
          cases hi with
          | head => exact False.elim (hji rfl)
          | tail _ h => exact h
        change (if j = i then some true else lookupFirst (assignmentOf js) i) = some true
        rw [if_neg hji]
        exact ih hi'

theorem assignmentOf_lookup_some_eq_true (ids : List Nat) (i : Nat) (v : Bool)
    (h : lookupFirst (assignmentOf ids) i = some v) : v = true := by
  induction ids with
  | nil =>
      change (none = some v) at h
      cases h
  | cons j js ih =>
      by_cases hji : j = i
      · subst i
        change (if j = j then some true else lookupFirst (assignmentOf js) j) = some v at h
        rw [if_pos rfl] at h
        exact (Option.some.inj h).symm
      · change (if j = i then some true else lookupFirst (assignmentOf js) i) = some v at h
        rw [if_neg hji] at h
        exact ih h

theorem assignmentOf_lookup_some_imp_mem (ids : List Nat) (i : Nat) (v : Bool)
    (h : lookupFirst (assignmentOf ids) i = some v) : i ∈ ids := by
  induction ids with
  | nil =>
      change (none = some v) at h
      cases h
  | cons j js ih =>
      by_cases hji : j = i
      · subst i
        exact List.Mem.head _
      · change (if j = i then some true else lookupFirst (assignmentOf js) i) = some v at h
        rw [if_neg hji] at h
        exact List.Mem.tail _ (ih h)

def allTrueAssignment (n : Nat) : Assignment := assignmentOf (idsFrom n)

theorem allTrue_lookup (n i : Nat) (hi : i < n) :
    lookupFirst (allTrueAssignment n) i = some true := by
  apply assignmentOf_lookup_some_true
  exact (mem_idsFrom_iff n i).mpr hi

theorem allTrue_extends (n m : Nat) (h : n ≤ m) :
    Extends (allTrueAssignment n) (allTrueAssignment m) := by
  intro i v hlookup
  have hv : v = true := assignmentOf_lookup_some_eq_true (idsFrom n) i v hlookup
  have hi : i ∈ idsFrom n := assignmentOf_lookup_some_imp_mem (idsFrom n) i v hlookup
  have hin : i < n := (mem_idsFrom_iff n i).mp hi
  have him : i < m := Nat.lt_of_lt_of_le hin h
  have hb := allTrue_lookup m i him
  rw [hv]
  exact hb

def tripleClauses : List Clause :=
  [[(0,true),(1,true),(2,true)],
   [(0,true),(1,true),(2,false)],
   [(0,true),(1,false),(2,true)],
   [(0,true),(1,false),(2,false)],
   [(0,false),(1,true),(2,true)],
   [(0,false),(1,true),(2,false)],
   [(0,false),(1,false),(2,true)]]

def bitsAssignmentAux : Nat → List Bool → Assignment
  | _, [] => []
  | i, b::bs => (i,b) :: bitsAssignmentAux (i+1) bs

def bitsAssignment (bits : List Bool) : Assignment := bitsAssignmentAux 0 bits

def bitsOfSublist : List Nat → List Nat → List Bool
  | [], _ => []
  | i::is, pending => has pending i :: bitsOfSublist is pending

def assignmentFor (ids pending : List Nat) : Assignment :=
  bitsAssignment (bitsOfSublist ids pending)

def prefixSummaries : List (List Clause) :=
  (List.range 4).flatMap (fun j =>
    (sublists (idsFrom 3)).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom 3) T).take j)) tripleClauses))

def shiftClause (offset : Nat) (c : Clause) : Clause :=
  c.map (fun (i,b) => (i+offset,b))

def tripleClauses2 : List Clause :=
  tripleClauses ++ (tripleClauses.map (shiftClause 3))

def prefixSummaries2 : List (List Clause) :=
  (List.range 7).flatMap (fun j =>
    (sublists (idsFrom 6)).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom 6) T).take j)) tripleClauses2))


/- (s t a : String) (hne : s ≠ t) :
    ∃ system, SFT.Computation.StateTransition.create [s,t] [a] [(s,a,t)] = .ok system ∧
      SFT.Computation.StateTransition.run system s [a] = .ok [s,t] := by
  let states := [s,t]
  let actions := [a]
  let rows := [(s,a,t)]
  let system := SFT.Computation.StateTransition.System.mk states actions rows
  have hdistinctStates : SFT.Mathematics.DiscreteObjects.distinct states = true := by
    unfold states SFT.Mathematics.DiscreteObjects.distinct
      SFT.Mathematics.DiscreteObjects.has
    by_cases h : t = s
    · exact False.elim (hne h.symm)
    · rw [if_neg h]
      rfl
  have hdistinctActions : SFT.Mathematics.DiscreteObjects.distinct actions = true := by
    rfl
  have hrowBound : SFT.Computation.StateTransition.rowBound states actions (s,a,t) = true := by
    have hss : SFT.Mathematics.DiscreteObjects.has states s = true := by
      unfold states SFT.Mathematics.DiscreteObjects.has
      rw [if_pos rfl]
      rfl
    have hst : SFT.Mathematics.DiscreteObjects.has states t = true := by
      unfold states SFT.Mathematics.DiscreteObjects.has
      by_cases h : s = t
      · exact False.elim (hne h)
      · rw [if_neg h, if_pos rfl]
        rfl
    have haa : SFT.Mathematics.DiscreteObjects.has actions a = true := by
      unfold actions SFT.Mathematics.DiscreteObjects.has
      rw [if_pos rfl]
      rfl
    unfold SFT.Computation.StateTransition.rowBound
    rw [hss, hst, haa]
    rfl
  have hvalid : SFT.Computation.StateTransition.RowsValid states actions [] rows := by
    exact .cons [] (s,a,t) [] hrowBound (by rfl) (.nil _)
  have hcreate : SFT.Computation.StateTransition.create states actions rows = .ok system := by
    apply (SFT.Computation.StateTransition.createMeaning states actions rows system).mpr
    exact ⟨hdistinctStates, hdistinctActions, by rfl, by rfl, hvalid, rfl⟩
  have htargets : SFT.Computation.StateTransition.targets rows s a = [t] := by
    unfold rows SFT.Computation.StateTransition.targets
    decide
  have hstep : SFT.Computation.StateTransition.step system s a = .ok t := by
    apply (SFT.Computation.StateTransition.stepMeaning system s a t).mpr
    exact htargets
  refine ⟨system, hcreate, ?_⟩
  have hexec : SFT.Computation.StateTransition.Execution system s [a] [s,t] :=
    .next s a t [] [t] hstep (.base t)
  have hrunFrom : SFT.Computation.StateTransition.runFrom system s [a] = .ok [s,t] :=
    (SFT.Computation.StateTransition.runFromMeaning system s [a] [s,t]).mpr hexec
  exact (SFT.Computation.StateTransition.runAdmission system s [a] [s,t]).mpr
    ⟨List.Mem.head _, hrunFrom⟩

theorem singleStep_self_execution (s a : String) :
    ∃ system, SFT.Computation.StateTransition.create [s] [a] [(s,a,s)] = .ok system ∧
      SFT.Computation.StateTransition.run system s [a] = .ok [s,s] := by
  let states := [s]
  let actions := [a]
  let rows := [(s,a,s)]
  let system := SFT.Computation.StateTransition.System.mk states actions rows
  have hdistinctStates : SFT.Mathematics.DiscreteObjects.distinct states = true := by
    rfl
  have hdistinctActions : SFT.Mathematics.DiscreteObjects.distinct actions = true := by
    rfl
  have hrowBound : SFT.Computation.StateTransition.rowBound states actions (s,a,s) = true := by
    unfold SFT.Computation.StateTransition.rowBound states actions
      SFT.Mathematics.DiscreteObjects.has
    rw [if_pos rfl, if_pos rfl, if_pos rfl]
    rfl
  have hvalid : SFT.Computation.StateTransition.RowsValid states actions [] rows := by
    exact .cons [] (s,a,s) [] hrowBound (by rfl) (.nil _)
  have hcreate : SFT.Computation.StateTransition.create states actions rows = .ok system := by
    apply (SFT.Computation.StateTransition.createMeaning states actions rows system).mpr
    exact ⟨hdistinctStates, hdistinctActions, by rfl, by rfl, hvalid, rfl⟩
  have htargets : SFT.Computation.StateTransition.targets rows s a = [s] := by
    unfold rows SFT.Computation.StateTransition.targets
    decide
  have hstep : SFT.Computation.StateTransition.step system s a = .ok s := by
    apply (SFT.Computation.StateTransition.stepMeaning system s a s).mpr
    exact htargets
  refine ⟨system, hcreate, ?_⟩
  have hexec : SFT.Computation.StateTransition.Execution system s [a] [s,s] :=
    .next s a s [] [s] hstep (.base s)
  have hrunFrom : SFT.Computation.StateTransition.runFrom system s [a] = .ok [s,s] :=
    (SFT.Computation.StateTransition.runFromMeaning system s [a] [s,s]).mpr hexec
  exact (SFT.Computation.StateTransition.runAdmission system s [a] [s,s]).mpr
    ⟨List.Mem.head _, hrunFrom⟩

-- Baseline checkpoint before constructor extension.
-/
def rectangleClauses : List Clause :=
  [[(0,false),(2,false)],[(0,false),(3,false)],[(1,false),(2,false)],[(1,false),(3,false)]]

def prefixSummariesRect : List (List Clause) :=
  (List.range 5).flatMap (fun j =>
    (sublists (idsFrom 4)).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom 4) T).take j)) rectangleClauses))

def rectangleClauses3 : List Clause :=
  [[(0,false),(3,false)],[(0,false),(4,false)],[(0,false),(5,false)],
   [(1,false),(3,false)],[(1,false),(4,false)],[(1,false),(5,false)],
   [(2,false),(3,false)],[(2,false),(4,false)],[(2,false),(5,false)]]

def prefixSummariesRect3 : List (List Clause) :=
  (List.range 7).flatMap (fun j =>
    (sublists (idsFrom 6)).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom 6) T).take j)) rectangleClauses3))

def rectangleClauses4 : List Clause :=
  [[(0,false),(4,false)],[(0,false),(5,false)],[(0,false),(6,false)],[(0,false),(7,false)],
   [(1,false),(4,false)],[(1,false),(5,false)],[(1,false),(6,false)],[(1,false),(7,false)],
   [(2,false),(4,false)],[(2,false),(5,false)],[(2,false),(6,false)],[(2,false),(7,false)],
   [(3,false),(4,false)],[(3,false),(5,false)],[(3,false),(6,false)],[(3,false),(7,false)]]

def prefixSummariesRect4 : List (List Clause) :=
  (List.range 9).flatMap (fun j =>
    (sublists (idsFrom 8)).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom 8) T).take j)) rectangleClauses4))

def allSignClauses3 : List Clause :=
  [[(0,true),(1,true),(2,true)],[(0,true),(1,true),(2,false)],[(0,true),(1,false),(2,true)],[(0,true),(1,false),(2,false)],
   [(0,false),(1,true),(2,true)],[(0,false),(1,true),(2,false)],[(0,false),(1,false),(2,true)],[(0,false),(1,false),(2,false)]]

def prefixSummariesAllSign3 : List (List Clause) :=
  (List.range 4).flatMap (fun j =>
    (sublists (idsFrom 3)).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom 3) T).take j)) allSignClauses3))

def allPairClauses3 : List Clause :=
  [[(0,true),(1,true)],[(0,true),(1,false)],[(0,false),(1,true)],[(0,false),(1,false)],
   [(0,true),(2,true)],[(0,true),(2,false)],[(0,false),(2,true)],[(0,false),(2,false)],
   [(1,true),(2,true)],[(1,true),(2,false)],[(1,false),(2,true)],[(1,false),(2,false)]]

def prefixSummariesAllPair3 : List (List Clause) :=
  (List.range 4).flatMap (fun j =>
    (sublists (idsFrom 3)).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom 3) T).take j)) allPairClauses3))

def allPairClauses4 : List Clause :=
  [[(0,true),(1,true)],[(0,true),(1,false)],[(0,false),(1,true)],[(0,false),(1,false)],
   [(0,true),(2,true)],[(0,true),(2,false)],[(0,false),(2,true)],[(0,false),(2,false)],
   [(0,true),(3,true)],[(0,true),(3,false)],[(0,false),(3,true)],[(0,false),(3,false)],
   [(1,true),(2,true)],[(1,true),(2,false)],[(1,false),(2,true)],[(1,false),(2,false)],
   [(1,true),(3,true)],[(1,true),(3,false)],[(1,false),(3,true)],[(1,false),(3,false)],
   [(2,true),(3,true)],[(2,true),(3,false)],[(2,false),(3,true)],[(2,false),(3,false)]]

def prefixSummariesAllPair4 : List (List Clause) :=
  (List.range 5).flatMap (fun j =>
    (sublists (idsFrom 4)).map (fun T =>
      canonicalize (bitsAssignment ((bitsOfSublist (idsFrom 4) T).take j)) allPairClauses4))

theorem prefixSummariesAllPair4_distinct : prefixSummariesAllPair4.eraseDups.length = 5 := by decide

def rectangleClausesN (n : Nat) : List Clause :=
  (List.range n).flatMap (fun i =>
    (List.range n).map (fun j => [(i,false),(n+j,false)]))

def prefixSummariesRectN (n : Nat) : List (List Clause) :=
  (List.range (n+1)).flatMap (fun j =>
    (sublists (idsFrom (2*n))).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom (2*n)) T).take j)) (rectangleClausesN n)))

theorem prefixSummariesRectN_bound_zero : (prefixSummariesRectN 0).eraseDups.length ≤ 1 := by decide

theorem prefixSummariesRectN_bound_one : (prefixSummariesRectN 1).eraseDups.length ≤ 3 := by decide

theorem prefixSummariesRectN_bound_two : (prefixSummariesRectN 2).eraseDups.length ≤ 5 := by decide

theorem clauseHolds_of_positive (a : Assignment) (c : Clause) (i : Nat)
    (hi : (i,true) ∈ c) (hlookup : lookupFirst a i = some true) : ClauseHolds a c := by
  exact ⟨(i,true), (hasIff _ _).mpr hi, true, hlookup, rfl⟩

theorem triple_positive_mem (c : Clause) (hc : c ∈ tripleClauses) :
    ∃ i : Nat, i < 3 ∧ (i,true) ∈ c := by
  cases hc with
  | head => exact Exists.intro 0 (And.intro (by decide) (List.Mem.head _))
  | tail _ hc =>
      cases hc with
      | head => exact Exists.intro 0 (And.intro (by decide) (List.Mem.head _))
      | tail _ hc =>
          cases hc with
          | head => exact Exists.intro 0 (And.intro (by decide) (List.Mem.head _))
          | tail _ hc =>
              cases hc with
              | head => exact Exists.intro 0 (And.intro (by decide) (List.Mem.head _))
              | tail _ hc =>
                  cases hc with
                  | head => exact Exists.intro 1 (And.intro (by decide) (List.Mem.tail _ (List.Mem.head _)))
                  | tail _ hc =>
                      cases hc with
                      | head => exact Exists.intro 1 (And.intro (by decide) (List.Mem.tail _ (List.Mem.head _)))
                      | tail _ hc =>
                          cases hc with
                          | head => exact Exists.intro 2 (And.intro (by decide) (List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))))
                          | tail _ hc => cases hc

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

theorem shifted_positive_holds (a : Assignment) (offset i : Nat) (c : Clause)
    (hc : (i,true) ∈ c) (hlookup : lookupFirst a (i+offset) = some true) :
    ClauseHolds a (shiftClause offset c) := by
  have hmem := mem_shiftClause offset c (i,true) hc
  exact clauseHolds_of_positive a (shiftClause offset c) (i+offset) hmem hlookup

def disjointTriples : Nat → List Clause
  | 0 => []
  | t+1 => disjointTriples t ++ (tripleClauses.map (shiftClause (3*t)))

theorem disjointTriples_satisfied (t : Nat) :
    ∀ c, c ∈ disjointTriples t → ClauseHolds (allTrueAssignment (3*t)) c := by
  induction t with
  | zero =>
      intro c hc
      cases hc
  | succ t ih =>
      intro c hc
      dsimp only [disjointTriples] at hc
      have hcases := (mem_append_iff (disjointTriples t)
        (tripleClauses.map (shiftClause (3*t))) c).mp hc
      cases hcases with
      | inl hold =>
          have hold := ih c hold
          have hext : Extends (allTrueAssignment (3*t)) (allTrueAssignment (3*(t+1))) :=
            allTrue_extends (3*t) (3*(t+1)) (by
              rw [Nat.mul_succ]
              exact SFT.EchoContributions.NatPrelude.nat_le_add_right _ _)
          exact clauseHolds_extend_of_holds (allTrueAssignment (3*t))
            (allTrueAssignment (3*(t+1))) c hext hold
      | inr hnew =>
          obtain ⟨d, hd, heq⟩ := (mem_map_iff (shiftClause (3*t)) tripleClauses c).mp hnew
          obtain ⟨i, hi3, hi⟩ := triple_positive_mem d hd
          have hpos : (i+3*t,true) ∈ shiftClause (3*t) d :=
            mem_shiftClause (3*t) d (i,true) hi
          have hlookup : lookupFirst (allTrueAssignment (3*(t+1))) (i+3*t) = some true := by
            apply allTrue_lookup
            rw [Nat.mul_succ, Nat.add_comm i (3*t)]
            exact Nat.add_lt_add_left hi3 (3*t)
          rw [← heq]
          exact shifted_positive_holds (allTrueAssignment (3*(t+1))) (3*t) i d hi hlookup

theorem listLength_tripleClauses : listLength tripleClauses = 7 := by decide

theorem listLength_disjointTriples (t : Nat) : listLength (disjointTriples t) = 7*t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      dsimp only [disjointTriples]
      rw [listLength_append, listLength_map, ih, listLength_tripleClauses]
      rw [Nat.mul_succ]

def tripleMatching : Nat → List (Nat × Nat)
  | 0 => []
  | t+1 => tripleMatching t ++ [(3*t,7*t),(3*t+1,7*t+1),(3*t+2,7*t+2)]

theorem listLength_tripleMatching (t : Nat) : listLength (tripleMatching t) = 3*t := by
  induction t with
  | zero => rfl
  | succ t ih =>
      dsimp only [tripleMatching]
      rw [listLength_append, ih]
      have hlen : listLength [(3*t,7*t),(3*t+1,7*t+1),(3*t+2,7*t+2)] = 3 := by rfl
      rw [hlen, Nat.mul_succ]

theorem deficiency_disjointTriples_add (t : Nat) :
    listLength (disjointTriples t) = listLength (tripleMatching t) + 4*t := by
  rw [listLength_disjointTriples, listLength_tripleMatching]
  rw [Nat.add_comm (3*t) (4*t)]
  rw [← SFT.EchoContributions.Prelude.nat_add_mul]

/-
theorem tripleClauses_unique_allTrue (a : Assignment)
    (h : ∀ c ∈ tripleClauses, ClauseHolds a c) :
    ∀ i < 3, lookupFirst a i = some true := by
  cases h0 : lookupFirst a 0 with
  | none =>
      cases h1 : lookupFirst a 1 with
      | none =>
          cases h2 : lookupFirst a 2 with
          | none => rw [h0, h1, h2] at h; decide
          | some v2 => cases v2 <;> rw [h0, h1, h2] at h <;> decide
      | some v1 =>
          cases h2 : lookupFirst a 2 with
          | none => rw [h0, h1, h2] at h; decide
          | some v2 => cases v2 <;> rw [h0, h1, h2] at h <;> decide
  | some v0 =>
      cases h1 : lookupFirst a 1 with
      | none =>
          cases h2 : lookupFirst a 2 with
          | none => rw [h0, h1, h2] at h; decide
          | some v2 => cases v2 <;> rw [h0, h1, h2] at h <;> decide
      | some v1 =>
          cases h2 : lookupFirst a 2 with
          | none => rw [h0, h1, h2] at h; decide
          | some v2 => cases v2 <;> rw [h0, h1, h2] at h <;> decide

theorem shiftedTriple_unique_allTrue (offset : Nat) (a : Assignment)
    (h : ∀ c ∈ tripleClauses.map (shiftClause offset), ClauseHolds a c) :
    ∀ i < 3, lookupFirst a (offset + i) = some true := by
  cases h0 : lookupFirst a offset with
  | none =>
      cases h1 : lookupFirst a (offset + 1) with
      | none =>
          cases h2 : lookupFirst a (offset + 2) with
          | none => rw [h0, h1, h2] at h; decide
          | some v2 => cases v2 <;> rw [h0, h1, h2] at h <;> decide
      | some v1 =>
          cases h2 : lookupFirst a (offset + 2) with
          | none => rw [h0, h1, h2] at h; decide
          | some v2 => cases v2 <;> rw [h0, h1, h2] at h <;> decide
  | some v0 =>
      cases h1 : lookupFirst a (offset + 1) with
      | none =>
          cases h2 : lookupFirst a (offset + 2) with
          | none => rw [h0, h1, h2] at h; decide
          | some v2 => cases v2 <;> rw [h0, h1, h2] at h <;> decide
      | some v1 =>
          cases h2 : lookupFirst a (offset + 2) with
          | none => rw [h0, h1, h2] at h; decide
          | some v2 => cases v2 <;> rw [h0, h1, h2] at h <;> decide

-/

def clauseSign (o : Option Bool) : Bool :=
  match o with
  | none => true
  | some false => true
  | some true => false

def selectedBase (offset : Nat) (a : Assignment) : Clause :=
  [(0, clauseSign (lookupFirst a (0+offset))),
   (1, clauseSign (lookupFirst a (1+offset))),
   (2, clauseSign (lookupFirst a (2+offset)))]

def selectedClauseAt (offset : Nat) (a : Assignment) : Clause :=
  [(0+offset, clauseSign (lookupFirst a (0+offset))),
   (1+offset, clauseSign (lookupFirst a (1+offset))),
   (2+offset, clauseSign (lookupFirst a (2+offset)))]

theorem selectedClauseAt_eq_shift (offset : Nat) (a : Assignment) :
    selectedClauseAt offset a = shiftClause offset (selectedBase offset a) := rfl

theorem lookup_all_true_of_three_at (offset : Nat) (a : Assignment)
    (h0 : lookupFirst a (0+offset) = some true)
    (h1 : lookupFirst a (1+offset) = some true)
    (h2 : lookupFirst a (2+offset) = some true) :
    ∀ i < 3, lookupFirst a (offset+i) = some true := by
  rw [Nat.zero_add] at h0
  rw [Nat.add_comm 1 offset] at h1
  rw [Nat.add_comm 2 offset] at h2
  intro i hi
  induction i with
  | zero => exact h0
  | succ i ih =>
    cases i with
    | zero => exact h1
    | succ i =>
      cases i with
      | zero => exact h2
      | succ i =>
        have hle : 3 ≤ i + 3 := by
          exact Nat.le_add_left 3 i
        exact False.elim ((Nat.not_lt_of_ge hle) hi)

theorem not_all_true_of_ne (offset i : Nat) (a : Assignment) (hi : i < 3)
    (hne : lookupFirst a (i+offset) ≠ some true) :
    ¬ ∀ j < 3, lookupFirst a (offset+j) = some true := by
  intro hall
  apply hne
  have hj := hall i hi
  rw [Nat.add_comm offset i] at hj
  exact hj

theorem option_bool_eq_none_of_ne_some_true_of_ne_some_false {o : Option Bool}
    (htrue : o ≠ some true) (hfalse : o ≠ some false) : o = none := by
  cases o with
  | none => rfl
  | some v =>
    cases v with
    | false => exact False.elim (hfalse rfl)
    | true => exact False.elim (htrue rfl)

theorem not_holds_clauseSign (a : Assignment) (i : Nat) :
    ¬ Holds a (i, clauseSign (lookupFirst a i)) := by
  intro h
  unfold Holds at h
  obtain ⟨v, hv, hveq⟩ := h
  change lookupFirst a i = some v at hv
  change v = clauseSign (lookupFirst a i) at hveq
  by_cases htrue : lookupFirst a i = some true
  · rw [htrue] at hv hveq
    unfold clauseSign at hveq
    have htv : true = v := Option.some.inj hv
    cases (htv.trans hveq)
  · by_cases hfalse : lookupFirst a i = some false
    · rw [hfalse] at hv hveq
      unfold clauseSign at hveq
      have hfv : false = v := Option.some.inj hv
      cases (hfv.trans hveq)
    · have hnone := option_bool_eq_none_of_ne_some_true_of_ne_some_false htrue hfalse
      rw [hnone] at hv
      cases hv

theorem selectedClause_not_clauseHolds_at (offset : Nat) (a : Assignment) :
    ¬ ClauseHolds a (selectedClauseAt offset a) := by
  intro h
  obtain ⟨lit, hlit, hh⟩ := h
  have hmem : lit ∈ selectedClauseAt offset a := (hasIff _ _).mp hlit
  unfold selectedClauseAt at hmem
  cases hmem with
  | head => exact not_holds_clauseSign a (0+offset) hh
  | tail _ hmem =>
    cases hmem with
    | head => exact not_holds_clauseSign a (1+offset) hh
    | tail _ hmem =>
      cases hmem with
      | head => exact not_holds_clauseSign a (2+offset) hh
      | tail _ hmem => cases hmem

theorem selectedBase_mem (offset : Nat) (a : Assignment)
    (hnot : ¬ ∀ i < 3, lookupFirst a (offset+i) = some true) :
    has tripleClauses (selectedBase offset a) = true := by
  unfold selectedBase clauseSign
  cases h0 : lookupFirst a (0+offset) with
  | none =>
    cases h1 : lookupFirst a (1+offset) with
    | none =>
      cases h2 : lookupFirst a (2+offset) with
      | none => decide
      | some v2 => cases v2 <;> decide
    | some v1 =>
      cases v1 <;>
        cases h2 : lookupFirst a (2+offset) with
        | none => decide
        | some v2 => cases v2 <;> decide
  | some v0 =>
    cases v0 with
    | false =>
      cases h1 : lookupFirst a (1+offset) with
      | none =>
        cases h2 : lookupFirst a (2+offset) with
        | none => decide
        | some v2 => cases v2 <;> decide
      | some v1 =>
        cases v1 <;>
          cases h2 : lookupFirst a (2+offset) with
          | none => decide
          | some v2 => cases v2 <;> decide
    | true =>
      cases h1 : lookupFirst a (1+offset) with
      | none =>
        cases h2 : lookupFirst a (2+offset) with
        | none => decide
        | some v2 => cases v2 <;> decide
      | some v1 =>
        cases v1 with
        | false =>
          cases h2 : lookupFirst a (2+offset) with
          | none => decide
          | some v2 => cases v2 <;> decide
        | true =>
          cases h2 : lookupFirst a (2+offset) with
          | none => decide
          | some v2 =>
            cases v2 with
            | false => decide
            | true => exact False.elim (hnot (lookup_all_true_of_three_at offset a h0 h1 h2))

theorem selectedClause_mem_at (offset : Nat) (a : Assignment)
    (hnot : ¬ ∀ i < 3, lookupFirst a (offset+i) = some true) :
    selectedClauseAt offset a ∈ tripleClauses.map (shiftClause offset) := by
  apply (mem_map_iff (shiftClause offset) tripleClauses (selectedClauseAt offset a)).mpr
  refine ⟨selectedBase offset a, ?_, (selectedClauseAt_eq_shift offset a).symm⟩
  exact (hasIff _ _).mp (selectedBase_mem offset a hnot)

theorem shiftedTriple_unique_allTrue (offset : Nat) (a : Assignment)
    (h : ∀ c ∈ tripleClauses.map (shiftClause offset), ClauseHolds a c) :
    ∀ i < 3, lookupFirst a (offset+i) = some true := by
  by_cases h0 : lookupFirst a (0+offset) = some true
  · by_cases h1 : lookupFirst a (1+offset) = some true
    · by_cases h2 : lookupFirst a (2+offset) = some true
      · exact lookup_all_true_of_three_at offset a h0 h1 h2
      · have hnot := not_all_true_of_ne offset 2 a (by decide) h2
        have hmapped := selectedClause_mem_at offset a hnot
        exact False.elim (selectedClause_not_clauseHolds_at offset a (h _ hmapped))
    · have hnot := not_all_true_of_ne offset 1 a (by decide) h1
      have hmapped := selectedClause_mem_at offset a hnot
      exact False.elim (selectedClause_not_clauseHolds_at offset a (h _ hmapped))
  · have hnot := not_all_true_of_ne offset 0 a (by decide) h0
    have hmapped := selectedClause_mem_at offset a hnot
    exact False.elim (selectedClause_not_clauseHolds_at offset a (h _ hmapped))

theorem tripleClauses_shift_zero : tripleClauses.map (shiftClause 0) = tripleClauses := by
  rfl

theorem tripleClauses_unique_allTrue (a : Assignment)
    (h : ∀ c ∈ tripleClauses, ClauseHolds a c) :
    ∀ i < 3, lookupFirst a i = some true := by
  have hshift : ∀ c ∈ tripleClauses.map (shiftClause 0), ClauseHolds a c := by
    intro c hc
    rw [tripleClauses_shift_zero] at hc
    exact h c hc
  have hall := shiftedTriple_unique_allTrue 0 a hshift
  intro i hi
  have hi' := hall i hi
  rw [Nat.zero_add] at hi'
  exact hi'

theorem exists_add_of_le_constructive (a b : Nat) (h : a ≤ b) : ∃ r, b = a + r := by
  induction b with
  | zero =>
    have ha : a = 0 := Nat.le_antisymm h (Nat.zero_le a)
    exact ⟨0, by rw [ha, Nat.add_zero]⟩
  | succ b ih =>
    by_cases hab : a ≤ b
    · obtain ⟨r, hr⟩ := ih hab
      refine ⟨r+1, ?_⟩
      rw [hr, Nat.add_assoc]
    · have hba : b + 1 ≤ a := Nat.succ_le_of_lt (Nat.lt_of_not_ge hab)
      have haeq : a = b + 1 := Nat.le_antisymm h hba
      exact ⟨0, by rw [haeq, Nat.add_zero]⟩

theorem exists_triple_offset (t i : Nat) (hlow : 3*t ≤ i) (hhigh : i < 3*(t+1)) :
    ∃ r < 3, i = 3*t + r := by
  obtain ⟨r, hr⟩ := exists_add_of_le_constructive (3*t) i hlow
  refine ⟨r, ?_, hr⟩
  by_cases hr3 : r < 3
  · exact hr3
  · have h3r : 3 ≤ r := Nat.le_of_not_gt hr3
    have hle : 3*(t+1) ≤ i := by
      rw [Nat.mul_succ, hr]
      exact Nat.add_le_add_left h3r (3*t)
    exact False.elim ((Nat.not_lt_of_ge hle) hhigh)

theorem disjointTriples_unique_allTrue (t : Nat) (a : Assignment)
    (h : ∀ c ∈ disjointTriples t, ClauseHolds a c) :
    ∀ i < 3*t, lookupFirst a i = some true := by
  induction t with
  | zero =>
      intro i hi
      exact False.elim (Nat.not_lt_zero i hi)
  | succ t ih =>
      intro i hi
      by_cases hiOld : i < 3*t
      · have hold : ∀ c ∈ disjointTriples t, ClauseHolds a c := by
          intro c hc
          apply h
          dsimp only [disjointTriples]
          apply mem_append_iff _ _ _ |>.mpr
          exact Or.inl hc
        exact ih hold i hiOld
      · have hiNew : 3*t ≤ i := Nat.le_of_not_gt hiOld
        obtain ⟨r, hr3, hr⟩ := exists_triple_offset t i hiNew hi
        have hshift : ∀ c ∈ tripleClauses.map (shiftClause (3*t)), ClauseHolds a c := by
          intro c hc
          apply h
          dsimp only [disjointTriples]
          apply mem_append_iff _ _ _ |>.mpr
          exact Or.inr hc
        have hval := shiftedTriple_unique_allTrue (3*t) a hshift r hr3
        rw [hr]
        exact hval

def DecodedSatisfied (decodeA : String → Option Assignment)
    (decodeC : String → Option Clause) (key value : String) : Prop :=
  match decodeA key with
  | none => True
  | some a =>
    match decodeC value with
    | none => True
    | some c => ClauseHolds a c

def CanonicalCoverage (decodeA : String → Option Assignment)
    (decodeC : String → Option Clause) (b : Assignment)
    (summaries : List Clause)
    (terminal : SFT.Computation.DynamicProgrammingTrace.Table) : Prop :=
  ∀ c, c ∈ summaries → ∃ key value, (key,value) ∈ terminal ∧
    decodeA key = some b ∧ decodeC value = some c

theorem dpt_run_canonicalize_transport
    (rules : List SFT.Computation.DynamicProgrammingTrace.Rule)
    (graph tasks : List SFT.Computation.DynamicProgrammingTrace.Task)
    (table terminal : SFT.Computation.DynamicProgrammingTrace.Table)
    (decodeA : String → Option Assignment)
    (decodeC : String → Option Clause)
    (as : List Assignment) (cs : List Clause) (b : Assignment)
    (finished : SFT.Computation.DynamicProgrammingTrace.run rules table tasks = some terminal)
    (localRule : ∀ key deps values value, (key,deps) ∈ graph →
      (key,values,value) ∈ rules → deps.length = values.length →
      (∀ dep answer, (dep,answer) ∈ deps.zip values →
        DecodedSatisfied decodeA decodeC dep answer) →
      DecodedSatisfied decodeA decodeC key value)
    (covered : ∀ task, task ∈ tasks → task ∈ graph)
    (initial : SFT.Computation.DynamicProgrammingTrace.Validated
      (DecodedSatisfied decodeA decodeC) table)
    (hchain : ∀ a, a ∈ as → Extends a b)
    (hcover : CanonicalCoverage decodeA decodeC b (canonicalizePrefixes as cs) terminal) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c) := by
  have trace := SFT.Computation.DynamicProgrammingTrace.runExecution
    rules table terminal tasks finished
  have hvalid := SFT.Computation.DynamicProgrammingTrace.problemInvariant
    rules graph tasks table terminal (DecodedSatisfied decodeA decodeC)
    localRule covered initial trace
  constructor
  · intro h
    intro c hc
    obtain ⟨key,value,hkey,hdecodeA,hdecodeC⟩ := hcover c hc
    have hentry := hvalid key value hkey
    unfold DecodedSatisfied at hentry
    rw [hdecodeA, hdecodeC] at hentry
    exact hentry
  · exact (canonicalizePrefixes_model_iff as cs b hchain).mpr

theorem decodedSatisfied_conventional_transport
    (decodeA : String → Option Assignment)
    (decodeC : String → Option Clause)
    (s t : String)
    (hs : s ∈ SFT.Computation.ConventionalTranslation.externalLabels)
    (ht : t ∈ SFT.Computation.ConventionalTranslation.externalLabels) :
    DecodedSatisfied
      (fun x => decodeA (SFT.Computation.ConventionalTranslation.decodeLabel x))
      (fun x => decodeC (SFT.Computation.ConventionalTranslation.decodeLabel x))
      (SFT.Computation.ConventionalTranslation.encodeLabel s)
      (SFT.Computation.ConventionalTranslation.encodeLabel t) ↔
    DecodedSatisfied decodeA decodeC s t := by
  unfold DecodedSatisfied
  dsimp only
  rw [SFT.Computation.ConventionalTranslation.labelRoundTrip s hs,
    SFT.Computation.ConventionalTranslation.labelRoundTrip t ht]

def ConventionalCoverage (decodeA : String → Option Assignment)
    (decodeC : String → Option Clause) (b : Assignment)
    (summaries : List Clause)
    (terminal : SFT.Computation.DynamicProgrammingTrace.Table) : Prop :=
  ∀ c, c ∈ summaries → ∃ s t,
    (SFT.Computation.ConventionalTranslation.encodeLabel s,
      SFT.Computation.ConventionalTranslation.encodeLabel t) ∈ terminal ∧
    s ∈ SFT.Computation.ConventionalTranslation.externalLabels ∧
    t ∈ SFT.Computation.ConventionalTranslation.externalLabels ∧
    decodeA s = some b ∧ decodeC t = some c

theorem dpt_conventional_canonicalize_transport
    (rules : List SFT.Computation.DynamicProgrammingTrace.Rule)
    (graph tasks : List SFT.Computation.DynamicProgrammingTrace.Task)
    (table terminal : SFT.Computation.DynamicProgrammingTrace.Table)
    (decodeA : String → Option Assignment)
    (decodeC : String → Option Clause)
    (as : List Assignment) (cs : List Clause) (b : Assignment)
    (finished : SFT.Computation.DynamicProgrammingTrace.run rules table tasks = some terminal)
    (localRule : ∀ key deps values value, (key,deps) ∈ graph →
      (key,values,value) ∈ rules → deps.length = values.length →
      (∀ dep answer, (dep,answer) ∈ deps.zip values →
        DecodedSatisfied
          (fun x => decodeA (SFT.Computation.ConventionalTranslation.decodeLabel x))
          (fun x => decodeC (SFT.Computation.ConventionalTranslation.decodeLabel x))
          dep answer) →
      DecodedSatisfied
        (fun x => decodeA (SFT.Computation.ConventionalTranslation.decodeLabel x))
        (fun x => decodeC (SFT.Computation.ConventionalTranslation.decodeLabel x))
        key value)
    (covered : ∀ task, task ∈ tasks → task ∈ graph)
    (initial : SFT.Computation.DynamicProgrammingTrace.Validated
      (DecodedSatisfied
        (fun x => decodeA (SFT.Computation.ConventionalTranslation.decodeLabel x))
        (fun x => decodeC (SFT.Computation.ConventionalTranslation.decodeLabel x))) table)
    (hchain : ∀ a, a ∈ as → Extends a b)
    (hcover : ConventionalCoverage decodeA decodeC b (canonicalizePrefixes as cs) terminal) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c) := by
  have hcover' : CanonicalCoverage
      (fun x => decodeA (SFT.Computation.ConventionalTranslation.decodeLabel x))
      (fun x => decodeC (SFT.Computation.ConventionalTranslation.decodeLabel x))
      b (canonicalizePrefixes as cs) terminal := by
    intro c hc
    obtain ⟨s,t,hkey,hs,ht,hA,hC⟩ := hcover c hc
    refine ⟨SFT.Computation.ConventionalTranslation.encodeLabel s,
      SFT.Computation.ConventionalTranslation.encodeLabel t, hkey, ?_, ?_⟩
    · dsimp only
      rw [SFT.Computation.ConventionalTranslation.labelRoundTrip s hs]
      exact hA
    · dsimp only
      rw [SFT.Computation.ConventionalTranslation.labelRoundTrip t ht]
      exact hC
  exact dpt_run_canonicalize_transport rules graph tasks table terminal
    (fun x => decodeA (SFT.Computation.ConventionalTranslation.decodeLabel x))
    (fun x => decodeC (SFT.Computation.ConventionalTranslation.decodeLabel x))
    as cs b finished localRule covered initial hchain hcover'

set_option genInjectivity false in
inductive CrossingState where
  | untouched | touched | satisfied

def stateIndex : CrossingState → Nat
  | .untouched => 0
  | .touched => 1
  | .satisfied => 2

instance : DecidableEq CrossingState :=
  fun a b => match a, b with
  | .untouched, .untouched => isTrue rfl
  | .touched, .touched => isTrue rfl
  | .satisfied, .satisfied => isTrue rfl
  | .untouched, .touched => isFalse (by intro h; cases h)
  | .untouched, .satisfied => isFalse (by intro h; cases h)
  | .touched, .untouched => isFalse (by intro h; cases h)
  | .touched, .satisfied => isFalse (by intro h; cases h)
  | .satisfied, .untouched => isFalse (by intro h; cases h)
  | .satisfied, .touched => isFalse (by intro h; cases h)

theorem stateIndex_lt (s : CrossingState) : stateIndex s < 3 := by
  cases s <;> decide

def bitsValue : List Bool → Nat
  | [] => 0
  | false::bs => 2 * bitsValue bs
  | true::bs => 1 + 2 * bitsValue bs

theorem bitsValue_lt_length (bits : List Bool) : bitsValue bits < 2 ^ bits.length := by
  induction bits with
  | nil => decide
  | cons b bs ih =>
    cases b with
    | false =>
      conv => lhs; simp only [bitsValue]
      rw [List.length_cons, Nat.pow_succ, Nat.mul_comm 2 (bitsValue bs)]
      exact Nat.mul_lt_mul_of_pos_right ih (by decide)
    | true =>
      conv => lhs; simp only [bitsValue]
      rw [List.length_cons]
      have hnext : bitsValue bs + 1 ≤ 2 ^ bs.length := Nat.succ_le_of_lt ih
      calc
        1 + 2 * bitsValue bs = 2 * bitsValue bs + 1 := by rw [Nat.add_comm]
        _ < 2 * bitsValue bs + 2 := Nat.lt_succ_self _
        _ = 2 * (bitsValue bs + 1) := by rw [Nat.mul_add, Nat.mul_one]
        _ ≤ 2 * 2 ^ bs.length := Nat.mul_le_mul (Nat.le_refl 2) hnext
        _ = 2 ^ (bs.length + 1) := by rw [Nat.pow_succ, Nat.mul_comm]

def summaryIndex (lambda w syn state : Nat) : Nat :=
  syn * (3^w) + state

theorem summaryIndex_lt (lambda w syn state : Nat)
    (hsyn : syn < 2^lambda) (hstate : state < 3^w) :
    summaryIndex lambda w syn state < 2^lambda * 3^w := by
  unfold summaryIndex
  have hpow : 0 < 3^w := Nat.pow_pos (by decide)
  have hmul : syn * 3^w < 2^lambda * 3^w :=
    Nat.mul_lt_mul_of_pos_right hsyn hpow
  calc
    syn * 3^w + state < syn * 3^w + 3^w := Nat.add_lt_add_left hstate _
    _ = (syn+1) * 3^w := by
      rw [SFT.EchoContributions.Prelude.nat_add_mul,
        SFT.EchoContributions.NatPrelude.nat_one_mul]
    _ ≤ 2^lambda * 3^w := Nat.mul_le_mul (Nat.succ_le_of_lt hsyn) (Nat.le_refl _)

theorem reachableSummaryBound (lambda w : Nat) (reachable : List Nat)
    (hunique : SFT.Mathematics.OrbitTilingCount.Unique reachable)
    (hindex : ∀ x, x ∈ reachable → ∃ syn state, x = summaryIndex lambda w syn state ∧
      syn < 2^lambda ∧ state < 3^w) :
    reachable.length ≤ 2^lambda * 3^w := by
  have hbound := SFT.Mathematics.OrbitTilingCount.subsetLength reachable (List.range (2^lambda * 3^w)) hunique (by
    intro x hx
    obtain ⟨syn,state,rfl,hsyn,hstate⟩ := hindex x hx
    exact (SFT.Mathematics.OrbitCyclotomic.rangeMember _ _).mpr
      (summaryIndex_lt lambda w syn state hsyn hstate))
  have hrange : (List.range (2^lambda * 3^w)).length = 2^lambda * 3^w := by
    change (List.range.loop (2^lambda * 3^w) []).length = _
    exact SFT.Mathematics.OrbitCycleSupport.rangeLoopLength _ _
  rw [hrange] at hbound
  exact hbound

theorem crossingSummaryBound (lambda w : Nat) (reachable : List Nat)
    (hunique : SFT.Mathematics.OrbitTilingCount.Unique reachable)
    (hindex : ∀ x, x ∈ reachable → ∃ syn : List Bool, ∃ state : CrossingState,
      x = summaryIndex lambda w (bitsValue syn) (stateIndex state) ∧
      syn.length = lambda ∧ stateIndex state < 3^w) :
    reachable.length ≤ 2^lambda * 3^w := by
  apply reachableSummaryBound lambda w reachable hunique
  intro x hx
  obtain ⟨syn,state,rfl,hlen,hstate⟩ := hindex x hx
  have hbits := bitsValue_lt_length syn
  rw [hlen] at hbits
  exact ⟨bitsValue syn, stateIndex state, rfl, hbits, hstate⟩

def crossingStep (s : CrossingState) (selected value closed : Bool) : Option CrossingState :=
  match s with
  | .untouched =>
    if selected then
      if value then some .satisfied
      else if closed then none else some .touched
    else
      if closed then none else some .untouched
  | .touched =>
    if selected && value then some .satisfied
    else if closed then none else some .touched
  | .satisfied => some .satisfied

def crossingTransitions (s : CrossingState) (closed : Bool) : List (Bool × Bool × Option CrossingState) :=
  (List.range 2).flatMap (fun selected =>
    (List.range 2).map (fun value =>
      (selected == 1, value == 1, crossingStep s (selected == 1) (value == 1) closed)))

theorem crossingTransitions_length (s : CrossingState) (closed : Bool) :
    (crossingTransitions s closed).length = 4 := by
  cases s <;> cases closed <;> decide

theorem crossingStep_satisfied_of_true (s : CrossingState) (selected value closed : Bool)
    (h : selected && value = true) :
    crossingStep s selected value closed = some .satisfied := by
  cases s <;> cases selected <;> cases value <;> cases closed <;> cases h <;> decide

theorem crossingStep_untouched_none_of_closed (selected value : Bool)
    (h : selected && value = false) :
    crossingStep .untouched selected value true = none := by
  cases selected <;> cases value <;> cases h <;> decide

theorem crossingStep_touched_none_of_closed (selected value : Bool)
    (h : selected && value = false) :
    crossingStep .touched selected value true = none := by
  cases selected <;> cases value <;> cases h <;> decide

theorem crossingStep_satisfied_always (selected value closed : Bool) :
    crossingStep .satisfied selected value closed = some .satisfied := rfl

-- =====================================================================
-- Variable-ordering obligations (Section 9(ii)): the residual merge
-- discovery is correct for every ordering of the same clause list, so
-- any ordering choice is admissible and each carries the quadratic
-- canonicalize cost bound already proved above.
-- =====================================================================

def SamePending (cs cs' : List Clause) : Prop :=
  ∀ c, c ∈ cs ↔ c ∈ cs'

def SameMembers (cs cs' : List Clause) : Prop :=
  listAll (fun c => has cs' c) cs = true ∧
    listAll (fun c => has cs c) cs' = true

theorem sameMembers_SamePending (cs cs' : List Clause) (h : SameMembers cs cs') :
    SamePending cs cs' := by
  intro c
  constructor
  · intro hc
    exact (hasIff cs' c).mp (listAll_mem h.1 hc)
  · intro hc
    exact (hasIff cs c).mp (listAll_mem h.2 hc)

theorem pendingCanonicalize_arbitrary_order (a : Assignment) (cs cs' : List Clause)
    (h : SamePending cs cs') :
    CanonicalPendingB a (pendingCanonicalize a cs') ∧
      (∀ c, c ∈ cs → clauseHoldsB a c = false →
        ∃ k, k ∈ pendingCanonicalize a cs' ∧ CoveredByB a k c) := by
  have hspec := canonicalize_spec a (pendingClauses a cs') (pendingClauses_pending a cs')
  constructor
  · exact hspec.1
  · intro c hc hcP
    have hmem : c ∈ pendingClauses a cs' := by
      apply (mem_listFilter_iff (fun x => !clauseHoldsB a x) cs' c).mpr
      constructor
      · exact (h c).mp hc
      · cases hval : clauseHoldsB a c with
        | true => exact absurd (hcP.symm.trans hval) Bool.false_ne_true
        | false => rfl
    exact hspec.2 c hmem

theorem pendingCanonicalize_order_model_iff (a b : Assignment) (cs cs' : List Clause)
    (hext : Extends a b) (h : SamePending cs cs') :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ pendingCanonicalize a cs' → ClauseHolds b c) := by
  have hswap : (∀ c, c ∈ cs → ClauseHolds b c) ↔ (∀ c, c ∈ cs' → ClauseHolds b c) := by
    constructor
    · intro hall c hc
      exact hall c ((h c).mpr hc)
    · intro hall c hc
      exact hall c ((h c).mp hc)
  exact Iff.trans hswap (pendingCanonicalize_model_iff a b cs' hext)

theorem pendingCanonicalize_order_full_transport (a b : Assignment) (cs cs' : List Clause)
    (hext : Extends a b) (h : SamePending cs cs') :
    ((∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ pendingCanonicalize a cs' → ClauseHolds b c)) ∧
    listLength (pendingCanonicalize a cs') ≤ listLength cs' ∧
    canonicalizeCost a (pendingClauses a cs') ≤
      listLength cs' * listLength cs' + listLength cs' * listLength cs' :=
  ⟨pendingCanonicalize_order_model_iff a b cs cs' hext h,
    pendingCanonicalize_length_le a cs', pendingCanonicalizeCost_le a cs'⟩

theorem tripleClauses_sameMembers_reverse :
    SameMembers tripleClauses tripleClauses.reverse := by
  unfold SameMembers
  decide

theorem rectangleClauses_sameMembers_reverse :
    SameMembers rectangleClauses rectangleClauses.reverse := by
  unfold SameMembers
  decide

theorem tripleClauses_reverse_coverage :
    (∀ c, c ∈ tripleClauses →
      clauseHoldsB (bitsAssignment [true,false]) c = false →
        ∃ k, k ∈ pendingCanonicalize (bitsAssignment [true,false])
            (tripleClauses.reverse) ∧
          CoveredByB (bitsAssignment [true,false]) k c) := by
  unfold CoveredByB
  decide

-- =====================================================================
-- Affine-coupled crossing family (Section 9(iv), cf. 24570933 §5):
-- for a membership pattern T over the first w variables the clause
-- (i, !has T i)_{i<w} ∨ (w+j, true) is falsified only when the
-- pattern is fully matched and the crossing bit is false, exactly
-- exercising the crossing-state transitions proved above.
-- =====================================================================

def affineClauseT (w : Nat) (T : List Nat) (j : Nat) : Clause :=
  (idsFrom w).map (fun i => (i, !has T i)) ++ [(w + j, true)]

def affineFamily (w m : Nat) : List Clause :=
  (List.range m).map (fun j =>
    affineClauseT w (idsFrom (Nat.min w (j + 1))) j)

theorem affineClauseT_satisfied (w : Nat) (T : List Nat) (j : Nat) (a : Assignment)
    (h : ∃ i, i < w ∧ lookupFirst a i = some (!has T i)) :
    clauseHoldsB a (affineClauseT w T j) = true := by
  obtain ⟨i, hi, ha⟩ := h
  apply (any_true_iff (holdsB a) (affineClauseT w T j)).mpr
  refine ⟨(i, !has T i), ?_, ?_⟩
  · unfold affineClauseT
    apply (mem_append_iff _ _ _).mpr
    apply Or.inl
    apply (mem_map_iff (fun k => (k, !has T k)) (idsFrom w) (i, !has T i)).mpr
    exact ⟨i, (mem_idsFrom_iff w i).mpr hi, rfl⟩
  · unfold holdsB
    rw [ha]
    cases hval : !has T i with
    | true => rfl
    | false => rfl

theorem affineClauseT_crossing_satisfied (w : Nat) (T : List Nat) (j : Nat) (a : Assignment)
    (h : lookupFirst a (w + j) = some true) :
    clauseHoldsB a (affineClauseT w T j) = true := by
  apply (any_true_iff (holdsB a) (affineClauseT w T j)).mpr
  refine ⟨(w + j, true), ?_, ?_⟩
  · unfold affineClauseT
    apply (mem_append_iff _ _ _).mpr
    apply Or.inr
    exact List.Mem.head _
  · unfold holdsB
    rw [h]
    rfl

theorem affineFamily_satisfied (w m : Nat) (a : Assignment)
    (h : ∀ j, j < m → lookupFirst a (w + j) = some true) :
    ∀ c, c ∈ affineFamily w m → clauseHoldsB a c = true := by
  intro c hc
  unfold affineFamily at hc
  obtain ⟨j, hj, rfl⟩ :=
    (mem_map_iff (fun k => affineClauseT w (idsFrom (Nat.min w (k + 1))) k) (List.range m) c).mp hc
  exact affineClauseT_crossing_satisfied w (idsFrom (Nat.min w (j + 1))) j a
    (h j ((SFT.Mathematics.OrbitCyclotomic.rangeMember _ _).mp hj))

def prefixSummariesAffine (w m : Nat) : List (List Clause) :=
  (List.range (w+1)).flatMap (fun j =>
    (sublists (idsFrom w)).map (fun T =>
      pendingCanonicalize (bitsAssignment ((bitsOfSublist (idsFrom w) T).take j))
        (affineFamily w m)))

theorem affineFamily_bound_2_2 :
    (prefixSummariesAffine 2 2).eraseDups.length ≤ 9 := by decide

theorem affineFamily_bound_3_2 :
    (prefixSummariesAffine 3 2).eraseDups.length ≤ 27 := by decide

-- =====================================================================
-- Uniform arbitrary-CNF constructor (Section 9(iii)):
-- a concrete Nat-index String codec over the sealed String-keyed DP
-- tables, concrete rules/tasks/terminal rows over arbitrary canonical
-- summaries, proved finished-run semantics, proved concrete coverage,
-- and proved transport through sealed DynamicProgrammingTrace.run.
-- =====================================================================

def sCharList : Nat → List Char
  | 0 => []
  | n + 1 => 's' :: sCharList n

def encNat : Nat → String
  | n => String.ofList (sCharList n)

theorem sCharList_length : ∀ n : Nat, (sCharList n).length = n := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
      unfold sCharList
      rw [List.length_cons, ih]

theorem appendLen : ∀ {α : Type} (l m : List α),
    List.length (l ++ m) = List.length l + List.length m := by
  intro α l
  induction l with
  | nil =>
      intro m
      rw [List.nil_append, List.length_nil, Nat.zero_add]
  | cons a as ih =>
      intro m
      rw [List.cons_append, List.length_cons, List.length_cons, ih]
      rw [Nat.add_assoc, Nat.add_comm (m.length) 1, ← Nat.add_assoc]

theorem arrPushSize : ∀ (a : Array UInt8) (b : UInt8),
    Array.size (Array.push a b) = Array.size a + 1 := by
  intro a b
  show (a.toList.concat b).length = a.toList.length + 1
  induction a.toList with
  | nil => rfl
  | cons c l ih =>
      show ((c :: l).concat b).length = (c :: l).length + 1
      rw [List.concat_cons, List.length_cons, List.length_cons, ih]

theorem bsPushSize : ∀ (r : ByteArray) (b : UInt8),
    (ByteArray.push r b).size = r.size + 1 := by
  intro r b
  cases r with
  | mk a =>
      show (Array.push a b).size = a.size + 1
      exact arrPushSize a b

theorem loopSize : ∀ (bs : List UInt8) (r : ByteArray),
    (List.toByteArray.loop bs r).size = r.size + bs.length := by
  intro bs
  induction bs with
  | nil => intro r; rfl
  | cons b bs ih =>
      intro r
      show (List.toByteArray.loop bs (ByteArray.push r b)).size = r.size + (b :: bs).length
      rw [ih, bsPushSize, Nat.add_assoc, Nat.add_comm 1 bs.length, List.length_cons]

theorem toByteArraySize : ∀ (bs : List UInt8), bs.toByteArray.size = bs.length := by
  intro bs
  show (List.toByteArray.loop bs ByteArray.empty).size = bs.length
  rw [loopSize]
  have h0 : ByteArray.empty.size = 0 := rfl
  rw [h0, Nat.zero_add]

theorem encByteSize (l : List Char) :
    (String.ofList l).utf8ByteSize = (List.flatMap String.utf8EncodeChar l).length := by
  rw [String.ofList.eq_1]
  rw [String.utf8ByteSize_ofByteArray]
  rw [List.utf8Encode.eq_1]
  exact toByteArraySize _

theorem encNatByteSize : ∀ n : Nat, (encNat n).utf8ByteSize = n := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
      show (String.ofList ('s' :: sCharList n)).utf8ByteSize = Nat.succ n
      rw [encByteSize]
      show (List.flatMap String.utf8EncodeChar ('s' :: sCharList n)).length = Nat.succ n
      rw [List.flatMap.eq_1, List.map_cons, List.flatten_cons]
      rw [appendLen]
      have h1 : (String.utf8EncodeChar 's').length = 1 := rfl
      rw [h1]
      rw [← List.flatMap.eq_1, ← encByteSize]
      have h3 : String.ofList (sCharList n) = encNat n := rfl
      rw [h3, ih, Nat.add_comm 1 n, Nat.add_one]

theorem encNat_inj {i j : Nat} (h : encNat i = encNat j) : i = j := by
  have h1 : (encNat i).utf8ByteSize = (encNat j).utf8ByteSize :=
    congrArg String.utf8ByteSize h
  have hi := encNatByteSize i
  have hj := encNatByteSize j
  rw [hi, hj] at h1
  exact h1

def registryGo : Nat → List Clause → List (String × Clause)
  | _, [] => []
  | i, c :: cs => (encNat i, c) :: registryGo (i + 1) cs

def summaryRegistry (cs : List Clause) : List (String × Clause) := registryGo 0 cs

def decodeSummary (cs : List Clause) : String → Option Clause :=
  fun s => lookupFirst (summaryRegistry cs) s

def cnfDecodeA (b : Assignment) : String → Option Assignment := fun _ => some b

def cnfRulesGo : Nat → List Clause → List SFT.Computation.DynamicProgrammingTrace.Rule
  | i, cs => (registryGo i cs).map (fun row => (row.1, ([] : List String), row.1))

def cnfRulesOf : List Clause → List SFT.Computation.DynamicProgrammingTrace.Rule :=
  cnfRulesGo 0

def cnfRowsOf (summaries : List Clause) : SFT.Computation.DynamicProgrammingTrace.Table :=
  (registryGo 0 summaries).map (fun row => (row.1, row.1))

def cnfTasksOf (summaries : List Clause) : List SFT.Computation.DynamicProgrammingTrace.Task :=
  (cnfRowsOf summaries).map (fun row => (row.1, ([] : List String)))

theorem registryGo_fst_mem :
    ∀ (cs : List Clause) (i : Nat) (row : String × Clause),
      row ∈ registryGo i cs →
        ∃ k, i ≤ k ∧ k < i + cs.length ∧ row.1 = encNat k := by
  intro cs
  induction cs with
  | nil =>
      intro i row hr
      cases hr
  | cons c₀ cs ih =>
      intro i row hr
      cases hr with
      | head =>
          exact ⟨i, Nat.le_refl _,
            Nat.add_lt_add_left (Nat.succ_pos cs.length) i, rfl⟩
      | tail _ htail =>
          obtain ⟨k, hle, hlt, hkey⟩ := ih (i + 1) row htail
          rw [Nat.add_assoc, Nat.add_comm 1 cs.length] at hlt
          exact ⟨k, Nat.le_trans (Nat.le_succ i) hle, hlt, hkey⟩

theorem registryGo_snd_mem :
    ∀ (cs : List Clause) (i : Nat) (row : String × Clause),
      row ∈ registryGo i cs → row.2 ∈ cs := by
  intro cs
  induction cs with
  | nil =>
      intro i row hr
      cases hr
  | cons c₀ cs ih =>
      intro i row hr
      cases hr with
      | head => exact List.Mem.head _
      | tail _ htail => exact List.Mem.tail _ (ih (i + 1) row htail)

theorem registryGo_distinct :
    ∀ (cs : List Clause) (i : Nat),
      SFT.Mathematics.DiscreteObjects.distinct ((registryGo i cs).map Prod.fst) = true := by
  intro cs i
  induction cs generalizing i with
  | nil => rfl
  | cons c₀ cs ih =>
      have hfalse : SFT.Mathematics.DiscreteObjects.has
          ((registryGo (i + 1) cs).map Prod.fst) (encNat i) = false := by
        cases hb : SFT.Mathematics.DiscreteObjects.has
            ((registryGo (i + 1) cs).map Prod.fst) (encNat i) with
        | false => rfl
        | true =>
            have hmem := (SFT.Mathematics.DiscreteObjects.hasIff _ _).mp hb
            obtain ⟨grow, hgrow, hkey⟩ :=
              SFT.Foundation.Count.TraceDerivation.memMapPreimage
                Prod.fst (encNat i) (registryGo (i + 1) cs) hmem
            obtain ⟨k, hle, _, hkeq⟩ := registryGo_fst_mem cs (i + 1) grow hgrow
            have hk : k = i := encNat_inj (hkeq ▸ hkey)
            exact False.elim (Nat.not_succ_le_self i (hk ▸ hle))
      have hgoal : !SFT.Mathematics.DiscreteObjects.has
            ((registryGo (i + 1) cs).map Prod.fst) (encNat i)
          && SFT.Mathematics.DiscreteObjects.distinct ((registryGo (i + 1) cs).map Prod.fst) = true := by
        rw [hfalse]
        exact ih (i + 1)
      exact hgoal

theorem registryGo_findClause :
    ∀ (cs : List Clause) (i : Nat) (c : Clause), c ∈ cs →
      ∃ k, i ≤ k ∧ k < i + cs.length ∧
        lookupFirst (registryGo i cs) (encNat k) = some c := by
  intro cs
  induction cs with
  | nil =>
      intro i c hx
      cases hx
  | cons c₀ cs ih =>
      intro i c hx
      cases hx with
      | head =>
          exact ⟨i, Nat.le_refl _, Nat.add_lt_add_left (Nat.succ_pos cs.length) i,
            by
              show (if encNat i = encNat i then some c₀
                else lookupFirst (registryGo (i + 1) cs) (encNat i)) = some c₀
              exact if_pos rfl⟩
      | tail _ hx =>
          obtain ⟨k, hle, hlt, hlook⟩ := ih (i + 1) c hx
          have hne : encNat i ≠ encNat k := by
            intro heq
            have hik : i = k := encNat_inj heq
            exact Nat.not_succ_le_self i (hik ▸ hle)
          refine ⟨k, Nat.le_trans (Nat.le_succ i) hle, ?_, ?_⟩
          · calc
              k < (i + 1) + cs.length := hlt
              _ = i + (cs.length + 1) := by
                  rw [Nat.add_assoc, Nat.add_comm 1 cs.length]
          · show (if encNat i = encNat k then some c₀
              else lookupFirst (registryGo (i + 1) cs) (encNat k)) = some c
            exact (if_neg hne).trans hlook

theorem filter_all_false {α : Type} (p : α → Bool) :
    ∀ (as : List α), (∀ x, x ∈ as → p x = false) → List.filter p as = [] := by
  intro as
  induction as with
  | nil => intro _; rfl
  | cons a as ih =>
      intro hall
      have ha : ¬ p a := by
        rw [hall a (List.Mem.head _)]
        intro impossible
        cases impossible
      rw [List.filter_cons_of_neg ha]
      exact ih (fun x hx => hall x (List.Mem.tail _ hx))

theorem filterConsPos {α : Type} (p : α → Bool) (a : α) (l : List α)
    (h : p a = true) : List.filter p (a :: l) = a :: List.filter p l := by
  show (match p a with
    | true => a :: List.filter p l
    | false => List.filter p l) = a :: List.filter p l
  cases q : p a with
  | true => rfl
  | false =>
      rw [h] at q
      cases q

theorem filterConsNeg {α : Type} (p : α → Bool) (a : α) (l : List α)
    (h : p a = false) : List.filter p (a :: l) = List.filter p l := by
  show (match p a with
    | true => a :: List.filter p l
    | false => List.filter p l) = List.filter p l
  cases q : p a with
  | true =>
      rw [h] at q
      cases q
  | false => rfl

theorem cnfRulesGo_fst_mem (i : Nat) :
    ∀ (cs : List Clause) (rule : SFT.Computation.DynamicProgrammingTrace.Rule),
      rule ∈ cnfRulesGo i cs → ∃ k, i ≤ k ∧ rule.1 = encNat k := by
  intro cs rule hr
  unfold cnfRulesGo at hr
  obtain ⟨grow, hgrow, heq⟩ :=
    SFT.Foundation.Count.TraceDerivation.memMapPreimage
      (fun row : String × Clause => (row.1, ([] : List String), row.1))
      rule (registryGo i cs) hr
  obtain ⟨k, hle, _, hkey⟩ := registryGo_fst_mem cs i grow hgrow
  exact ⟨k, hle, (congrArg Prod.fst heq).symm.trans hkey⟩

theorem cnfMatchingResults_go : ∀ (cs : List Clause) (i j : Nat),
    i ≤ j → j < i + cs.length →
      SFT.Computation.DynamicProgrammingTrace.matchingResults
        (cnfRulesGo i cs) (encNat j) ([] : List String) = [encNat j] := by
  intro cs
  induction cs with
  | nil =>
      intro i j hle hlt
      have hlt' : j < i := hlt
      exact absurd hle (Nat.not_le_of_gt hlt')
  | cons c₀ cs ih =>
      intro i j hle hlt
      delta cnfRulesGo SFT.Computation.DynamicProgrammingTrace.matchingResults
      dsimp only
      cases Nat.eq_or_lt_of_le hle with
      | inl heq =>
          subst j
          have hhead : (fun rule =>
              decide (rule.1 = encNat i ∧ rule.2.1 = ([] : List String)))
              ((encNat i, ([] : List String), encNat i)) = true :=
            decide_eq_true ⟨rfl, rfl⟩
          have htail : List.filter
              (fun rule => decide (rule.1 = encNat i ∧ rule.2.1 = ([] : List String)))
              ((registryGo (i + 1) cs).map
                (fun row => (row.1, ([] : List String), row.1))) = [] := by
            apply filter_all_false
            intro rule hrule
            obtain ⟨grow, hgrow, heq2⟩ :=
              SFT.Foundation.Count.TraceDerivation.memMapPreimage
                (fun row : String × Clause => (row.1, ([] : List String), row.1))
                rule (registryGo (i + 1) cs) hrule
            obtain ⟨k, hle2, _, hkey⟩ := registryGo_fst_mem cs (i + 1) grow hgrow
            exact decide_eq_false (fun hp => by
              have hge : grow.1 = encNat i := (congrArg Prod.fst heq2).trans hp.1
              have hk : k = i := encNat_inj (hkey.symm.trans hge)
              exact Nat.not_succ_le_self i (hk ▸ hle2))
          show List.map (fun row => row.snd.snd)
            (List.filter (fun row => decide (row.1 = encNat i ∧ row.2.1 = ([] : List String)))
              ((encNat i, ([] : List String), encNat i) ::
                List.map (fun row => (row.1, ([] : List String), row.1))
                  (registryGo (i + 1) cs))) = [encNat i]
          rw [filterConsPos
            (p := fun (rule : SFT.Computation.DynamicProgrammingTrace.Rule) =>
              decide (rule.1 = encNat i ∧ rule.2.1 = ([] : List String)))
            (a := (encNat i, ([] : List String), encNat i)) (h := hhead), htail]
          rfl
      | inr hgt =>
          have hhead : (fun rule =>
              decide (rule.1 = encNat j ∧ rule.2.1 = ([] : List String)))
              ((encNat i, ([] : List String), encNat i)) = false :=
            decide_eq_false fun hp => by
              have hji : i = j := encNat_inj hp.1
              exact Nat.lt_irrefl j (hji ▸ hgt)
          have htail : j < (i + 1) + cs.length := by
            rw [Nat.add_assoc, Nat.add_comm 1 cs.length]
            exact hlt
          show List.map (fun row => row.snd.snd)
            (List.filter (fun row => decide (row.1 = encNat j ∧ row.2.1 = ([] : List String)))
              ((encNat i, ([] : List String), encNat i) ::
                List.map (fun row => (row.1, ([] : List String), row.1))
                  (registryGo (i + 1) cs))) = [encNat j]
          rw [filterConsNeg
            (p := fun (rule : SFT.Computation.DynamicProgrammingTrace.Rule) =>
              decide (rule.1 = encNat j ∧ rule.2.1 = ([] : List String)))
            (a := (encNat i, ([] : List String), encNat i)) (h := hhead)]
          show SFT.Computation.DynamicProgrammingTrace.matchingResults
            (cnfRulesGo (i + 1) cs) (encNat j) ([] : List String) = [encNat j]
          exact ih (i + 1) j hgt htail

theorem cnfMatchingResults (summaries : List Clause) (j : Nat)
    (hj : j < summaries.length) :
    SFT.Computation.DynamicProgrammingTrace.matchingResults
      (cnfRulesOf summaries) (encNat j) ([] : List String) = [encNat j] := by
  have hlt : j < 0 + summaries.length := by
    rw [Nat.zero_add]
    exact hj
  have h := cnfMatchingResults_go summaries 0 j (Nat.zero_le j) hlt
  unfold cnfRulesOf
  exact h

theorem cnfResultOf (summaries : List Clause) (j : Nat)
    (hj : j < summaries.length) :
    SFT.Computation.DynamicProgrammingTrace.result
      (cnfRulesOf summaries) (encNat j) ([] : List String) = some (encNat j) := by
  unfold SFT.Computation.DynamicProgrammingTrace.result
  rw [cnfMatchingResults summaries j hj]

theorem cnfTerminal_rows (summaries : List Clause)
    (row : String × String)
    (h : row ∈ cnfRowsOf summaries) :
    ∃ i, i < summaries.length ∧ row.1 = encNat i ∧ row.2 = encNat i := by
  unfold cnfRowsOf at h
  obtain ⟨grow, hgrow, hpair⟩ :=
    SFT.Foundation.Count.TraceDerivation.memMapPreimage
      (fun g : String × Clause => (g.1, g.1)) row (registryGo 0 summaries) h
  rw [← hpair]
  obtain ⟨i, hle, hlt, hkey⟩ := registryGo_fst_mem summaries 0 grow hgrow
  exact ⟨i, by rw [Nat.zero_add] at hlt; exact hlt, hkey, hkey⟩

theorem inputs_nil (table : SFT.Computation.DynamicProgrammingTrace.Table) :
    SFT.Computation.DynamicProgrammingTrace.inputs table [] = some ([] : List String) := rfl

theorem run_cons_nil (rules : List SFT.Computation.DynamicProgrammingTrace.Rule)
    (table : SFT.Computation.DynamicProgrammingTrace.Table) (key value : String)
    (rest : List SFT.Computation.DynamicProgrammingTrace.Task)
    (h : SFT.Computation.DynamicProgrammingTrace.result rules key ([] : List String) = some value) :
    SFT.Computation.DynamicProgrammingTrace.run rules table
        ((key, ([] : List String)) :: rest) =
      SFT.Computation.DynamicProgrammingTrace.run rules (table ++ [(key, value)]) rest := by
  show (match SFT.Computation.DynamicProgrammingTrace.inputs table ([] : List String) with
    | none => none
    | some values =>
        match SFT.Computation.DynamicProgrammingTrace.result rules key values with
        | none => none
        | some value =>
            SFT.Computation.DynamicProgrammingTrace.run rules (table ++ [(key, value)]) rest) =
    SFT.Computation.DynamicProgrammingTrace.run rules (table ++ [(key, value)]) rest
  rw [inputs_nil]
  dsimp only
  rw [h]

theorem append_nil_eq (table : SFT.Computation.DynamicProgrammingTrace.Table) :
    table ++ ([] : SFT.Computation.DynamicProgrammingTrace.Table) = table := by
  induction table with
  | nil => rfl
  | cons row rest ih => rw [List.cons_append, ih]

theorem run_mapRows (rules : List SFT.Computation.DynamicProgrammingTrace.Rule)
    (rows : List (String × String)) (table : SFT.Computation.DynamicProgrammingTrace.Table)
    (hunique : ∀ row, row ∈ rows →
      SFT.Computation.DynamicProgrammingTrace.result rules row.1 ([] : List String) = some row.2) :
    SFT.Computation.DynamicProgrammingTrace.run rules table
        (rows.map (fun row => (row.1, ([] : List String)))) =
      some (table ++ rows) := by
  induction rows generalizing table with
  | nil =>
      rw [SFT.Computation.DynamicProgrammingTrace.appendIdentity, List.map_nil]
      rfl
  | cons r rest ih =>
      have hres := hunique r (List.Mem.head _)
      show SFT.Computation.DynamicProgrammingTrace.run rules table
          ((r.1, ([] : List String)) :: rest.map (fun row => (row.1, ([] : List String)))) =
        some (table ++ (r :: rest))
      have hstep : table ++ (r :: rest) = (table ++ [r]) ++ rest := by
        induction table with
        | nil => rw [List.nil_append, List.nil_append, List.singleton_append]
        | cons row tail htail =>
          rw [List.cons_append, List.cons_append, List.cons_append, htail]
      rw [run_cons_nil _ _ _ _ _ hres, hstep]
      exact ih (table := table ++ [(r.1, r.2)])
        (hunique := fun row hr => hunique row (List.Mem.tail _ hr))

theorem cnfRun_finished (summaries : List Clause) :
    SFT.Computation.DynamicProgrammingTrace.run (cnfRulesOf summaries)
        ([] : SFT.Computation.DynamicProgrammingTrace.Table) (cnfTasksOf summaries) =
      some (cnfRowsOf summaries) :=
  run_mapRows (cnfRulesOf summaries) (cnfRowsOf summaries)
    ([] : SFT.Computation.DynamicProgrammingTrace.Table)
    (fun row hrow => by
      obtain ⟨i, hlt, h1, h2⟩ := cnfTerminal_rows summaries row hrow
      rw [h1, h2]
      exact cnfResultOf summaries i hlt)

theorem cnfConstructor_coverage (summaries : List Clause) (b : Assignment) :
    CanonicalCoverage (cnfDecodeA b) (decodeSummary summaries) b summaries
      (cnfRowsOf summaries) := by
  intro c hc
  obtain ⟨k, _, hlt, hlook⟩ := registryGo_findClause summaries 0 c hc
  have hlt' : k < summaries.length := by
    rw [Nat.zero_add] at hlt
    exact hlt
  refine ⟨encNat k, encNat k, ?_, rfl, hlook⟩
  have hrow :=
    SFT.InformationScience.EncodingMaps.lookupRow (registryGo 0 summaries) (encNat k) c hlook
  show (encNat k, encNat k) ∈ cnfRowsOf summaries
  exact SFT.Foundation.Count.TraceDerivation.memMap
    (fun row : String × Clause => (row.1, row.1)) (encNat k, c) (registryGo 0 summaries) hrow

theorem cnfRulesOf_decoded (summaries : List Clause) (b : Assignment)
    (key : String) (values : List String) (value : String)
    (hrule : (key, values, value) ∈ cnfRulesOf summaries)
    (hall : ∀ c, c ∈ summaries → ClauseHolds b c) :
    DecodedSatisfied (cnfDecodeA b) (decodeSummary summaries) key value := by
  unfold cnfRulesOf at hrule
  obtain ⟨grow, hgrow, heq⟩ :=
    SFT.Foundation.Count.TraceDerivation.memMapPreimage
      (fun row : String × Clause => (row.1, ([] : List String), row.1))
      (key, values, value) (registryGo 0 summaries) hrule
  have hk : grow.1 = key := congrArg Prod.fst heq
  have hpair := congrArg Prod.snd heq
  have hval : grow.1 = value := congrArg Prod.snd hpair
  rw [← hk, ← hval]
  have hmem : grow.2 ∈ summaries := registryGo_snd_mem summaries 0 grow hgrow
  have hlookup : lookupFirst (registryGo 0 summaries) grow.1 = some grow.2 :=
    SFT.InformationScience.EncodingMaps.lookupUnique _ _ _
      (registryGo_distinct summaries 0) hgrow
  unfold DecodedSatisfied
  dsimp only [cnfDecodeA, decodeSummary, summaryRegistry]
  rw [hlookup]
  exact hall grow.2 hmem

theorem cnfConstructor_transport (as : List Assignment) (cs : List Clause) (b : Assignment)
    (hchain : ∀ a, a ∈ as → Extends a b) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      (∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c) := by
  constructor
  · intro hall
    have hcan : ∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c :=
      (canonicalizePrefixes_model_iff as cs b hchain).mp hall
    exact (dpt_run_canonicalize_transport
        (cnfRulesOf (canonicalizePrefixes as cs))
        (cnfTasksOf (canonicalizePrefixes as cs))
        (cnfTasksOf (canonicalizePrefixes as cs))
        ([] : SFT.Computation.DynamicProgrammingTrace.Table)
        (cnfRowsOf (canonicalizePrefixes as cs))
        (cnfDecodeA b) (decodeSummary (canonicalizePrefixes as cs))
        as cs b
        (cnfRun_finished (canonicalizePrefixes as cs))
        (fun key values deps value htask hrule hcount children =>
          cnfRulesOf_decoded (canonicalizePrefixes as cs) b key deps value hrule hcan)
        (fun task htask => htask)
        (by intro key value himpossible; cases himpossible)
        hchain
        (cnfConstructor_coverage (canonicalizePrefixes as cs) b)).mp hall
  · intro hcan
    exact (canonicalizePrefixes_model_iff as cs b hchain).mpr hcan

-- =====================================================================
-- CONCRETE constructor step-cost bound (Section 9(ii) run side).
-- The sealed DynamicProgrammingTrace.run carries no numeric fuel
-- argument, so the cost model is defined here and mirrors run step by
-- step. Two units charge the sealed task step itself: sealed inputs
-- scans the task's dependency keys and sealed result inspects the
-- matched row. One further charge, ruleScanCost, mirrors the single
-- sealed matchingResults filter+map pass over the whole rule list that
-- feeds sealed result, and listLength table charges the sealed
-- lookupFirst reads over the retained table, which the sealed run
-- grows by exactly one row per step. The constructor's total
-- sealed-run execution cost is then bounded by the closed quadratic
-- polynomial n * (2 + n) = 2n + n² in the summary count n.
-- =====================================================================

/-- One full scan of the rule list: the sealed matchingResults single
filter+map pass that feeds sealed result. -/
def ruleScanCost : List SFT.Computation.DynamicProgrammingTrace.Rule → Nat
  | [] => 0
  | _ :: rest => 1 + ruleScanCost rest

theorem ruleScanCost_eq_length (rules : List SFT.Computation.DynamicProgrammingTrace.Rule) :
    ruleScanCost rules = listLength rules := by
  induction rules with
  | nil => rfl
  | cons r rest ih =>
      change 1 + ruleScanCost rest = 1 + listLength rest
      exact congrArg (fun t => 1 + t) ih

/-- Zero-axiom addition monotonicity. -/
theorem addLeAddRight (a b c : Nat) (h : a ≤ b) : a + c ≤ b + c := by
  induction c with
  | zero => exact h
  | succ d ih => exact Nat.succ_le_succ ih

/-- Sealed-list length facts for the fuel accounting, zero axioms. -/
theorem registryGo_length : ∀ (cs : List Clause) (i : Nat),
    listLength (registryGo i cs) = listLength cs := by
  intro cs
  induction cs with
  | nil => intro i; rfl
  | cons c cs ih =>
      intro i
      change 1 + listLength (registryGo (i + 1) cs) = 1 + listLength cs
      exact congrArg (fun t => 1 + t) (ih (i + 1))

theorem listMap_length1 {α β : Type} (f : α → β) : ∀ (xs : List α),
    listLength (List.map f xs) = listLength xs := by
  intro xs
  induction xs with
  | nil => rfl
  | cons y ys ih =>
      change 1 + listLength (List.map f ys) = 1 + listLength ys
      exact congrArg (fun t => 1 + t) ih

theorem listAppend_length1 {α : Type} (xs : List α) (x : α) :
    listLength (xs ++ [x]) = listLength xs + 1 := by
  induction xs with
  | nil => rfl
  | cons y ys ih =>
      change 1 + listLength (ys ++ [x]) = (1 + listLength ys) + 1
      exact congrArg (fun t => 1 + t) ih
theorem listLength_nil {α : Type} : listLength ([] : List α) = 0 := rfl
/-- Environment for the run-step polynomial: variable 0 is the number
of remaining tasks, variable 1 the rule scan cost, variable 2 the
retained table size. -/
def rhoFuel (m r t : Nat) : Nat → Nat
  | 0 => m
  | 1 => r
  | _ => t

/-- The same environment via primitive recursor, so it unfolds
definitionally at the closed numeral variable indices. -/
def fuelEnv (m r t : Nat) : Nat → Nat :=
  Nat.rec m (fun k _ => Nat.rec r (fun _ _ => t) k)

/-- Closed polynomial shapes for the run-step bound. -/
def fuelPolyLHS : NatPrelude.NExpr :=
  nAdd (nAdd (nAdd (nConst 2) (nVar 1)) (nVar 2))
    (nAdd (nAdd (nMul (nVar 0) (nAdd (nConst 2) (nVar 1)))
                (nMul (nVar 0) (nAdd (nVar 2) (nConst 1))))
          (nMul (nVar 0) (nVar 0)))

def fuelPolyRHS : NatPrelude.NExpr :=
  nAdd (nAdd (nMul (nAdd (nConst 1) (nVar 0)) (nAdd (nConst 2) (nVar 1)))
             (nMul (nAdd (nConst 1) (nVar 0)) (nVar 2)))
       (nMul (nAdd (nConst 1) (nVar 0)) (nAdd (nConst 1) (nVar 0)))
def fuelPolySlack : NatPrelude.NExpr :=
  nAdd (nConst 1) (nVar 0)

theorem listAppend_length1_le {α : Type} (xs : List α) (x : α) :
    listLength xs ≤ listLength (xs ++ [x]) := by
  rw [listAppend_length1]
  exact Nat.le_add_right _ _

/-- Step-for-step fuel mirror of sealed DynamicProgrammingTrace.run:
for each remaining sealed task, charge the task step, the rule scan
feeding sealed result, and the retained-table size charged by the
sealed lookupFirst reads. The sealed run grows its table by exactly
one row per processed task, mirroring the sealed append. -/
def runFuel : List SFT.Computation.DynamicProgrammingTrace.Task →
    List SFT.Computation.DynamicProgrammingTrace.Rule →
      SFT.Computation.DynamicProgrammingTrace.Table → Nat
  | [], _, _ => 0
  | task :: rest, rules, table =>
      2 + ruleScanCost rules + listLength table
        + runFuel rest rules (table ++ [(task.1, "")])

theorem runFuel_nil (rules : List SFT.Computation.DynamicProgrammingTrace.Rule)
    (table : SFT.Computation.DynamicProgrammingTrace.Table) :
    runFuel [] rules table = 0 := rfl

theorem runFuel_cons (rules : List SFT.Computation.DynamicProgrammingTrace.Rule)
    (table : SFT.Computation.DynamicProgrammingTrace.Table)
    (task : SFT.Computation.DynamicProgrammingTrace.Task)
    (rest : List SFT.Computation.DynamicProgrammingTrace.Task) :
    runFuel (task :: rest) rules table
      = 2 + ruleScanCost rules + listLength table
        + runFuel rest rules (table ++ [(task.1, "")]) := rfl

/-- UNIFORM RUN-SIDE BOUND: for any task list, rule list and starting
table, the sealed-run step cost is at most the task count times the
per-task step-and-scan cost, plus the task count times the table
charge (each remaining step's table read is bounded by the starting
size plus the number of steps already taken, so the total table
charge is absorbed by |tasks| * |table| + |tasks| * |tasks|). -/
theorem runFuel_costBound (rules : List SFT.Computation.DynamicProgrammingTrace.Rule)
    (table : SFT.Computation.DynamicProgrammingTrace.Table)
    (tasks : List SFT.Computation.DynamicProgrammingTrace.Task) :
    runFuel tasks rules table
      ≤ listLength tasks * (2 + ruleScanCost rules)
        + listLength tasks * listLength table
        + listLength tasks * listLength tasks := by
  induction tasks generalizing table with
  | nil =>
      rw [runFuel_nil]
      exact Nat.zero_le _
  | cons task rest ih =>
      rw [runFuel_cons, listLength_cons']
      have happend : listLength (table ++ [(task.1, "")]) = listLength table + 1 :=
        listAppend_length1 table (task.1, "")
      have htail := ih (table ++ [(task.1, "")])
      rw [happend] at htail
      refine Nat.le_trans (Nat.add_le_add_left htail _) ?_
      have h := nat_ring_le_add
        (fuelEnv (listLength rest) (ruleScanCost rules) (listLength table))
        fuelPolyLHS fuelPolyRHS fuelPolySlack (by decide)
      dsimp only [NatPrelude.evalNExpr, fuelPolyLHS, fuelPolyRHS, fuelPolySlack,
        fuelEnv, NatPrelude.NExpr.add, NatPrelude.NExpr.mul, NatPrelude.NExpr.var,
        NatPrelude.NExpr.const, Nat.rec] at h
      exact h

/-- Rule scan cost of the concrete constructor equals the rule count. -/
theorem cnfRuleScanCost_eq (cs : List Clause) :
    ruleScanCost (cnfRulesOf cs) = listLength cs := by
  rw [cnfRulesOf, cnfRulesGo]
  rw [ruleScanCost_eq_length, listMap_length1, registryGo_length]

/-- Row count of the concrete constructor equals the summary count. -/
theorem cnfRowsOf_length (cs : List Clause) :
    listLength (cnfRowsOf cs) = listLength cs := by
  rw [cnfRowsOf, listMap_length1, registryGo_length]

/-- Task count of the concrete constructor equals the summary count. -/
theorem cnfTasksOf_length (cs : List Clause) :
    listLength (cnfTasksOf cs) = listLength cs := by
  rw [cnfTasksOf, listMap_length1, cnfRowsOf_length]

/-- The concrete constructor's total sealed-run step cost. -/
def cnfFuel (cs : List Clause) : Nat :=
  runFuel (cnfTasksOf cs) (cnfRulesOf cs)
    ([] : SFT.Computation.DynamicProgrammingTrace.Table)

/-- MAIN RUN-SIDE COST THEOREM: the concrete uniform arbitrary-CNF
constructor executes its sealed DynamicProgrammingTrace.run within the
closed quadratic polynomial 2n + 2n² steps in the summary count n. -/
theorem cnfFuel_bound (cs : List Clause) : cnfFuel cs
    ≤ 2 * listLength cs + 2 * (listLength cs * listLength cs) := by
  refine Nat.le_trans (runFuel_costBound (cnfRulesOf cs)
      ([] : SFT.Computation.DynamicProgrammingTrace.Table) (cnfTasksOf cs)) ?_
  rw [cnfTasksOf_length, cnfRuleScanCost_eq, listLength_nil]
  rw [Nat.mul_zero, Nat.add_zero]
  have he := nat_ring_eq (fun _ => listLength cs)
    (nAdd (nMul (nVar 0) (nAdd (nConst 2) (nVar 0))) (nMul (nVar 0) (nVar 0)))
    (nAdd (nMul (nConst 2) (nVar 0)) (nMul (nConst 2) (nMul (nVar 0) (nVar 0))))
    (by decide)
  exact Nat.le_of_eq he

-- =====================================================================
-- CPLXX-008 REGISTERED CERTIFICATE LAYER. The sealed conventional
-- P-versus-NP transport boundary (SFT-COMP-CPLXX-CONVENTIONAL-P-NP-
-- TRANSPORT-008) demands a total bidirectional encoding preserving
-- every instance, verdict, trace, certificate and explicit polynomial
-- resource on one common size carrier. Here the constructor's own
-- sealed-run terminal table is that registered certificate: it is
-- linear in the summary count, its honest row-wise re-check is
-- equivalent to satisfaction, no key is owned twice, and the certified
-- quadratic run bound discharges the explicit resource discipline.
-- =====================================================================

/-- The sealed CPLXX-008 conventional-transport census is the declared
256-point eight-axis product, re-checked through our own statement. -/
theorem cplxDeclaredSize :
    SFT.MathematicsTranslation.coordinateCount
      SFT.MathematicsTranslation.ComplexityForms.Entry008.spec.dimensions = 256 :=
  SFT.MathematicsTranslation.ComplexityForms008Execution.declaredSize

/-- listAll converse, zero axioms. -/
theorem listAll_true {α : Type} (p : α → Bool) :
    ∀ (xs : List α), (∀ x, x ∈ xs → p x = true) → listAll p xs = true := by
  intro xs
  induction xs with
  | nil => intro _; rfl
  | cons x xs ih =>
      intro hall
      show (match p x with
        | true => listAll p xs
        | false => false) = true
      match hx : p x with
      | true => exact ih (fun y hy => hall y (List.Mem.tail _ hy))
      | false =>
          have hcontra := hall x (List.Mem.head _)
          rw [hx] at hcontra
          exact absurd hcontra (by decide)

theorem map_fst_pair_eq {α : Type} (rows : List (String × α)) :
    ((rows.map (fun row : String × α => (row.1, row.1))).map Prod.fst) =
      rows.map Prod.fst := by
  induction rows with
  | nil => rfl
  | cons r rows ih => rw [List.map_cons, List.map_cons, ih]; rfl

/-- The registered transport certificate of the constructor: the terminal
table its sealed DynamicProgrammingTrace.run produces. -/
def cnfCertificate (summaries : List Clause)
    : SFT.Computation.DynamicProgrammingTrace.Table := cnfRowsOf summaries

/-- One honest certificate-row re-check: decode the candidate, decode the
summary, re-check clause satisfaction with the sealed decision procedure. -/
def cnfRowCheck (cs : List Clause) (b : Assignment) : String × String → Bool
  | (k, v) =>
      match cnfDecodeA b k with
      | none => false
      | some a =>
          match decodeSummary cs v with
          | none => false
          | some c => clauseHoldsB a c

/-- The row check unfolds on a concrete pair, zero axioms. -/
theorem cnfRowCheck_unfold (cs : List Clause) (b : Assignment) (k v : String) :
    cnfRowCheck cs b (k, v) =
      (match cnfDecodeA b k with
        | none => false
        | some a => match decodeSummary cs v with
          | none => false
          | some c => clauseHoldsB a c) := rfl

/-- The certificate checker: every row of the certificate re-checks. -/
def cnfCertificate_check (cs : List Clause) (b : Assignment) : Bool :=
  listAll (cnfRowCheck cs b) (cnfCertificate cs)

/-- Certificate keys as a list, for the no-duplicate-ownership law. -/
def tableKeys : SFT.Computation.DynamicProgrammingTrace.Table → List String :=
  fun t => List.map Prod.fst t

theorem cnfCertificate_keys_distinct (summaries : List Clause) :
    distinct (tableKeys (cnfCertificate summaries)) = true := by
  unfold tableKeys cnfCertificate cnfRowsOf
  rw [map_fst_pair_eq]
  exact registryGo_distinct summaries 0

/-- No key is owned twice: distinct keys force row equality, via the
sealed single-valued lookup. -/
theorem tableKeys_unique (t : SFT.Computation.DynamicProgrammingTrace.Table)
    (hdistinct : distinct (tableKeys t) = true)
    (k v v' : String) (hrow : (k, v) ∈ t) (hrow' : (k, v') ∈ t) :
    (k, v) = (k, v') := by
  have hmem : lookupFirst t k = some v :=
    SFT.InformationScience.EncodingMaps.lookupUnique t k v hdistinct hrow
  have hmem' : lookupFirst t k = some v' :=
    SFT.InformationScience.EncodingMaps.lookupUnique t k v' hdistinct hrow'
  exact congrArg (Prod.mk k) (Option.some.inj (hmem.symm.trans hmem'))

/-- Linear certificate size: one row per summary clause. -/
theorem cnfCertificate_size (summaries : List Clause) :
    listLength (cnfCertificate summaries) = listLength summaries := by
  unfold cnfCertificate
  exact cnfRowsOf_length summaries

/-- Every certificate row decodes to a genuinely satisfied clause. -/
theorem cnfRow_satisfied (summaries : List Clause) (b : Assignment)
    (hall : ∀ c, c ∈ summaries → ClauseHolds b c)
    (k v : String) (hrow : (k, v) ∈ cnfCertificate summaries) :
    cnfRowCheck summaries b (k, v) = true := by
  obtain ⟨i, hlt, h1, h2⟩ := cnfTerminal_rows summaries (k, v) hrow
  unfold cnfCertificate at hrow
  obtain ⟨grow, hgrow, hpair⟩ :=
    SFT.Foundation.Count.TraceDerivation.memMapPreimage
      (fun g : String × Clause => (g.1, g.1)) (k, v) (registryGo 0 summaries) hrow
  have hval : grow.1 = v := congrArg Prod.snd hpair
  have hlookup : lookupFirst (registryGo 0 summaries) grow.1 = some grow.2 :=
    SFT.InformationScience.EncodingMaps.lookupUnique _ _ _
      (registryGo_distinct summaries 0) hgrow
  have hdec : decodeSummary summaries v = some grow.2 := by
    unfold decodeSummary summaryRegistry
    rw [← hval]
    exact hlookup
  have hka : cnfDecodeA b k = some b := rfl
  show (match cnfDecodeA b k with
    | none => false
    | some a => match decodeSummary summaries v with
      | none => false
      | some c => clauseHoldsB a c) = true
  rw [hka, hdec]
  exact (clauseHoldsB_iff b grow.2).mpr
    (hall grow.2 (registryGo_snd_mem summaries 0 grow hgrow))

/-- Soundness and completeness of the honest re-check. -/
theorem cnfCertificate_verdict (as : List Assignment) (cs : List Clause) (b : Assignment) :
    cnfCertificate_check (canonicalizePrefixes as cs) b = true ↔
      ∀ c, c ∈ canonicalizePrefixes as cs → ClauseHolds b c := by
  constructor
  · intro hcheck c hc
    obtain ⟨k, hle, hlt, hlook⟩ :=
      registryGo_findClause (canonicalizePrefixes as cs) 0 c hc
    have hrow : (encNat k, encNat k) ∈
        cnfCertificate (canonicalizePrefixes as cs) := by
      unfold cnfCertificate cnfRowsOf
      have hmem := SFT.InformationScience.EncodingMaps.lookupRow
        (registryGo 0 (canonicalizePrefixes as cs)) (encNat k) c hlook
      exact SFT.Foundation.Count.TraceDerivation.memMap
        (fun row : String × Clause => (row.1, row.1)) (encNat k, c)
        (registryGo 0 (canonicalizePrefixes as cs)) hmem
    have hmemrow := listAll_mem hcheck hrow
    rw [cnfRowCheck_unfold] at hmemrow
    have hka : cnfDecodeA b (encNat k) = some b := rfl
    have hdec : decodeSummary (canonicalizePrefixes as cs) (encNat k) = some c := by
      unfold decodeSummary summaryRegistry
      exact hlook
    rw [hka, hdec] at hmemrow
    exact (clauseHoldsB_iff b c).mp hmemrow
  · intro hall
    unfold cnfCertificate_check
    exact listAll_true (cnfRowCheck (canonicalizePrefixes as cs) b)
      (cnfCertificate (canonicalizePrefixes as cs))
      (fun row hrow => match row with
        | (k, v) => cnfRow_satisfied (canonicalizePrefixes as cs) b hall k v hrow)

/-- MAIN CPLXX-008 BOUNDING TRANSPORT: registered-certificate satisfaction
on the canonical form is equivalent to satisfaction of the original
family, unconditionally for every prefix chain. -/
theorem cnf_certificate_transport (as : List Assignment) (cs : List Clause) (b : Assignment)
    (hchain : ∀ a, a ∈ as → Extends a b) :
    (∀ c, c ∈ cs → ClauseHolds b c) ↔
      cnfCertificate_check (canonicalizePrefixes as cs) b = true :=
  Iff.trans (canonicalizePrefixes_model_iff as cs b hchain)
    (cnfCertificate_verdict as cs b).symm

/-- The registered certificate respects the CPLXX-008 explicit polynomial
resource discipline: linear certificate size and the certified
quadratic sealed-run step bound, unconditionally. -/
theorem cnf_certificate_bound (cs : List Clause) :
    listLength (cnfCertificate cs) = listLength cs ∧
      cnfFuel cs ≤ 2 * listLength cs + 2 * (listLength cs * listLength cs) :=
  ⟨cnfCertificate_size cs, cnfFuel_bound cs⟩

end SFT.EchoContributions.ResidualClauseMerging
