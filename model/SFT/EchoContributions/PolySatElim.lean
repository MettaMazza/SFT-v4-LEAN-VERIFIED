import SFT.EchoContributions.ResidualClauseMerging
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.NatPrelude

namespace SFT.EchoContributions.PolySatElim
open SFT.InformationScience.EncodingMaps SFT.Mathematics.DiscreteObjects
  SFT.EchoContributions.ResidualClauseMerging

/-- Structural boolean equality on naturals: the kernel's `==` gets stuck
when the tested variable is a head-position variable, so the decider carries
its own definitional recursion. -/
def Nat.eqB : Nat → Nat → Bool
  | 0, 0 => true
  | 0, _ + 1 => false
  | _ + 1, 0 => false
  | a + 1, b + 1 => Nat.eqB a b

theorem Nat.eqBSelf : ∀ (v : Nat), Nat.eqB v v = true
  | 0 => rfl
  | k + 1 => Nat.eqBSelf k

theorem Nat.eqBNe : ∀ (v w : Nat), ¬(v = w) → Nat.eqB v w = false
  | 0, 0, hne => absurd rfl hne
  | 0, w + 1, hne => rfl
  | v + 1, 0, hne => rfl
  | v + 1, w + 1, hne => Nat.eqBNe v w (fun hc => hne (congrArg Nat.succ hc))

theorem Nat.eqBEq : ∀ (a b : Nat), Nat.eqB a b = true → a = b
  | 0, 0, h => rfl
  | 0, b + 1, h => absurd h (by intro hh; cases hh)
  | a + 1, 0, h => absurd h (by intro hh; cases hh)
  | a + 1, b + 1, h => congrArg Nat.succ (Nat.eqBEq a b h)

theorem Nat.eqBFalseNe : ∀ (v w : Nat), Nat.eqB v w = false → ¬(v = w)
  | 0, 0, h => absurd h (by intro hh; cases hh)
  | 0, w + 1, h => by intro hh; cases hh
  | v + 1, 0, h => by intro hh; cases hh
  | v + 1, w + 1, h => fun hc => Nat.eqBFalseNe v w h (Nat.succ.inj hc)

theorem boolNotBoth (b : Bool) (h1 : b = true) (h2 : b = false) : False := by
  rw [h1] at h2
  exact absurd h2 (by decide)

theorem notBTrue {b : Bool} : (!b) = true ↔ b = false := by
  cases b with
  | true => decide
  | false => decide

theorem boolEqFalseOfNeTrue (b : Bool) (h : ¬(b = true)) : b = false := by
  cases b with
  | true => exact absurd rfl h
  | false => rfl

/-- Dropping every literal of one variable from a clause. -/
def dropLit (v : Nat) (c : Clause) : Clause :=
  listFilter (fun l => !Nat.eqB l.1 v) c

theorem mem_dropLit (v : Nat) (c : Clause) (lit : Literal) :
    lit ∈ dropLit v c ↔ lit ∈ c ∧ ¬(lit.1 = v) := by
  constructor
  · intro h
    unfold dropLit at h
    obtain ⟨h1, h2⟩ :=
      (mem_listFilter_iff (fun l => !Nat.eqB l.1 v) c lit).mp h
    exact ⟨h1, Nat.eqBFalseNe lit.1 v ((notBTrue).mp h2)⟩
  · intro h
    unfold dropLit
    exact (mem_listFilter_iff (fun l => !Nat.eqB l.1 v) c lit).mpr
      ⟨h.1, (notBTrue).mpr (Nat.eqBNe lit.1 v h.2)⟩

/-- Assignment restriction: drop every commitment to one variable. -/
def restrictA (v : Nat) (a : Assignment) : Assignment :=
  listFilter (fun l => !Nat.eqB l.1 v) a

theorem lookupFirst_restrictA_ne :
    ∀ (a : Assignment) (u v : Nat), ¬(u = v) →
      lookupFirst (restrictA v a) u = lookupFirst a u := by
  intro a u v hne
  induction a with
  | nil => rfl
  | cons l rest ih =>
      unfold restrictA at ih ⊢
      match hlv : Nat.eqB l.1 v, hlu : Nat.eqB l.1 u with
      | true, true =>
          have hu : u = l.1 := (Nat.eqBEq l.1 u hlu).symm
          have hv : l.1 = v := Nat.eqBEq l.1 v hlv
          exact absurd (hu.trans hv) hne
      | true, false =>
          have hnc : ¬((!Nat.eqB l.1 v) = true) := by
            intro hc
            rw [hlv] at hc
            exact absurd hc (by decide)
          have hnu : ¬(l.1 = u) := Nat.eqBFalseNe l.1 u hlu
          rw [listFilter, if_neg hnc, lookupFirst.eq_2, if_neg hnu]
          exact ih
      | false, true =>
          have hp : (!Nat.eqB l.1 v) = true := by rw [hlv]; exact rfl
          have huc : l.1 = u := Nat.eqBEq l.1 u hlu
          rw [listFilter, if_pos hp, lookupFirst.eq_2, if_pos huc]
          rw [lookupFirst.eq_2, if_pos huc]
      | false, false =>
          have hp : (!Nat.eqB l.1 v) = true := by rw [hlv]; exact rfl
          have hnu : ¬(l.1 = u) := Nat.eqBFalseNe l.1 u hlu
          rw [listFilter, if_pos hp, lookupFirst.eq_2, if_neg hnu]
          rw [lookupFirst.eq_2, if_neg hnu]
          exact ih

theorem lookupFirst_restrictA_none :
    ∀ (a : Assignment) (v : Nat), lookupFirst (restrictA v a) v = none := by
  intro a v
  induction a with
  | nil => rfl
  | cons l rest ih =>
      unfold restrictA at ih ⊢
      match hlv : Nat.eqB l.1 v with
      | true =>
          have hnc : ¬((!Nat.eqB l.1 v) = true) := by
            intro hc
            rw [hlv] at hc
            exact absurd hc (by decide)
          rw [listFilter, if_neg hnc]
          exact ih
      | false =>
          have hp : (!Nat.eqB l.1 v) = true := by rw [hlv]; exact rfl
          have hnv : ¬(l.1 = v) := Nat.eqBFalseNe l.1 v hlv
          rw [listFilter, if_pos hp, lookupFirst.eq_2, if_neg hnv]
          exact ih

theorem lookupFirst_append_some : ∀ (a xs : Assignment) (v : Nat) (w : Bool),
    lookupFirst a v = some w → lookupFirst (a ++ xs) v = some w := by
  intro a
  induction a with
  | nil => intro xs v w h; cases h
  | cons l rest ih =>
      intro xs v w h
      rw [List.cons_append]
      rw [lookupFirst.eq_2] at h ⊢
      by_cases hcase : l.1 = v
      · rw [if_pos hcase] at h ⊢
        exact h
      · rw [if_neg hcase] at h ⊢
        exact ih xs v w h

theorem lookupFirst_append_none : ∀ (a xs : Assignment) (v : Nat),
    lookupFirst a v = none → lookupFirst (a ++ xs) v = lookupFirst xs v := by
  intro a
  induction a with
  | nil => intro xs v h; rfl
  | cons l rest ih =>
      intro xs v h
      rw [List.cons_append]
      rw [lookupFirst.eq_2] at h ⊢
      by_cases hcase : l.1 = v
      · rw [if_pos hcase] at h
        cases h
      · rw [if_neg hcase] at h
        rw [if_neg hcase]
        exact ih xs v h

theorem lookupFirst_append_val (a : Assignment) (v : Nat) (val : Bool)
    (h : lookupFirst a v = none) :
    lookupFirst (a ++ [(v, val)]) v = some val :=
  Eq.trans (lookupFirst_append_none a [(v, val)] v h) <| by
    rw [lookupFirst.eq_2]
    exact if_pos rfl

theorem clauseHolds_append (a xs : Assignment) (c : Clause) :
    ClauseHolds a c → ClauseHolds (a ++ xs) c := by
  intro h
  obtain ⟨lit, hlit, w, hlook, heq⟩ := h
  exact ⟨lit, hlit, w, lookupFirst_append_some a xs lit.1 w hlook, heq⟩

theorem clauseHolds_nil (a : Assignment) : ¬ ClauseHolds a [] := by
  intro h
  obtain ⟨lit, hlit, _, _, _⟩ := h
  exact absurd hlit (by intro hh; cases hh)

/-- Satisfaction of a whole clause list. -/
def satAll (a : Assignment) (cs : List Clause) : Prop :=
  ∀ c, c ∈ cs → ClauseHolds a c

/-- Branch restriction, structural: drop clauses already containing
`(v, val)` and remove every literal on `v` from the others. -/
def branchGo (v : Nat) (val : Bool) : List Clause → List Clause
  | [] => []
  | c :: rest =>
      match has c (v, val) with
      | true => branchGo v val rest
      | false => dropLit v c :: branchGo v val rest

def branchFormula (v : Nat) (val : Bool) (cs : List Clause) : List Clause :=
  branchGo v val cs

theorem mem_branchGo_iff (v : Nat) (val : Bool) :
    ∀ (cs : List Clause) (c' : Clause),
      c' ∈ branchGo v val cs ↔
        ∃ c, c ∈ cs ∧ has c (v, val) = false ∧ dropLit v c = c' := by
  intro cs
  induction cs with
  | nil =>
      intro c'
      constructor
      · intro h
        cases h
      · intro hx
        obtain ⟨c, hc, _, _⟩ := hx
        cases hc
  | cons y ys ih =>
      intro c'
      constructor
      · intro h
        unfold branchGo at h
        match hh : has y (v, val) with
        | true =>
            rw [hh] at h
            obtain ⟨c, hc, hhas, heq⟩ := (ih c').mp h
            exact ⟨c, List.Mem.tail _ hc, hhas, heq⟩
        | false =>
            rw [hh] at h
            cases h with
            | head => exact ⟨y, List.Mem.head _, hh, rfl⟩
            | tail _ hrest =>
                obtain ⟨c, hc, hhas, heq⟩ := (ih c').mp hrest
                exact ⟨c, List.Mem.tail _ hc, hhas, heq⟩
      · intro hx
        unfold branchGo
        obtain ⟨c, hc, hhas, heq⟩ := hx
        match hh : has y (v, val) with
        | true =>
            cases hc with
            | head => exact (boolNotBoth (has y (v, val)) hh hhas).elim
            | tail _ hc' => exact (ih c').mpr ⟨c, hc', hhas, heq⟩
        | false =>
            cases hc with
            | head =>
                rw [← heq]
                exact List.Mem.head _
            | tail _ hc' =>
                exact List.Mem.tail _ ((ih c').mpr ⟨c, hc', hhas, heq⟩)

theorem branchFormula_some (v : Nat) (val : Bool) (cs : List Clause) (c' : Clause)
    (h : c' ∈ branchFormula v val cs) :
    ∃ c, c ∈ cs ∧ has c (v, val) = false ∧ dropLit v c = c' :=
  (mem_branchGo_iff v val cs c').mp h

theorem branchFormula_noV (v : Nat) (val : Bool) (cs : List Clause) (c' : Clause)
    (h : c' ∈ branchFormula v val cs) (lit : Literal) (hmem : lit ∈ c') :
    ¬(lit.1 = v) := by
  obtain ⟨c, hc, hhas, heq⟩ := branchFormula_some v val cs c' h
  rw [← heq] at hmem
  exact ((mem_dropLit v c lit).mp hmem).2

theorem satAll_restrictA_noV (v : Nat) (cs : List Clause) (a : Assignment)
    (hall : ∀ c lit, has c lit = true → c ∈ cs → ¬(lit.1 = v))
    (h : satAll a cs) : satAll (restrictA v a) cs := by
  intro c hc
  obtain ⟨lit, hlit, w, hlook, heq⟩ := h c hc
  exact ⟨lit, hlit, w,
    Eq.trans (lookupFirst_restrictA_ne a lit.1 v (hall c lit hlit hc)) hlook, heq⟩

/-- Branch soundness: an assignment whose `v`-answer agrees with `val` (or
commits nothing) survives the branch restriction. -/
theorem branchSound (v : Nat) (val : Bool) (cs : List Clause) (a : Assignment)
    (h : satAll a cs)
    (ha : lookupFirst a v = some val ∨ lookupFirst a v = none) :
    satAll a (branchFormula v val cs) := by
  intro c' hc'
  obtain ⟨c, hc, hhas, heq⟩ := branchFormula_some v val cs c' hc'
  rw [← heq]
  obtain ⟨lit, hlit, w, hlook, heq2⟩ := h c hc
  match hv : lookupFirst a v with
  | none =>
      have hne : ¬(lit.1 = v) := by
        intro hs
        rw [hs] at hlook
        rw [hv] at hlook
        exact absurd hlook (by intro hx; cases hx)
      exact ⟨lit, (hasIff (dropLit v c) lit).mpr
        ((mem_dropLit v c lit).mpr ⟨(hasIff c lit).mp hlit, hne⟩),
        w, hlook, heq2⟩
  | some u =>
      have huval : u = val := by
        cases ha with
        | inr hn =>
            exact absurd (hn.symm.trans hv) (by intro hx; cases hx)
        | inl h1 => exact Option.some.inj (hv.symm.trans h1)
      have hne : ¬(lit.1 = v) := by
        cases lit with
        | mk f s =>
            intro hs
            rw [hs] at hlook
            have hwu : w = u := Option.some.inj (hlook.symm.trans hv)
            have hf : f = v := hs
            have hsnd : s = val := by
              show (f, s).snd = val
              exact Eq.trans heq2.symm (Eq.trans hwu huval)
            have hpair : (f, s) = (v, val) := by rw [hf, hsnd]
            rw [hpair] at hlit
            exact boolNotBoth (has c (v, val)) hlit hhas
      exact ⟨lit, (hasIff (dropLit v c) lit).mpr
        ((mem_dropLit v c lit).mpr ⟨(hasIff c lit).mp hlit, hne⟩),
        w, hlook, heq2⟩

/-- Branch extension: an assignment not committing `v` that satisfies the
branch restriction extends with `v := val` to satisfy the original list. -/
theorem branchExtend (v : Nat) (val : Bool) (cs : List Clause) (a : Assignment)
    (hnone : lookupFirst a v = none) (h : satAll a (branchFormula v val cs)) :
    satAll (a ++ [(v, val)]) cs := by
  intro c hc
  match hh : has c (v, val) with
  | true =>
      exact ⟨(v, val), hh, val, lookupFirst_append_val a v val hnone, rfl⟩
  | false =>
      have hmem : dropLit v c ∈ branchFormula v val cs := by
        unfold branchFormula
        exact (mem_branchGo_iff v val cs (dropLit v c)).mpr ⟨c, hc, hh, rfl⟩
      obtain ⟨lit, hlit, w, hlook, heq⟩ := h _ hmem
      obtain ⟨hmemc, hnev⟩ := (mem_dropLit v c lit).mp
        ((hasIff (dropLit v c) lit).mp hlit)
      exact ⟨lit, (hasIff c lit).mpr hmemc, w,
        lookupFirst_append_some a [(v, val)] lit.1 w hlook, heq⟩

/-- MAIN SPLIT LEMMA: satisfiability of an arbitrary clause list is
equivalent to the disjunction of satisfiability of its two branch
restrictions. -/
theorem branchSplit (v : Nat) (cs : List Clause) :
    (∃ a, satAll a cs) ↔
      (∃ a, satAll a (branchFormula v true cs)) ∨
        (∃ a, satAll a (branchFormula v false cs)) := by
  constructor
  · intro hex
    obtain ⟨a, ha⟩ := hex
    match hv : lookupFirst a v with
    | none =>
        exact Or.inl ⟨a, branchSound v true cs a ha (Or.inr hv)⟩
    | some u =>
        match hu : u with
        | true =>
            exact Or.inl ⟨a, branchSound v true cs a ha
              (Or.inl (show lookupFirst a v = some true from hv))⟩
        | false =>
            exact Or.inr ⟨a, branchSound v false cs a ha
              (Or.inl (show lookupFirst a v = some false from hv))⟩
  · intro h
    cases h with
    | inl hex =>
        obtain ⟨a, ha⟩ := hex
        have ha0 : satAll (restrictA v a) (branchFormula v true cs) :=
          satAll_restrictA_noV v (branchFormula v true cs) a
            (fun c lit hhas hc =>
              branchFormula_noV v true cs c hc lit ((hasIff c lit).mp hhas)) ha
        exact ⟨restrictA v a ++ [(v, true)],
          branchExtend v true cs (restrictA v a)
            (lookupFirst_restrictA_none a v) ha0⟩
    | inr hex =>
        obtain ⟨a, ha⟩ := hex
        have ha0 : satAll (restrictA v a) (branchFormula v false cs) :=
          satAll_restrictA_noV v (branchFormula v false cs) a
            (fun c lit hhas hc =>
              branchFormula_noV v false cs c hc lit ((hasIff c lit).mp hhas)) ha
        exact ⟨restrictA v a ++ [(v, false)],
          branchExtend v false cs (restrictA v a)
            (lookupFirst_restrictA_none a v) ha0⟩

-- =====================================================================
-- Resolution-elimination decider: definitions.
-- =====================================================================

/-- Concatenate all clauses into one literal pool. -/
def catLits : List Clause → List Literal
  | [] => []
  | c :: rest => c ++ catLits rest

/-- Variables occurring in a clause list, in pool order with repeats;
repeats are harmless because a round on an already eliminated variable acts
trivially, and the round count stays linear in the literal pool. -/
def varList (cs : List Clause) : List Nat := List.map Prod.fst (catLits cs)

/-- Join of a list of lists produced by a function. -/
def joinB {α β : Type} (f : α → List β) : List α → List β
  | [] => []
  | x :: xs => f x ++ joinB f xs

/-- Clause contains no literal on `v`. -/
def noVLits (v : Nat) (c : Clause) : Bool :=
  !listAny (fun l => Nat.eqB l.1 v) c

/-- All non-tautological positive/negative resolvents of `v` in `cs`: the
outer clause carries `(v,true)` and no `(v,false)`, the inner clause carries
`(v,false)` and no `(v,true)`. Dropping tautological pairs is exactly what
keeps Davis–Putnam residual elimination satisfiability-preserving. -/
def resolvents (v : Nat) (cs : List Clause) : List Clause :=
  joinB (fun c =>
    if has c (v, true) = true && has c (v, false) = false then
      List.map (fun d => dropLit v c ++ dropLit v d)
        (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
    else []) cs

/-- One Davis–Putnam elimination round for variable `v`. -/
def elimVar (v : Nat) (cs : List Clause) : List Clause :=
  listFilter (noVLits v) cs ++ resolvents v cs

/-- Eliminate all variables of an order list, left to right. -/
def elimAll : List Nat → List Clause → List Clause
  | [], cs => cs
  | v :: rest, cs => elimAll rest (elimVar v cs)

/-- Empty-clause test. -/
def emptyClauseB (c : Clause) : Bool :=
  match c with
  | [] => true
  | _ :: _ => false

/-- The polynomial-time arbitrary-CNF SAT decider candidate: eliminate every
occurring variable by resolution; answer satisfiable exactly when no empty
clause was produced. Takes ONLY the clause list `cs`. -/
def polyDecide (cs : List Clause) : Bool :=
  !listAny emptyClauseB (elimAll (varList cs) cs)

theorem elimAll_nil (cs : List Clause) : elimAll [] cs = cs := rfl

theorem polyDecide_nil : polyDecide [] = true := by
  unfold polyDecide varList catLits elimAll listAny
  exact (notBTrue (b := false)).mpr rfl

-- =====================================================================
-- Slice 2: correctness layer for the Davis–Putnam variable-elimination
-- decider. Every case split is a structural boolean match or a sealed
-- zero-axiom specification; nothing here uses propext, Quot.sound or
-- Classical.choice.
-- =====================================================================

/-- Boolean conjunction decomposition. -/
theorem andBTrue {a b : Bool} (h : a && b = true) : a = true ∧ b = true := by
  cases a with
  | true =>
      cases b with
      | true => exact ⟨rfl, rfl⟩
      | false => exact absurd h (by decide)
  | false => cases h

theorem andBBoth (a b : Bool) (ha : a = true) (hb : b = true) : a && b = true := by
  cases a with
  | true =>
      cases b with
      | true => rfl
      | false => exact absurd hb (by intro hh; cases hh)
  | false => exact absurd ha (by intro hh; cases hh)

theorem eqBTrueOf (a b : Nat) (h : a = b) : Nat.eqB a b = true := by
  cases h
  exact Nat.eqBSelf a

/-- Boolean literal-holds test matching `ClauseHolds`. -/
def satLitB (a : Assignment) (l : Literal) : Bool :=
  match lookupFirst a l.1 with
  | none => false
  | some b => b == l.2

theorem satLitB_iff (a : Assignment) (l : Literal) :
    satLitB a l = true ↔ ∃ w, lookupFirst a l.1 = some w ∧ w = l.2 := by
  unfold satLitB
  constructor
  · intro h
    match hw : lookupFirst a l.1 with
    | none =>
        rw [hw] at h
        cases h
    | some b =>
        rw [hw] at h
        exact ⟨b, rfl, (boolBeq_iff b l.2).mp h⟩
  · intro hex
    obtain ⟨w, hlook, hw2⟩ := hex
    match hw : lookupFirst a l.1 with
    | none => exact absurd (hw.symm.trans hlook) (by intro hx; cases hx)
    | some b =>
        exact (boolBeq_iff b l.2).mpr
          (Eq.trans (Option.some.inj (hw.symm.trans hlook)) hw2)

/-- Structural append-membership injections, zero-axiom replacements for the
forbidden core `List.mem_append`. -/
theorem memAppendInl {α : Type} : ∀ (xs : List α) (a : α) (ys : List α),
    a ∈ xs → a ∈ xs ++ ys := by
  intro xs
  induction xs with
  | nil => intro a ys h; cases h
  | cons x rest ih =>
      intro a ys h
      cases h with
      | head => exact List.Mem.head _
      | tail _ ht => exact List.Mem.tail _ (ih a ys ht)

theorem memAppendInr {α : Type} : ∀ (xs : List α) (ys : List α) (a : α),
    a ∈ ys → a ∈ xs ++ ys := by
  intro xs
  induction xs with
  | nil => intro ys a h; exact h
  | cons x rest ih =>
      intro ys a h
      exact List.Mem.tail _ (ih ys a h)

theorem memAppendOr {α : Type} : ∀ (xs : List α) (ys : List α) (a : α),
    a ∈ xs ++ ys → a ∈ xs ∨ a ∈ ys := by
  intro xs
  induction xs with
  | nil => intro ys a h; exact Or.inr h
  | cons x rest ih =>
      intro ys a h
      cases h with
      | head => exact Or.inl (List.Mem.head _)
      | tail _ ht =>
          cases ih ys a ht with
          | inl hr => exact Or.inl (List.Mem.tail _ hr)
          | inr hy => exact Or.inr hy

/-- Structural map-membership, zero-axiom replacement for the forbidden core
`List.mem_map`. -/
theorem memMapFrom {α β : Type} (f : α → β) :
    ∀ (l : List α) (b : β), b ∈ List.map f l → ∃ a, a ∈ l ∧ f a = b := by
  intro l
  induction l with
  | nil => intro b h; cases h
  | cons x xs ih =>
      intro b h
      cases h with
      | head => exact ⟨x, List.Mem.head _, rfl⟩
      | tail _ ht =>
          obtain ⟨a, ha, hfa⟩ := ih b ht
          exact ⟨a, List.Mem.tail _ ha, hfa⟩

theorem memMapInto {α β : Type} (f : α → β) :
    ∀ (l : List α) (a : α), a ∈ l → f a ∈ List.map f l := by
  intro l
  induction l with
  | nil => intro a h; cases h
  | cons x xs ih =>
      intro a h
      cases h with
      | head => exact List.Mem.head _
      | tail _ ht => exact List.Mem.tail _ (ih a ht)

/-- Boolean clause test. -/
def holdsB (a : Assignment) (c : Clause) : Bool :=
  listAny (fun l => satLitB a l) c

theorem holdsB_iff (a : Assignment) (c : Clause) :
    holdsB a c = true ↔ ClauseHolds a c := by
  unfold holdsB
  constructor
  · intro h
    obtain ⟨l, hl, hlt⟩ := (any_true_iff (fun l => satLitB a l) c).mp h
    obtain ⟨w, hlook, hw2⟩ := (satLitB_iff a l).mp hlt
    exact ⟨l, (hasIff c l).mpr hl, w, hlook, hw2⟩
  · intro h
    obtain ⟨l, hl, w, hlook, heq⟩ := h
    exact (any_true_iff (fun l => satLitB a l) c).mpr
      ⟨l, (hasIff c l).mp hl, (satLitB_iff a l).mpr ⟨w, hlook, heq⟩⟩

/-- Boolean satisfaction test for a clause list. -/
def satB (a : Assignment) (cs : List Clause) : Bool :=
  !listAny (fun c => !holdsB a c) cs

theorem satB_iff (a : Assignment) (cs : List Clause) :
    satB a cs = true ↔ satAll a cs := by
  unfold satB
  constructor
  · intro h c hc
    match hb : holdsB a c with
    | true => exact (holdsB_iff a c).mp hb
    | false =>
        have hcb : !holdsB a c = true := (notBTrue (b := holdsB a c)).mpr hb
        have hla : listAny (fun c => !holdsB a c) cs = true :=
          (any_true_iff (fun c => !holdsB a c) cs).mpr ⟨c, hc, hcb⟩
        rw [hla] at h
        exact absurd h (by decide)
  · intro hall
    refine (notBTrue (b := listAny (fun c => !holdsB a c) cs)).mpr ?_
    by_cases hx : (listAny (fun c => !holdsB a c) cs) = true
    · obtain ⟨c, hc, hp⟩ := (any_true_iff (fun c => !holdsB a c) cs).mp hx
      exact False.elim (boolNotBoth (holdsB a c)
        ((holdsB_iff a c).mpr (hall c hc))
        ((notBTrue (b := holdsB a c)).mp hp))
    · exact boolEqFalseOfNeTrue (listAny (fun c => !holdsB a c) cs) hx

/-- If a clause carries neither polarity of `v`, none of its literals is on `v`. -/
theorem litNeOf (v : Nat) (c : Clause) (hnt : has c (v, true) = false)
    (hnf : has c (v, false) = false) : ∀ l ∈ c, ¬(l.1 = v) := by
  intro l hl hv
  match hl2 : l.2 with
  | true =>
      have hpair : l = (v, true) := by
        cases l with
        | mk f s =>
            have hf : f = v := hv
            have hs : s = true := hl2
            rw [hf, hs]
      rw [hpair] at hl
      exact boolNotBoth (has c (v, true)) ((hasIff c (v, true)).mpr hl) hnt
  | false =>
      have hpair : l = (v, false) := by
        cases l with
        | mk f s =>
            have hf : f = v := hv
            have hs : s = false := hl2
            rw [hf, hs]
      rw [hpair] at hl
      exact boolNotBoth (has c (v, false)) ((hasIff c (v, false)).mpr hl) hnf

/-- If every literal of `c` avoids `v`, then `noVLits v c = true`. -/
theorem noVLits_false (v : Nat) (c : Clause) (hall : ∀ l ∈ c, ¬(l.1 = v)) :
    noVLits v c = true := by
  unfold noVLits
  refine (notBTrue (b := listAny (fun l => Nat.eqB l.1 v) c)).mpr ?_
  by_cases hx : (listAny (fun l => Nat.eqB l.1 v) c) = true
  · obtain ⟨l, hl, he⟩ := (any_true_iff (fun l => Nat.eqB l.1 v) c).mp hx
    exact False.elim (absurd (Nat.eqBEq l.1 v he) (hall l hl))
  · exact boolEqFalseOfNeTrue (listAny (fun l => Nat.eqB l.1 v) c) hx

theorem noVLits_elim (v : Nat) (c : Clause) (h : noVLits v c = true)
    (l : Literal) (hl : l ∈ c) : ¬(l.1 = v) := by
  unfold noVLits at h
  have h2 : listAny (fun l => Nat.eqB l.1 v) c = false :=
    (notBTrue (b := listAny (fun l => Nat.eqB l.1 v) c)).mp h
  intro he
  exact absurd ((any_true_iff (fun l => Nat.eqB l.1 v) c).mpr
    ⟨l, hl, eqBTrueOf l.1 v he⟩)
    (fun hb => boolNotBoth (listAny (fun l => Nat.eqB l.1 v) c) hb h2)

theorem lookupFirst_single (u v : Nat) (val : Bool) (hne : ¬(u = v)) :
    lookupFirst [(v, val)] u = none := by
  rw [lookupFirst.eq_2]
  exact if_neg (fun hc => hne hc.symm)

/-- Extending an assignment by `v := val` does not disturb lookups of `u ≠ v`. -/
theorem lookupFirst_extend_eq (a : Assignment) (v u : Nat) (val : Bool)
    (hne : ¬(u = v)) :
    lookupFirst (a ++ [(v, val)]) u = lookupFirst a u := by
  match ha : lookupFirst a u with
  | some w => exact lookupFirst_append_some a [(v, val)] u w ha
  | none =>
      exact Eq.trans (lookupFirst_append_none a [(v, val)] u ha)
        (lookupFirst_single u v val hne)

/-- Membership specification for the resolvent join, generalized over the
joined tail so the induction sees the same literal pool `cs` throughout. -/
theorem joinB_spec (v : Nat) (cs : List Clause) :
    ∀ (tail : List Clause) (r : Clause),
      r ∈ joinB (fun c =>
          if has c (v, true) = true && has c (v, false) = false then
            List.map (fun d => dropLit v c ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
          else []) tail →
        ∃ K C, K ∈ tail ∧ C ∈ cs ∧ has K (v, true) = true ∧ has K (v, false) = false ∧
          has C (v, false) = true ∧ has C (v, true) = false ∧
          r = dropLit v K ++ dropLit v C := by
  intro tail
  induction tail with
  | nil => intro r hr; cases hr
  | cons y ys ih =>
      intro r hr
      have hrec : joinB (fun c =>
          if has c (v, true) = true && has c (v, false) = false then
            List.map (fun d => dropLit v c ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
          else []) (y :: ys) =
          (if has y (v, true) = true && has y (v, false) = false then
            List.map (fun d => dropLit v y ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
          else []) ++ joinB (fun c =>
          if has c (v, true) = true && has c (v, false) = false then
            List.map (fun d => dropLit v c ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
          else []) ys := rfl
      rw [hrec] at hr
      cases (memAppendOr _ _ r hr) with
      | inl h =>
          match hg : has y (v, true) = true && has y (v, false) = false with
          | true =>
              obtain ⟨g1, g2⟩ := andBTrue hg
              rw [hg] at h
              have hmem : r ∈ List.map (fun d => dropLit v y ++ dropLit v d)
                  (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs) := h
              obtain ⟨d, hd, hmap⟩ :=
                memMapFrom (fun d => dropLit v y ++ dropLit v d)
                  (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs) r hmem
              obtain ⟨hd1, hdf⟩ :=
                (mem_listFilter_iff (fun d => has d (v, false) = true && has d (v, true) = false) cs d).mp hd
              obtain ⟨f1, f2⟩ := andBTrue hdf
              exact ⟨y, d, List.Mem.head _, hd1, g1,
                (notBTrue (b := has y (v, false))).mp g2, f1,
                (notBTrue (b := has d (v, true))).mp f2,
                Eq.symm (show dropLit v y ++ dropLit v d = r from hmap)⟩
          | false =>
              rw [hg] at h
              exact absurd h (by intro hh; cases hh)
      | inr h =>
          obtain ⟨K, C, hK, hC, g1, g2, g3, g4, heq⟩ := ih r h
          exact ⟨K, C, List.Mem.tail _ hK, hC, g1, g2, g3, g4, heq⟩

/-- Every resolvent of `cs` arises from a non-tautological positive/negative
pair of clauses of `cs`. -/
theorem mem_resolvents (v : Nat) (cs : List Clause) (r : Clause)
    (hr : r ∈ resolvents v cs) :
    ∃ K C, K ∈ cs ∧ C ∈ cs ∧ has K (v, true) = true ∧ has K (v, false) = false ∧
      has C (v, false) = true ∧ has C (v, true) = false ∧
      r = dropLit v K ++ dropLit v C :=
  joinB_spec v cs cs r hr

/-- Every non-tautological positive/negative pair contributes its residual
union to the resolvent join. -/
theorem joinB_in (v : Nat) (cs : List Clause) :
    ∀ (tail : List Clause) (K C : Clause), K ∈ tail → C ∈ cs →
      has K (v, true) = true → has K (v, false) = false →
      has C (v, false) = true → has C (v, true) = false →
      dropLit v K ++ dropLit v C ∈ joinB (fun c =>
          if has c (v, true) = true && has c (v, false) = false then
            List.map (fun d => dropLit v c ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
          else []) tail := by
  intro tail
  induction tail with
  | nil => intro K C hK _ _ _ _ _; cases hK
  | cons y ys ih =>
      intro K C hK hC g1 g2 g3 g4
      have hrec : joinB (fun c =>
          if has c (v, true) = true && has c (v, false) = false then
            List.map (fun d => dropLit v c ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
          else []) (y :: ys) =
          (if has y (v, true) = true && has y (v, false) = false then
            List.map (fun d => dropLit v y ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
          else []) ++ joinB (fun c =>
          if has c (v, true) = true && has c (v, false) = false then
            List.map (fun d => dropLit v c ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
          else []) ys := rfl
      cases hK with
      | head =>
          have hcond : (has y (v, true) = true && has y (v, false) = false) = true := by
            cases hA : has y (v, true) with
            | false => exact absurd g1 (by rw [hA]; decide)
            | true =>
                cases hB : has y (v, false) with
                | true => exact absurd g2 (by rw [hB]; decide)
                | false => decide
          have hcond2 : (has C (v, false) = true && has C (v, true) = false) = true := by
            cases hC1 : has C (v, false) with
            | false => exact absurd g3 (by rw [hC1]; decide)
            | true =>
                cases hC2 : has C (v, true) with
                | true => exact absurd g4 (by rw [hC2]; decide)
                | false => decide
          rw [hrec, hcond]
          exact memAppendInl
            (List.map (fun d => dropLit v y ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs))
            (dropLit v y ++ dropLit v C)
            (joinB (fun c =>
              if has c (v, true) = true && has c (v, false) = false then
                List.map (fun d => dropLit v c ++ dropLit v d)
                  (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
              else []) ys)
            (memMapInto (fun d => dropLit v y ++ dropLit v d)
              (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs) C
              ((mem_listFilter_iff
                (fun d => has d (v, false) = true && has d (v, true) = false) cs C).mpr
                ⟨hC, hcond2⟩))
      | tail _ ht =>
          rw [hrec]
          exact memAppendInr
            (if has y (v, true) = true && has y (v, false) = false then
              List.map (fun d => dropLit v y ++ dropLit v d)
                (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
            else [])
            (joinB (fun c =>
              if has c (v, true) = true && has c (v, false) = false then
                List.map (fun d => dropLit v c ++ dropLit v d)
                  (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
              else []) ys)
            (dropLit v K ++ dropLit v C)
            (ih K C ht hC g1 g2 g3 g4)

theorem in_resolvents (v : Nat) (cs : List Clause) (K C : Clause)
    (hK : K ∈ cs) (hC : C ∈ cs) (g1 : has K (v, true) = true)
    (g2 : has K (v, false) = false) (g3 : has C (v, false) = true)
    (g4 : has C (v, true) = false) :
    dropLit v K ++ dropLit v C ∈ resolvents v cs :=
  joinB_in v cs cs K C hK hC g1 g2 g3 g4

/-- Every literal of a kept clause lies in the original literal pool. -/
theorem mem_catLits : ∀ (cs : List Clause) (c : Clause), c ∈ cs →
    ∀ (l : Literal), l ∈ c → l ∈ catLits cs := by
  intro cs
  induction cs with
  | nil => intro c hc l hl; cases hc
  | cons y ys ih =>
      intro c hc l hl
      unfold catLits
      cases hc with
      | head => exact memAppendInl y l (catLits ys) hl
      | tail _ ht => exact memAppendInr y (catLits ys) l (ih c ht l hl)

theorem catLits_spec : ∀ (cs : List Clause) (l : Literal),
    l ∈ catLits cs ↔ ∃ c, c ∈ cs ∧ l ∈ c := by
  intro cs
  induction cs with
  | nil =>
      intro l
      constructor
      · intro h
        cases h
      · intro hex
        obtain ⟨c, hc, _⟩ := hex
        cases hc
  | cons y ys ih =>
      intro l
      unfold catLits
      constructor
      · intro h
        cases (memAppendOr y (catLits ys) l h) with
        | inl h1 => exact ⟨y, List.Mem.head _, h1⟩
        | inr h2 =>
            obtain ⟨c, hc, hl⟩ := (ih l).mp h2
            exact ⟨c, List.Mem.tail _ hc, hl⟩
      · intro hex
        obtain ⟨c, hc, hl⟩ := hex
        cases hc with
        | head => exact memAppendInl y l (catLits ys) hl
        | tail _ ht => exact memAppendInr y (catLits ys) l ((ih l).mpr ⟨c, ht, hl⟩)

/-- No clause produced by one elimination round carries a literal on `v`. -/
theorem noV_elimVar (v : Nat) (cs : List Clause) (r : Clause)
    (hr : r ∈ elimVar v cs) (l : Literal) (hl : l ∈ r) : ¬(l.1 = v) := by
  have hr2 : r ∈ listFilter (noVLits v) cs ++ resolvents v cs := hr
  cases (memAppendOr (listFilter (noVLits v) cs) (resolvents v cs) r hr2) with
  | inl h1 =>
      obtain ⟨_, hnvb⟩ := (mem_listFilter_iff (noVLits v) cs r).mp h1
      exact noVLits_elim v r hnvb l hl
  | inr h2 =>
      obtain ⟨K, C, _, _, _, _, _, _, heq⟩ := mem_resolvents v cs r h2
      rw [heq] at hl
      cases (memAppendOr (dropLit v K) (dropLit v C) l hl) with
      | inl hleft => exact ((mem_dropLit v K l).mp hleft).2
      | inr hright => exact ((mem_dropLit v C l).mp hright).2

/-- One elimination round introduces no literals outside the pool of `cs`. -/
theorem lits_elimVar_subset (v : Nat) (cs : List Clause) (r : Clause)
    (hr : r ∈ elimVar v cs) (l : Literal) (hl : l ∈ r) : l ∈ catLits cs := by
  have hr2 : r ∈ listFilter (noVLits v) cs ++ resolvents v cs := hr
  cases (memAppendOr (listFilter (noVLits v) cs) (resolvents v cs) r hr2) with
  | inl h1 =>
      obtain ⟨hrc, _⟩ := (mem_listFilter_iff (noVLits v) cs r).mp h1
      exact mem_catLits cs r hrc l hl
  | inr h2 =>
      obtain ⟨K, C, hK, hC, _, _, _, _, heq⟩ := mem_resolvents v cs r h2
      rw [heq] at hl
      cases (memAppendOr (dropLit v K) (dropLit v C) l hl) with
      | inl hleft =>
          exact mem_catLits cs K hK l ((mem_dropLit v K l).mp hleft).1
      | inr hright =>
          exact mem_catLits cs C hC l ((mem_dropLit v C l).mp hright).1

/-- SOUNDNESS of one round in the forward direction: any satisfying
assignment of `cs` satisfies `elimVar v cs`. -/
theorem elimSound (v : Nat) (cs : List Clause) (a : Assignment)
    (h : satAll a cs) : satAll a (elimVar v cs) := by
  intro r hr
  have hr2 : r ∈ listFilter (noVLits v) cs ++ resolvents v cs := hr
  cases (memAppendOr (listFilter (noVLits v) cs) (resolvents v cs) r hr2) with
  | inl h1 =>
      obtain ⟨hrc, _⟩ := (mem_listFilter_iff (noVLits v) cs r).mp h1
      exact h r hrc
  | inr h2 =>
      obtain ⟨K, C, hK, hC, g1, g2, g3, g4, heq⟩ := mem_resolvents v cs r h2
      obtain ⟨l, hl, w, hlook, heq2⟩ := h K hK
      match hv : Nat.eqB l.1 v with
      | false =>
          have hmem : l ∈ dropLit v K :=
            (mem_dropLit v K l).mpr ⟨(hasIff K l).mp hl, Nat.eqBFalseNe l.1 v hv⟩
          have hhas : has (dropLit v K ++ dropLit v C) l = true :=
            (hasIff (dropLit v K ++ dropLit v C) l).mpr
              (memAppendInl (dropLit v K) l (dropLit v C) hmem)
          exact ⟨l, by rw [heq]; exact hhas, w, hlook, heq2⟩
      | true =>
          match hls : l.2 with
          | false =>
              have hpair : l = (v, false) := by
                cases l with
                | mk f s =>
                    have hf : f = v := Nat.eqBEq f v hv
                    have hs : s = false := hls
                    rw [hf, hs]
              rw [hpair] at hl
              exact absurd hl (fun hkt => boolNotBoth (has K (v, false)) hkt g2)
          | true =>
              obtain ⟨m, hm, u, hmlook, hm2⟩ := h C hC
              match hmu : Nat.eqB m.1 v with
              | false =>
                  have hmem : m ∈ dropLit v C :=
                    (mem_dropLit v C m).mpr ⟨(hasIff C m).mp hm, Nat.eqBFalseNe m.1 v hmu⟩
                  have hhas : has (dropLit v K ++ dropLit v C) m = true :=
                    (hasIff (dropLit v K ++ dropLit v C) m).mpr
                      (memAppendInr (dropLit v K) (dropLit v C) m hmem)
                  exact ⟨m, by rw [heq]; exact hhas, u, hmlook, hm2⟩
              | true =>
                  match hms : m.2 with
                  | true =>
                      have hpair : m = (v, true) := by
                        cases m with
                        | mk f s =>
                            have hf : f = v := Nat.eqBEq f v hmu
                            have hs : s = true := hms
                            rw [hf, hs]
                      rw [hpair] at hm
                      exact absurd hm (fun hct => boolNotBoth (has C (v, true)) hct g4)
                  | false =>
                      have mpair : m = (v, false) := by
                        cases m with
                        | mk f s =>
                            have hf : f = v := Nat.eqBEq f v hmu
                            have hs : s = false := hms
                            rw [hf, hs]
                      have hpair : l = (v, true) := by
                        cases l with
                        | mk f s =>
                            have hf : f = v := Nat.eqBEq f v hv
                            have hs : s = true := hls
                            rw [hf, hs]
                      rw [mpair] at hmlook
                      rw [hpair] at hlook heq2
                      have hwtrue : w = true := heq2
                      rw [hwtrue] at hlook
                      have hfal : lookupFirst a v = some false :=
                        Eq.trans hmlook (congrArg Option.some (Eq.trans hm2 hms))
                      exact absurd (Eq.trans hlook.symm hfal) (by decide)

/-- COMPLETENESS of one round: if `a0` (with `v` uncommitted) satisfies
`elimVar v cs`, some extension of `a0` satisfies `cs`. -/
theorem elimComplete (v : Nat) (cs : List Clause) (a0 : Assignment)
    (hnone : lookupFirst a0 v = none) (h : satAll a0 (elimVar v cs)) :
    ∃ a, satAll a cs := by
  match htry : satB (a0 ++ [(v, true)]) cs with
  | true => exact ⟨a0 ++ [(v, true)], (satB_iff _ _).mp htry⟩
  | false =>
      unfold satB at htry
      match hla : listAny (fun c => !holdsB (a0 ++ [(v, true)]) c) cs with
      | false =>
          rw [hla] at htry
          exact absurd htry (by decide)
      | true =>
          obtain ⟨C, hC, hp⟩ :=
            (any_true_iff (fun c => !holdsB (a0 ++ [(v, true)]) c) cs).mp hla
          have hCfalse : holdsB (a0 ++ [(v, true)]) C = false :=
            (notBTrue (b := holdsB (a0 ++ [(v, true)]) C)).mp hp
          have hnf : ¬ ClauseHolds (a0 ++ [(v, true)]) C :=
            fun hc => absurd ((holdsB_iff (a0 ++ [(v, true)]) C).mpr hc)
              (fun hbt => boolNotBoth (holdsB (a0 ++ [(v, true)]) C) hbt hCfalse)
          have hCpos : has C (v, false) = true := by
            match hx : has C (v, false) with
            | false =>
                match hy : has C (v, true) with
                | true =>
                    exact absurd (⟨(v, true), hy, true,
                      lookupFirst_append_val a0 v true hnone, rfl⟩
                      : ClauseHolds (a0 ++ [(v, true)]) C) hnf
                | false =>
                    have hnv : ∀ l ∈ C, ¬(l.1 = v) := litNeOf v C hy hx
                    have hmemC : C ∈ elimVar v cs :=
                      memAppendInl (listFilter (noVLits v) cs) C (resolvents v cs)
                        ((mem_listFilter_iff (noVLits v) cs C).mpr
                          ⟨hC, noVLits_false v C hnv⟩)
                    obtain ⟨l, hl, w, hlook, heq⟩ := h C hmemC
                    exact absurd
                      (⟨l, hl, w,
                        (lookupFirst_extend_eq a0 v l.1 true
                          (hnv l ((hasIff C l).mp hl))).trans hlook, heq⟩
                        : ClauseHolds (a0 ++ [(v, true)]) C) hnf
            | true => rfl
          have hCnt : has C (v, true) = false := by
            match hx : has C (v, true) with
            | false => rfl
            | true =>
                exact absurd (⟨(v, true), hx, true,
                  lookupFirst_append_val a0 v true hnone, rfl⟩
                  : ClauseHolds (a0 ++ [(v, true)]) C) hnf
          refine ⟨a0 ++ [(v, false)], ?_⟩
          intro K hK
          match hk1 : has K (v, false) with
          | true =>
              exact ⟨(v, false), hk1, false,
                lookupFirst_append_val a0 v false hnone, rfl⟩
          | false =>
              match hk2 : has K (v, true) with
              | false =>
                  have hnv := litNeOf v K hk2 hk1
                  have hmemK : K ∈ elimVar v cs :=
                    memAppendInl (listFilter (noVLits v) cs) K (resolvents v cs)
                      ((mem_listFilter_iff (noVLits v) cs K).mpr
                        ⟨hK, noVLits_false v K hnv⟩)
                  obtain ⟨l, hl, w, hlook, heq⟩ := h K hmemK
                  exact ⟨l, hl, w,
                    (lookupFirst_extend_eq a0 v l.1 false
                      (hnv l ((hasIff K l).mp hl))).trans hlook, heq⟩
              | true =>
                  obtain ⟨l, hl, w, hlook, heq⟩ :=
                    h (dropLit v K ++ dropLit v C)
                      (memAppendInr (listFilter (noVLits v) cs) (resolvents v cs)
                        (dropLit v K ++ dropLit v C)
                        (in_resolvents v cs K C hK hC hk2 hk1 hCpos hCnt))
                  cases (memAppendOr (dropLit v K) (dropLit v C) l
                    ((hasIff (dropLit v K ++ dropLit v C) l).mp hl)) with
                  | inl hleft =>
                      exact ⟨l, (hasIff K l).mpr ((mem_dropLit v K l).mp hleft).1, w,
                        (lookupFirst_extend_eq a0 v l.1 false
                          ((mem_dropLit v K l).mp hleft).2).trans hlook, heq⟩
                  | inr hright =>
                      exact absurd
                        (⟨l, (hasIff C l).mpr ((mem_dropLit v C l).mp hright).1, w,
                          (lookupFirst_extend_eq a0 v l.1 true
                            ((mem_dropLit v C l).mp hright).2).trans hlook,
                          heq⟩ : ClauseHolds (a0 ++ [(v, true)]) C) hnf

/-- One Davis–Putnam round preserves satisfiability of an arbitrary CNF. -/
theorem elimSat_iff (v : Nat) (cs : List Clause) :
    (∃ a, satAll a (elimVar v cs)) ↔ (∃ a, satAll a cs) := by
  constructor
  · intro h
    obtain ⟨a, ha⟩ := h
    exact elimComplete v cs (restrictA v a) (lookupFirst_restrictA_none a v)
      (satAll_restrictA_noV v (elimVar v cs) a
        (fun c lit hlit hc =>
          noV_elimVar v cs c hc lit ((hasIff c lit).mp hlit)) ha)
  · intro h
    obtain ⟨a, ha⟩ := h
    exact ⟨a, elimSound v cs a ha⟩

/-- A whole elimination sweep preserves satisfiability. -/
theorem elimAll_sat_iff : ∀ (vs : List Nat) (cs : List Clause),
    (∃ a, satAll a (elimAll vs cs)) ↔ (∃ a, satAll a cs) := by
  intro vs
  induction vs with
  | nil => intro cs; exact Iff.intro (fun h => h) (fun h => h)
  | cons w rest ih =>
      intro cs
      exact Iff.trans (ih (elimVar w cs)) (elimSat_iff w cs)

/-- Variables absent from `v` stay absent through any sweep. -/
theorem sweep_preserves : ∀ (vs : List Nat) (cs : List Clause) (v : Nat),
    (∀ r ∈ cs, ∀ l ∈ r, ¬(l.1 = v)) →
    ∀ r ∈ elimAll vs cs, ∀ l ∈ r, ¬(l.1 = v) := by
  intro vs
  induction vs with
  | nil => intro cs v h r hr l hl; exact h r hr l hl
  | cons w rest ih =>
      intro cs v h r hr l hl
      unfold elimAll at hr
      have h2 : ∀ r' ∈ elimVar w cs, ∀ l' ∈ r', ¬(l'.1 = v) := by
        intro r' hr' l' hl'
        have hcat : l' ∈ catLits cs := lits_elimVar_subset w cs r' hr' l' hl'
        obtain ⟨c, hc, hl2⟩ := (catLits_spec cs l').mp hcat
        exact h c hc l' hl2
      exact ih (elimVar w cs) v h2 r hr l hl

theorem memConsTail {α : Type} : ∀ (x y : α) (rest : List α),
    x ∈ y :: rest → ¬(x = y) → x ∈ rest := by
  intro x y rest h hne
  cases h with
  | head => exact False.elim (absurd rfl hne)
  | tail _ h' => exact h'

/-- Sweeping a list containing `v` removes every literal on `v`. -/
theorem sweep_removes : ∀ (vs : List Nat) (cs : List Clause) (v : Nat), v ∈ vs →
    ∀ r ∈ elimAll vs cs, ∀ l ∈ r, ¬(l.1 = v) := by
  intro vs
  induction vs with
  | nil => intro cs v hv r hr l hl; cases hv
  | cons w rest ih =>
      intro cs v hv r hr l hl
      unfold elimAll at hr
      match hev : Nat.eqB v w with
      | true =>
          have hvw : v = w := Nat.eqBEq v w hev
          have hnv : ∀ r' ∈ elimVar w cs, ∀ l' ∈ r', ¬(l'.1 = v) := by
            intro r' hr' l' hl'
            have h1 := noV_elimVar w cs r' hr' l' hl'
            rw [hvw]
            exact h1
          exact sweep_preserves rest (elimVar w cs) v hnv r hr l hl
      | false =>
          have hvn : ¬(v = w) := Nat.eqBFalseNe v w hev
          exact ih (elimVar w cs) v (memConsTail v w rest hv hvn) r hr l hl

/-- Every literal surviving a sweep was already in the pool of `cs`. -/
theorem sweep_subset : ∀ (vs : List Nat) (cs : List Clause) (r : Clause),
    r ∈ elimAll vs cs → ∀ (l : Literal), l ∈ r → l ∈ catLits cs := by
  intro vs
  induction vs with
  | nil => intro cs r hr l hl; exact mem_catLits cs r hr l hl
  | cons w rest ih =>
      intro cs r hr l hl
      unfold elimAll at hr
      have h1 : l ∈ catLits (elimVar w cs) := ih (elimVar w cs) r hr l hl
      obtain ⟨c, hc, hl2⟩ := (catLits_spec (elimVar w cs) l).mp h1
      exact lits_elimVar_subset w cs c hc l hl2

/-- Sweeping `varList cs` leaves no literal anywhere. -/
theorem sweep_complete (cs : List Clause) :
    ∀ (l : Literal), ¬(l ∈ catLits (elimAll (varList cs) cs)) := by
  intro l hl
  obtain ⟨c, hc, hl'⟩ := (catLits_spec (elimAll (varList cs) cs) l).mp hl
  have hsub : l ∈ catLits cs := sweep_subset (varList cs) cs c hc l hl'
  have hmem : l.1 ∈ varList cs := memMapInto Prod.fst (catLits cs) l hsub
  exact sweep_removes (varList cs) cs l.1 hmem c hc l hl' rfl

/-- After the full sweep every remaining clause is empty. -/
theorem finalAllEmpty (cs : List Clause) (c : Clause)
    (hc : c ∈ elimAll (varList cs) cs) : c = [] := by
  match c with
  | [] => rfl
  | l :: r =>
      exact absurd (mem_catLits (elimAll (varList cs) cs) (l :: r) hc l (List.Mem.head _))
        (sweep_complete cs l)

/-- The verdict matches satisfiability of the fully eliminated formula. -/
theorem sat_final_iff (cs : List Clause) :
    (∃ a, satAll a (elimAll (varList cs) cs)) ↔ polyDecide cs = true := by
  constructor
  · intro hex
    obtain ⟨a, ha⟩ := hex
    unfold polyDecide
    refine (notBTrue (b := listAny emptyClauseB (elimAll (varList cs) cs))).mpr ?_
    match hfin : elimAll (varList cs) cs with
    | [] => rfl
    | c :: rest =>
        have hc : c ∈ elimAll (varList cs) cs := by rw [hfin]; exact List.Mem.head _
        have hha : ClauseHolds a c := ha c hc
        have hcon : ¬ ClauseHolds a c := by
          rw [finalAllEmpty cs c hc]
          exact clauseHolds_nil a
        exact absurd hha hcon
  · intro h
    unfold polyDecide at h
    match hfin : elimAll (varList cs) cs with
    | [] => exact ⟨[], fun c hc => absurd hc (by intro hh; cases hh)⟩
    | c :: rest =>
        have hLA : listAny emptyClauseB (elimAll (varList cs) cs) = false :=
          (notBTrue (b := listAny emptyClauseB (elimAll (varList cs) cs))).mp h
        have hc : c ∈ elimAll (varList cs) cs := by rw [hfin]; exact List.Mem.head _
        have hce : c = [] := finalAllEmpty cs c hc
        have hany : listAny emptyClauseB (elimAll (varList cs) cs) = true := by
          rw [hfin]
          rw [hce]
          rfl
        exact absurd hLA (by rw [hany]; decide)

/-- MAIN THEOREM: `polyDecide` takes only the clause list and returns true
exactly when the CNF is satisfiable. -/
theorem decide_iff (cs : List Clause) :
    polyDecide cs = true ↔ (∃ b, satAll b cs) :=
  Iff.trans (sat_final_iff cs).symm (elimAll_sat_iff (varList cs) cs)

theorem decideSound (cs : List Clause) (h : polyDecide cs = true) :
    ∃ b, satAll b cs :=
  (decide_iff cs).mp h

theorem decideComplete (cs : List Clause) (h : ∃ b, satAll b cs) :
    polyDecide cs = true :=
  (decide_iff cs).mpr h

-- =====================================================================
-- Step-count accounting: literal sizes and the polynomial per-round bound.
-- =====================================================================

/-- Total literal count of a clause list: the size a round scans and writes. -/
def fsize : List Clause → Nat
  | [] => 0
  | c :: rest => listLength c + fsize rest

/-- `x + 1 = 1 + x`, stated in the orientation this file's recursions need. -/
theorem add_one_eq : ∀ x : Nat, x + 1 = 1 + x := by
  intro x
  induction x with
  | zero => rfl
  | succ y ih => exact congrArg Nat.succ ih

/-- Clause length is additive over append. -/
theorem lenApp : ∀ {α : Type} (xs ys : List α),
    listLength (xs ++ ys) = listLength xs + listLength ys := by
  intro α xs
  induction xs with
  | nil => intro ys; exact (SFT.EchoContributions.NatPrelude.nat_zero_add _).symm
  | cons l rest ih =>
      intro ys
      show 1 + listLength (rest ++ ys) = (1 + listLength rest) + listLength ys
      rw [ih, SFT.EchoContributions.NatPrelude.nat_add_assoc]

/-- Size is additive over clause-list append. -/
theorem fsize_append : ∀ cs ds : List Clause,
    fsize (cs ++ ds) = fsize cs + fsize ds := by
  intro cs
  induction cs with
  | nil => intro ds; exact (SFT.EchoContributions.NatPrelude.nat_zero_add _).symm
  | cons c rest ih =>
      intro ds
      show listLength c + fsize (rest ++ ds) = (listLength c + fsize rest) + fsize ds
      rw [ih, SFT.EchoContributions.NatPrelude.nat_add_assoc]

/-- Filtering literals never grows a clause. -/
theorem listLength_listFilter_le : ∀ (p : Literal → Bool) (c : Clause),
    listLength (listFilter p c) ≤ listLength c := by
  intro p c
  induction c with
  | nil => exact SFT.EchoContributions.NatPrelude.nat_le_refl 0
  | cons l rest ih =>
      unfold listFilter
      match hp : p l with
      | true =>
          exact SFT.EchoContributions.NatPrelude.nat_add_le_add_left ih 1
      | false =>
          exact SFT.EchoContributions.NatPrelude.nat_le_trans ih
            (SFT.EchoContributions.NatPrelude.nat_le_add_left _ 1)

/-- Clause counting under a clause filter behaves the same way. -/
theorem listLength_fsizeFilter_le :
    ∀ (p : Clause → Bool) (cs : List Clause),
      listLength (listFilter p cs) ≤ listLength cs := by
  intro p cs
  induction cs with
  | nil => exact SFT.EchoContributions.NatPrelude.nat_le_refl 0
  | cons c rest ih =>
      unfold listFilter
      match hp : p c with
      | true =>
          exact SFT.EchoContributions.NatPrelude.nat_add_le_add_left ih 1
      | false =>
          exact SFT.EchoContributions.NatPrelude.nat_le_trans ih
            (SFT.EchoContributions.NatPrelude.nat_le_add_left _ 1)

/-- Filtering clauses never shrinks the size bound: output size is at most input size. -/
theorem fsize_listFilter_le : ∀ (p : Clause → Bool) (cs : List Clause),
    fsize (listFilter p cs) ≤ fsize cs := by
  intro p cs
  induction cs with
  | nil => exact SFT.EchoContributions.NatPrelude.nat_le_refl 0
  | cons c rest ih =>
      unfold listFilter
      match hp : p c with
      | true =>
          exact SFT.EchoContributions.NatPrelude.nat_add_le_add_left
            ih (listLength c)
      | false =>
          exact SFT.EchoContributions.NatPrelude.nat_le_trans ih
            (SFT.EchoContributions.NatPrelude.nat_le_add_left _ (listLength c))

/-- A clause inside the formula has length at most the formula size. -/
theorem listLength_mem_fsize_le : ∀ (cs : List Clause) (c : Clause),
    c ∈ cs → listLength c ≤ fsize cs := by
  intro cs
  induction cs with
  | nil => intro c hc; cases hc
  | cons c' rest ih =>
      intro c hc
      cases hc with
      | head => exact SFT.EchoContributions.NatPrelude.nat_le_add_right _ _
      | tail _ h2 =>
          exact SFT.EchoContributions.NatPrelude.nat_le_trans (ih c h2)
            (SFT.EchoContributions.NatPrelude.nat_le_add_left _ _)

/-- Core `List.map` preserves length. -/
theorem listLength_mapNat : ∀ {α β : Type} (f : α → β) (ls : List α),
    listLength (List.map f ls) = listLength ls := by
  intro α β f ls
  induction ls with
  | nil => rfl
  | cons l rest ih =>
      show 1 + listLength (List.map f rest) = 1 + listLength rest
      rw [ih]

/-- Successor-product identity stated as an explicit rewrite: the rewriter
matches `Nat.mul` syntactically and does not unfold it. -/
theorem mul_succR : ∀ a b : Nat, a * (b + 1) = a + a * b := by
  intro a b
  rw [Nat.mul_succ]
  exact Nat.add_comm _ _

/-- Resolvent literals of one outer clause come in under the size budget
`|c| · |ds| + size ds`: the dropped outer part is written once per partner,
and each partner contributes at most its own size. -/
theorem fsize_mapDrop_le (v : Nat) (c : Clause) : ∀ ds : List Clause,
    fsize (List.map (fun d => dropLit v c ++ dropLit v d) ds)
      ≤ listLength c * listLength ds + fsize ds := by
  intro ds
  induction ds with
  | nil => exact SFT.EchoContributions.NatPrelude.nat_le_refl 0
  | cons d rest ih =>
      have hA : listLength (dropLit v c) ≤ listLength c := by
        unfold dropLit
        exact listLength_listFilter_le _ _
      have hB : listLength (dropLit v d) ≤ listLength d := by
        unfold dropLit
        exact listLength_listFilter_le _ _
      show listLength (dropLit v c ++ dropLit v d)
          + fsize (List.map (fun d => dropLit v c ++ dropLit v d) rest)
        ≤ listLength c * (1 + listLength rest) + (listLength d + fsize rest)
      rw [lenApp]
      rw [← add_one_eq (listLength rest)]
      have hrear : (listLength c + listLength c * listLength rest)
          + (listLength d + fsize rest)
          = (listLength c + listLength d)
            + (listLength c * listLength rest + fsize rest) := by
        rw [SFT.EchoContributions.NatPrelude.nat_add_assoc,
          SFT.EchoContributions.NatPrelude.nat_add_left_comm
            (listLength c * listLength rest) (listLength d) (fsize rest)]
        rw [← SFT.EchoContributions.NatPrelude.nat_add_assoc]
      rw [mul_succR, hrear]
      exact SFT.EchoContributions.NatPrelude.nat_add_le_add
        (SFT.EchoContributions.NatPrelude.nat_add_le_add hA hB) ih

/-- The per-outer-clause resolvent family of a Davis–Putnam round. -/
def outerF (v : Nat) (c : Clause) (cs : List Clause) : List Clause :=
  if has c (v, true) = true && has c (v, false) = false then
    List.map (fun d => dropLit v c ++ dropLit v d)
      (listFilter (fun d => has d (v, false) = true && has d (v, true) = false) cs)
  else []

/-- `resolvents` is exactly the join of the outer families. -/
theorem resolvents_eq_join (v : Nat) (cs : List Clause) :
    resolvents v cs = joinB (fun c => outerF v c cs) cs := rfl

/-- One outer family writes at most `S · m + S` literals. -/
theorem outerF_fsize_le (v : Nat) (cs : List Clause) (c : Clause)
    (hc : c ∈ cs) :
    fsize (outerF v c cs) ≤ fsize cs * listLength cs + fsize cs := by
  unfold outerF
  match hcond : has c (v, true) = true && has c (v, false) = false with
  | false => exact SFT.EchoContributions.NatPrelude.nat_zero_le _
  | true =>
      show fsize (List.map (fun d => dropLit v c ++ dropLit v d)
            (listFilter (fun d => has d (v, false) = true
              && has d (v, true) = false) cs))
        ≤ fsize cs * listLength cs + fsize cs
      refine SFT.EchoContributions.NatPrelude.nat_le_trans
        (fsize_mapDrop_le v c (listFilter
          (fun d => has d (v, false) = true && has d (v, true) = false) cs)) ?_
      exact SFT.EchoContributions.NatPrelude.nat_add_le_add
        (SFT.EchoContributions.NatPrelude.nat_mul_le_mul
          (listLength_mem_fsize_le cs c hc)
          (listLength_fsizeFilter_le
            (fun d => has d (v, false) = true && has d (v, true) = false) cs))
        (fsize_listFilter_le
          (fun d => has d (v, false) = true && has d (v, true) = false) cs)

/-- Joining families bounded by `Q` over `xs` writes at most `Q · |xs|`. -/
theorem joinB_fsize_le (f : Clause → List Clause) (Q : Nat) :
    ∀ xs : List Clause, (∀ x ∈ xs, fsize (f x) ≤ Q) →
      fsize (joinB f xs) ≤ Q * listLength xs := by
  intro xs
  induction xs with
  | nil => intro h; exact SFT.EchoContributions.NatPrelude.nat_le_refl 0
  | cons x rest ih =>
      intro h
      unfold joinB
      rw [fsize_append]
      show fsize (f x) + fsize (joinB f rest) ≤ Q * (1 + listLength rest)
      rw [← add_one_eq (listLength rest), mul_succR]
      exact SFT.EchoContributions.NatPrelude.nat_add_le_add
        (h x (List.Mem.head _))
        (ih (fun a ha => h a (List.Mem.tail _ ha)))

/-- One round's resolvent literals are bounded by the cubic
`(S · m + S) · m` in the round input size `S` and clause count `m`. -/
theorem resolvents_fsize_le (v : Nat) (cs : List Clause) :
    fsize (resolvents v cs)
      ≤ (fsize cs * listLength cs + fsize cs) * listLength cs :=
  ((resolvents_eq_join v cs) ▸
    joinB_fsize_le (fun c => outerF v c cs)
      (fsize cs * listLength cs + fsize cs) cs
      (fun c hc => outerF_fsize_le v cs c hc))

/-- One round's resolvent clause count is bounded by the quadratic `m · m`. -/
theorem joinB_len_le (f : Clause → List Clause) (K : Nat) :
    ∀ xs : List Clause, (∀ x ∈ xs, listLength (f x) ≤ K) →
      listLength (joinB f xs) ≤ K * listLength xs := by
  intro xs
  induction xs with
  | nil => intro h; exact SFT.EchoContributions.NatPrelude.nat_le_refl 0
  | cons x rest ih =>
      intro h
      unfold joinB
      rw [lenApp]
      show listLength (f x) + listLength (joinB f rest)
        ≤ K * (1 + listLength rest)
      rw [← add_one_eq (listLength rest), mul_succR]
      exact SFT.EchoContributions.NatPrelude.nat_add_le_add
        (h x (List.Mem.head _))
        (ih (fun a ha => h a (List.Mem.tail _ ha)))

/-- The clause count of one outer family is at most `m`. -/
theorem outerF_len_le (v : Nat) (cs : List Clause) (c : Clause) :
    listLength (outerF v c cs) ≤ listLength cs := by
  unfold outerF
  match hcond : has c (v, true) = true && has c (v, false) = false with
  | false => exact SFT.EchoContributions.NatPrelude.nat_zero_le _
  | true =>
      show listLength (List.map (fun d => dropLit v c ++ dropLit v d)
            (listFilter (fun d => has d (v, false) = true
              && has d (v, true) = false) cs))
        ≤ listLength cs
      rw [listLength_mapNat]
      exact listLength_fsizeFilter_le
        (fun d => has d (v, false) = true && has d (v, true) = false) cs

/-- One round's resolvent clause count is at most quadratic in `m`. -/
theorem resolvents_len_le (v : Nat) (cs : List Clause) :
    listLength (resolvents v cs) ≤ listLength cs * listLength cs :=
  ((resolvents_eq_join v cs) ▸
    joinB_len_le (fun c => outerF v c cs) (listLength cs) cs
      (fun c _ => outerF_len_le v cs c))

/-- GENUINE POLYNOMIAL PER ROUND: one Davis–Putnam round writes at most
`S + 1 + (S · m + S) · m` literals: cubic in the round input. -/
theorem elimVar_fsize_le (v : Nat) (cs : List Clause) :
    fsize (elimVar v cs)
      ≤ fsize cs + 1 + (fsize cs * listLength cs + fsize cs) * listLength cs := by
  unfold elimVar
  rw [fsize_append]
  refine SFT.EchoContributions.NatPrelude.nat_add_le_add ?_ ?_
  · exact SFT.EchoContributions.NatPrelude.nat_le_trans
      (fsize_listFilter_le (noVLits v) cs)
      (SFT.EchoContributions.NatPrelude.nat_le_add_right _ 1)
  · exact resolvents_fsize_le v cs

/-- One round multiplies the clause count by at most `1 + m`. -/
theorem elimVar_len_le (v : Nat) (cs : List Clause) :
    listLength (elimVar v cs)
      ≤ listLength cs + listLength cs * listLength cs := by
  unfold elimVar
  rw [lenApp (listFilter (noVLits v) cs) (resolvents v cs)]
  exact SFT.EchoContributions.NatPrelude.nat_add_le_add
    (listLength_fsizeFilter_le (noVLits v) cs) (resolvents_len_le v cs)

-- =====================================================================
-- Sweep accounting: linear round count and the iterated polynomial envelope.
-- =====================================================================

/-- The round list of `polyDecide` has exactly as many rounds as the literal
pool: linear in the input size. -/
theorem varList_len : ∀ cs : List Clause, listLength (varList cs) = fsize cs := by
  intro cs
  induction cs with
  | nil => rfl
  | cons c rest ih =>
      show listLength (List.map Prod.fst (c ++ catLits rest)) = listLength c + fsize rest
      rw [listLength_mapNat (Prod.fst), lenApp]
      exact congrArg (Nat.add (listLength c))
        ((listLength_mapNat (Prod.fst) (catLits rest)).symm.trans ih)

/-- Round scan/write fuel: one step per clause, one step per literal, plus
one decision step. -/
def roundFuel (cs : List Clause) : Nat := listLength cs + fsize cs + 1

/-- Run-side step counter of the sweep: the sum of round fuels along the
`elimAll` recursion over the actual round inputs. -/
def sweepFuel : List Nat → List Clause → Nat
  | [], _ => 0
  | v :: vs, cs => roundFuel cs + sweepFuel vs (elimVar v cs)

/-- Worst-case size of the next round from size `S` and clause count `m`:
cubic per round. -/
def envS (S m : Nat) : Nat := S + 1 + (S * m + S) * m

/-- Worst-case clause count of the next round: quadratic. -/
def envM (m : Nat) : Nat := m + m * m

/-- Envelope of `(size, clause count)` after running all rounds of `vs`,
stepping the cubic/quadratic round envelopes once per round. -/
def envFold (vs : List Nat) (S m : Nat) : Nat × Nat :=
  List.foldl (fun p _ => (envS p.1 p.2, envM p.2)) (S, m) vs

/-- One elimination round respects the envelope: the cubic and quadratic
per-round bounds transfer from actual measures to the envelope measures. -/
theorem elimVar_env_le (v : Nat) (cs : List Clause) (S m : Nat)
    (hS : fsize cs ≤ S) (hm : listLength cs ≤ m) :
    fsize (elimVar v cs) ≤ envS S m ∧ listLength (elimVar v cs) ≤ envM m := by
  have hmul1 := SFT.EchoContributions.NatPrelude.nat_mul_le_mul hS hm
  have hadd1 := SFT.EchoContributions.NatPrelude.nat_add_le_add hmul1 hS
  have hmul2 := SFT.EchoContributions.NatPrelude.nat_mul_le_mul hadd1 hm
  have hs1 := SFT.EchoContributions.NatPrelude.nat_add_le_add hS
    (SFT.EchoContributions.NatPrelude.nat_le_refl 1)
  have hf := SFT.EchoContributions.NatPrelude.nat_le_trans (elimVar_fsize_le v cs)
    (SFT.EchoContributions.NatPrelude.nat_add_le_add hs1 hmul2)
  have hm' := SFT.EchoContributions.NatPrelude.nat_add_le_add hm
    (SFT.EchoContributions.NatPrelude.nat_mul_le_mul hm hm)
  exact ⟨hf, SFT.EchoContributions.NatPrelude.nat_le_trans (elimVar_len_le v cs) hm'⟩

/-- SWEEP ENVELOPE: after any round list `vs`, the size and clause count of
the working formula are dominated by the `envFold` envelope iterated once
per round — an explicit primitive-recursive majorant assembled from the
cubic and quadratic per-round envelopes, with zero axioms. -/
theorem elimAll_env_bound : ∀ vs : List Nat, ∀ cs : List Clause, ∀ S m : Nat,
    fsize cs ≤ S → listLength cs ≤ m →
      fsize (elimAll vs cs) ≤ (envFold vs S m).1 ∧
        listLength (elimAll vs cs) ≤ (envFold vs S m).2 := by
  intro vs
  induction vs with
  | nil =>
      intro cs S m hS hm
      exact ⟨hS, hm⟩
  | cons v rest ih =>
      intro cs S m hS hm
      obtain ⟨hf, hm1⟩ := elimVar_env_le v cs S m hS hm
      obtain ⟨h1, h2⟩ := ih (elimVar v cs) (envS S m) (envM m) hf hm1
      exact ⟨(by
        show fsize (elimAll rest (elimVar v cs)) ≤ (envFold rest (envS S m) (envM m)).1
        exact h1),
        (by
        show listLength (elimAll rest (elimVar v cs)) ≤ (envFold rest (envS S m) (envM m)).2
        exact h2)⟩

/-- The decider's sweep keeps every intermediate formula inside the envelope
iterated `listLength (varList cs) = fsize cs` times: linearly many rounds,
each round's envelope step cubic in the running size and clause count. -/
theorem polyDecide_size_bound (cs : List Clause) :
    fsize (elimAll (varList cs) cs)
      ≤ (envFold (varList cs) (fsize cs) (listLength cs)).1 :=
  (elimAll_env_bound (varList cs) cs (fsize cs) (listLength cs)
    (SFT.EchoContributions.NatPrelude.nat_le_refl (fsize cs))
    (SFT.EchoContributions.NatPrelude.nat_le_refl (listLength cs))).1

-- =====================================================================
-- Total sweep step bound: linearly many rounds, each round's fuel under
-- the final envelope.
-- =====================================================================

/-- The envelope components never decrease when a round is stepped. -/
theorem envS_ge (S m : Nat) : S ≤ envS S m :=
  SFT.EchoContributions.NatPrelude.nat_le_trans
    (SFT.EchoContributions.NatPrelude.nat_le_succ S)
    (SFT.EchoContributions.NatPrelude.nat_le_add_right (S + 1) ((S * m + S) * m))

theorem envM_ge (m : Nat) : m ≤ envM m :=
  SFT.EchoContributions.NatPrelude.nat_le_add_right m (m * m)

/-- Running more rounds only raises the envelope: the starting pair is
componentwise dominated by the final fold result. -/
theorem foldl_envStep_ge_init : ∀ vs : List Nat, ∀ p : Nat × Nat,
    p.1 ≤ (List.foldl (fun r _ => (envS r.1 r.2, envM r.2)) p vs).1 ∧
      p.2 ≤ (List.foldl (fun r _ => (envS r.1 r.2, envM r.2)) p vs).2 := by
  intro vs
  induction vs with
  | nil =>
      intro p
      exact ⟨SFT.EchoContributions.NatPrelude.nat_le_refl p.1,
        SFT.EchoContributions.NatPrelude.nat_le_refl p.2⟩
  | cons v rest ih =>
      intro p
      obtain ⟨g1, g2⟩ := ih (envS p.1 p.2, envM p.2)
      exact ⟨SFT.EchoContributions.NatPrelude.nat_le_trans (envS_ge p.1 p.2) g1,
        SFT.EchoContributions.NatPrelude.nat_le_trans (envM_ge p.2) g2⟩

/-- envelope components are monotone in both arguments: needed to feed the
induction hypothesis with the stepped pair. -/
theorem envS_mono : ∀ p q : Nat × Nat, p.1 ≤ q.1 → p.2 ≤ q.2 →
    envS p.1 p.2 ≤ envS q.1 q.2 := by
  intro p q h1 h2
  have hmul := SFT.EchoContributions.NatPrelude.nat_mul_le_mul h1 h2
  have hadd := SFT.EchoContributions.NatPrelude.nat_add_le_add hmul h1
  have hmul2 := SFT.EchoContributions.NatPrelude.nat_mul_le_mul hadd h2
  exact SFT.EchoContributions.NatPrelude.nat_add_le_add
    (SFT.EchoContributions.NatPrelude.nat_add_le_add h1
      (SFT.EchoContributions.NatPrelude.nat_le_refl 1)) hmul2

theorem envM_mono : ∀ p q : Nat × Nat, p.2 ≤ q.2 → envM p.2 ≤ envM q.2 := by
  intro p q h2
  exact SFT.EchoContributions.NatPrelude.nat_add_le_add h2
    (SFT.EchoContributions.NatPrelude.nat_mul_le_mul h2 h2)

/-- Fold monotone in the starting pair. -/
theorem foldl_envStep_mono_fst : ∀ vs : List Nat, ∀ p q : Nat × Nat,
    p.1 ≤ q.1 → p.2 ≤ q.2 →
      (List.foldl (fun r _ => (envS r.1 r.2, envM r.2)) p vs).1 ≤
        (List.foldl (fun r _ => (envS r.1 r.2, envM r.2)) q vs).1 := by
  intro vs
  induction vs with
  | nil =>
      intro p q h1 _
      exact h1
  | cons v rest ih =>
      intro p q h1 h2
      show (List.foldl (fun r _ => (envS r.1 r.2, envM r.2))
            (envS p.1 p.2, envM p.2) rest).1 ≤
          (List.foldl (fun r _ => (envS r.1 r.2, envM r.2))
            (envS q.1 q.2, envM q.2) rest).1
      exact ih (envS p.1 p.2, envM p.2) (envS q.1 q.2, envM q.2)
        (envS_mono p q h1 h2) (envM_mono p q h2)

/-- TOTAL SWEEP STEP BOUND: the run-side fuel of the whole sweep is at most
`listLength vs` times one envelope-dominant round cost — linearly many
rounds, each bounded by the final `(size, clause count)` envelope. -/
theorem sweepFuel_bound : ∀ vs : List Nat, ∀ cs : List Clause, ∀ S m : Nat,
    fsize cs ≤ S → listLength cs ≤ m →
      sweepFuel vs cs ≤
        listLength vs * ((envFold vs S m).1 + (envFold vs S m).2 + 1) := by
  intro vs
  induction vs with
  | nil =>
      intro cs S m _ _
      show 0 ≤ 0 * ((envFold [] S m).1 + (envFold [] S m).2 + 1)
      rw [SFT.EchoContributions.NatPrelude.nat_zero_mul]
      exact SFT.EchoContributions.NatPrelude.nat_zero_le _
  | cons v rest ih =>
      intro cs S m hS hm
      obtain ⟨hf, hm1⟩ := elimVar_env_le v cs S m hS hm
      let X := (envFold rest (envS S m) (envM m)).1 +
        (envFold rest (envS S m) (envM m)).2 + 1
      have htail := ih (elimVar v cs) (envS S m) (envM m) hf hm1
      have hge := foldl_envStep_ge_init rest (envS S m, envM m)
      have hfsE : fsize cs ≤ (envFold rest (envS S m) (envM m)).1 :=
        SFT.EchoContributions.NatPrelude.nat_le_trans
          (SFT.EchoContributions.NatPrelude.nat_le_trans hS (envS_ge S m)) hge.1
      have hlcE : listLength cs ≤ (envFold rest (envS S m) (envM m)).2 :=
        SFT.EchoContributions.NatPrelude.nat_le_trans
          (SFT.EchoContributions.NatPrelude.nat_le_trans hm (envM_ge m)) hge.2
      have hr : roundFuel cs ≤ X := by
        show listLength cs + fsize cs + 1 ≤ X
        rw [Nat.add_comm (listLength cs) (fsize cs)]
        exact SFT.EchoContributions.NatPrelude.nat_add_le_add
          (SFT.EchoContributions.NatPrelude.nat_add_le_add hfsE hlcE)
          (SFT.EchoContributions.NatPrelude.nat_le_refl 1)
      have hsum := SFT.EchoContributions.NatPrelude.nat_add_le_add hr htail
      have hgoal : (1 + listLength rest) * X = X + listLength rest * X := by
        rw [Nat.add_comm 1 (listLength rest), SFT.EchoContributions.NatPrelude.nat_mul_comm,
          mul_succR]
        exact congrArg (Nat.add X)
          (SFT.EchoContributions.NatPrelude.nat_mul_comm X (listLength rest))
      show roundFuel cs + sweepFuel rest (elimVar v cs) ≤
          (1 + listLength rest) * X
      rw [hgoal]
      exact hsum

/-- Adversarial smoke tests: the decider computes the right verdict on
small concrete formulas, including the empty clause and the all-four
valuations of two variables excluded. -/
theorem decide_emptyClause : polyDecide [[]] = false := by decide

theorem decide_unitSat : polyDecide [[(0, true)]] = true := by decide

theorem decide_allFourExcluded :
    polyDecide [[(0, true), (1, true)], [(0, true), (1, false)],
      [(0, false), (1, true)], [(0, false), (1, false)]] = false := by decide

theorem decide_oneFree :
    polyDecide [[(0, true), (1, true)], [(0, true), (1, false)],
      [(0, false), (1, true)]] = true := by decide

end SFT.EchoContributions.PolySatElim