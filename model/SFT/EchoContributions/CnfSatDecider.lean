import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.Prelude
import SFT.EchoContributions.NatPrelude

namespace SFT.EchoContributions.CnfSatDecider

/-- Grounding on the sealed first-match lookup of SFTOE v1.0: an absent key
looks up to none. -/
theorem sealedLookupAbsent :
    SFT.InformationScience.EncodingMaps.lookupFirst
      ([] : List (Nat × Bool)) 0 = none :=
  @SFT.InformationScience.EncodingMaps.lookupFirst.eq_1 Nat Bool instDecidableEqNat 0

/-- Structural disjunction on truth values, right-nested so partial
applications unfold definitionally. -/
def orB : Bool → Bool → Bool
  | true => fun _ => true
  | false => fun b => b

/-- Structural conjunction on truth values, right-nested. -/
def andB : Bool → Bool → Bool
  | true => fun b => b
  | false => fun _ => false

/-- Structural boolean equality on naturals. The kernel's own `Nat.beq`
matches its second argument and the `==` instance gets stuck when the tested
variable is a head-position variable, so the decider carries its own
structural equality. -/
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

/-- Structural boolean equality on truth values, fully explicit so it
reduces under variables (the `==` instance does not). -/
def Bool.eqB : Bool → Bool → Bool
  | true, true => true
  | true, false => false
  | false, true => false
  | false, false => true

theorem Bool.eqBSelf : ∀ (b : Bool), Bool.eqB b b = true
  | true => rfl
  | false => rfl

theorem Bool.eqBTrue : ∀ (p q : Bool), Bool.eqB p q = true → p = q
  | true, true, h => rfl
  | true, false, h => absurd h (by intro hh; cases hh)
  | false, true, h => absurd h (by intro hh; cases hh)
  | false, false, h => rfl

/-- First-match reading: a literal holds in a row exactly when the earliest
commitment for its variable answers its demanded value; unlisted variables
answer false. -/
def litB : List (Nat × Bool) → Nat → Bool → Bool
  | [], _, w => !w
  | l :: rest, v, w =>
      match Nat.eqB v l.1 with
      | true => Bool.eqB l.2 w
      | false => litB rest v w

theorem litBHead :
    ∀ (lit : Nat × Bool) (rest : List (Nat × Bool)), litB (lit :: rest) lit.1 lit.2 = true
  | lit, rest => by
      unfold litB
      rw [Nat.eqBSelf lit.1]
      exact Bool.eqBSelf lit.2

/-- A boolean match whose scrutinee is provably `false` takes the false
branch (structural, no opaque-definition unfolding needed). -/
theorem boolCasesFalse {α : Type} {c : Bool} {t e : α} (h : c = false) :
    (match c with | true => t | false => e) = e := by
  cases h
  exact rfl

theorem litBNe :
    ∀ (v w : Nat) (u : Bool) (rest : List (Nat × Bool)),
      ¬(v = w) → litB ((w, u) :: rest) v u = litB rest v u
  | v, w, u, rest, hne => by
      show (match Nat.eqB v w with | true => Bool.eqB u u | false => litB rest v u) =
        litB rest v u
      rw [Nat.eqBNe v w hne]

/-- Looking up a variable in a cons row only consults the tail through one
boolean test, so replacing the tail by a list with the same lookup answer
preserves the whole answer. -/
theorem litBCongTail :
    ∀ (lit : Nat × Bool) (p q : List (Nat × Bool)) (v : Nat) (w : Bool),
      litB p v w = litB q v w → litB (lit :: p) v w = litB (lit :: q) v w
  | lit, p, q, v, w, hpq => by
      unfold litB
      cases Nat.eqB v lit.1 with
      | true => exact rfl
      | false => exact hpq

/-- Keep-first deduplication: drops later literals of an already committed
variable, keeping the earliest commitment. -/
def dropVar : Nat → List (Nat × Bool) → List (Nat × Bool)
  | _, [] => []
  | v, l :: xs =>
      match Nat.eqB v l.1 with
      | true => dropVar v xs
      | false => l :: dropVar v xs

def keepFirst : List (Nat × Bool) → List (Nat × Bool)
  | [] => []
  | l :: xs => l :: dropVar l.1 xs

def dedup (row : List (Nat × Bool)) : List (Nat × Bool) := keepFirst row

/-- The canonical candidate constructor: takes ONLY the formula, commits each
clause's first literal, and shadows later repeats of a committed variable. -/
def canonRow : List (List (Nat × Bool)) → List (Nat × Bool)
  | [] => []
  | [] :: rest => canonRow rest
  | (lit :: _) :: rest => lit :: canonRow rest

def anyB {α : Type} (p : α → Bool) : List α → Bool
  | [] => false
  | x :: xs => orB (p x) (anyB p xs)

def allB {α : Type} (p : α → Bool) : List α → Bool
  | [] => true
  | x :: xs => andB (p x) (allB p xs)

def clauseB (row : List (Nat × Bool)) (c : List (Nat × Bool)) : Bool :=
  anyB (fun lit => litB row lit.1 lit.2) c

def satB (row : List (Nat × Bool)) (cs : List (List (Nat × Bool))) : Bool :=
  allB (clauseB row) cs

def cnfDecide (cs : List (List (Nat × Bool))) : Bool :=
  satB (dedup (canonRow cs)) cs

/-- Structural membership with clean dependent elimination (element
parametrized, polymorphic; no equation-compiler pattern ever destructs a
variable). -/
inductive Mem {α : Type} (a : α) : List α → Prop
  | head {rest : List α} : Mem a (a :: rest)
  | tail {hd : α} {rest : List α} (h : Mem a rest) : Mem a (hd :: rest)

/-- Membership for clause lists. -/
inductive Mem2 (c : List (Nat × Bool)) : List (List (Nat × Bool)) → Prop
  | head {rest : List (List (Nat × Bool))} : Mem2 c (c :: rest)
  | tail {hd : List (Nat × Bool)} {rest : List (List (Nat × Bool))}
      (h : Mem2 c rest) : Mem2 c (hd :: rest)

/-- Prop-level satisfaction: every clause has a literal that holds under the
first-match reading. -/
def satP (b : List (Nat × Bool)) (cs : List (List (Nat × Bool))) : Prop :=
  ∀ c, Mem2 c cs → ∃ lit, Mem lit c ∧ litB b lit.1 lit.2 = true

theorem orIntro : ∀ (u v : Bool), u = true → orB u v = true
  | true, v, hu => rfl
  | false, v, hu => absurd hu (by intro hh; cases hh)

theorem orIntroRight : ∀ (u v : Bool), v = true → orB u v = true
  | true, v, hv => rfl
  | false, v, hv => hv

theorem orElim : ∀ (u v : Bool), orB u v = true → u = true ∨ v = true
  | true, v, h => Or.inl rfl
  | false, v, h => Or.inr h

theorem andIntro : ∀ (u v : Bool), u = true → v = true → andB u v = true
  | true, v, hu, hv => hv
  | false, v, hu, hv => absurd hu (by intro hh; cases hh)

theorem andElim : ∀ (u v : Bool), andB u v = true → u = true ∧ v = true
  | true, v, h => ⟨rfl, h⟩
  | false, v, h =>
      ⟨absurd h (by intro hh; cases hh), absurd h (by intro hh; cases hh)⟩

theorem anyB_true (α : Type) :
    ∀ (p : α → Bool) (xs : List α) (a : α),
      Mem a xs → p a = true → anyB p xs = true
  | p, [], a, hmem, hp => by cases hmem
  | p, a :: xs, _, Mem.head, hp => orIntro (p a) (anyB p xs) hp
  | p, y :: xs, a, Mem.tail hmem, hp =>
      orIntroRight (p y) (anyB p xs) (anyB_true α p xs a hmem hp)

theorem anyB_inv (α : Type) :
    ∀ (p : α → Bool) (xs : List α),
      anyB p xs = true → ∃ a, Mem a xs ∧ p a = true
  | p, [], h => absurd h (by intro hh; cases hh)
  | p, x :: xs, h =>
      match orElim (p x) (anyB p xs) h with
      | Or.inl hp => Exists.intro x (And.intro Mem.head hp)
      | Or.inr hrest =>
          match anyB_inv α p xs hrest with
          | Exists.intro a (And.intro hmem hp) =>
              Exists.intro a (And.intro (Mem.tail hmem) hp)

theorem allB_true :
    ∀ (q : List (Nat × Bool) → Bool) (xs : List (List (Nat × Bool))),
      (∀ c, Mem2 c xs → q c = true) → allB q xs = true
  | q, [], h => rfl
  | q, x :: xs, h =>
      andIntro (q x) (allB q xs) (h x Mem2.head)
        (allB_true q xs (fun c hc => h c (Mem2.tail hc)))

theorem allB_inv :
    ∀ (q : List (Nat × Bool) → Bool) (xs : List (List (Nat × Bool))),
      allB q xs = true → ∀ c, Mem2 c xs → q c = true
  | q, [], h, c, hc => by cases hc
  | q, x :: xs, h, c, hc => by
      obtain ⟨hq, hrest⟩ := andElim (q x) (allB q xs) h
      cases hc with
      | head => exact hq
      | tail hc' => exact allB_inv q xs hrest c hc'

/-- Deduplication keeps the head literal, so the head's own answer survives. -/
theorem litBDedupHead :
    ∀ (lit : Nat × Bool) (rest : List (Nat × Bool)),
      litB (dedup (lit :: rest)) lit.1 lit.2 = true
  | lit, rest => by
      unfold dedup keepFirst
      exact litBHead lit (dropVar lit.1 rest)

/-- The boolean value a variable takes under the first-match reading is
unique. -/
theorem litBUniq :
    ∀ (row : List (Nat × Bool)) (v : Nat),
      litB row v true = true → litB row v false = true → False
  | [], v, ht, hf => by
      unfold litB at ht
      cases ht
  | (x, u) :: rest, v, ht, hf => by
      have ht' : (match Nat.eqB v x with
        | true => Bool.eqB u true
        | false => litB rest v true) = true := ht
      have hf' : (match Nat.eqB v x with
        | true => Bool.eqB u false
        | false => litB rest v false) = true := hf
      cases h : Nat.eqB v x with
      | true =>
          rw [h] at ht'
          rw [h] at hf'
          cases u with
          | true => exact absurd hf' (by intro hh; cases hh)
          | false => exact absurd ht' (by intro hh; cases hh)
      | false =>
          rw [h] at ht'
          rw [h] at hf'
          exact litBUniq rest v ht' hf'

theorem litBVal :
    ∀ (b : List (Nat × Bool)) (v : Nat) (p q : Bool),
      litB b v p = true → litB b v q = true → p = q
  | b, v, true, true, hp, hq => rfl
  | b, v, false, false, hp, hq => rfl
  | b, v, true, false, hp, hq => (litBUniq b v hp hq).elim
  | b, v, false, true, hp, hq => (litBUniq b v hq hp).elim

/-- Transfer: if variable `v` answers `w` under `b`, and every entry of `row`
also answers according to `b`'s readings, then `v` answers `w` under `row`. -/
theorem litBTransfer :
    ∀ (row : List (Nat × Bool)) (b : List (Nat × Bool)) (v : Nat) (w : Bool),
      litB b v w = true →
      (∀ e, Mem e row → litB b e.1 e.2 = true) →
      Mem (v, w) row → litB row v w = true
  | [], b, v, w, hb, hrow, hmem => by cases hmem
  | (x, u) :: rest, b, v, w, hb, hrow, hmem => by
      show (match Nat.eqB v x with
        | true => Bool.eqB u w
        | false => litB rest v w) = true
      cases h : Nat.eqB v x with
      | true =>
          have hvx : x = v := (Nat.eqBEq v x h).symm
          subst hvx
          have hu : litB b x u = true := hrow (x, u) Mem.head
          rw [litBVal b x u w hu hb]
          exact Bool.eqBSelf w
      | false =>
          cases hmem with
          | head =>
              rw [Nat.eqBSelf x] at h
              cases h
          | tail hmem' =>
              exact litBTransfer rest b v w hb
                (fun e he => hrow e (Mem.tail he)) hmem'

/-- Boolean-to-Prop bridge for the first-match reading: a false test is
provable structural non-equality. -/
theorem Nat.eqBFalseNe : ∀ (v w : Nat), Nat.eqB v w = false → ¬(v = w)
  | 0, 0, h => absurd h (by intro hh; cases hh)
  | 0, w + 1, h => by intro hh; cases hh
  | v + 1, 0, h => by intro hh; cases hh
  | v + 1, w + 1, h =>
      fun hc => Nat.eqBFalseNe v w h (Nat.succ.inj hc)

theorem litB_matches_lookupFirst :
    ∀ (row : List (Nat × Bool)) (v : Nat) (w : Bool),
      litB row v w =
        match SFT.InformationScience.EncodingMaps.lookupFirst row v with
        | some u => Bool.eqB u w
        | none => !w
  | [], v, w => rfl
  | (source, value) :: rest, v, w => by
      by_cases hsource : source = v
      case pos =>
          show (match Nat.eqB v source with
            | true => Bool.eqB value w
            | false => litB rest v w) =
            (match SFT.InformationScience.EncodingMaps.lookupFirst
              ((source, value) :: rest) v with
            | some u => Bool.eqB u w
            | none => !w)
          rw [SFT.InformationScience.EncodingMaps.lookupFirst.eq_2, if_pos hsource]
          rw [hsource]
          rw [Nat.eqBSelf v]
      case neg =>
          show (match Nat.eqB v source with
            | true => Bool.eqB value w
            | false => litB rest v w) =
            (match SFT.InformationScience.EncodingMaps.lookupFirst
              ((source, value) :: rest) v with
            | some u => Bool.eqB u w
            | none => !w)
          rw [SFT.InformationScience.EncodingMaps.lookupFirst.eq_2, if_neg hsource]
          rw [Nat.eqBNe v source (fun hc => hsource hc.symm)]
          exact litB_matches_lookupFirst rest v w

/-- Soundness: whenever the canonical decider answers true, the canonical
candidate is an explicit witness row satisfying every clause. -/
theorem sound :
    ∀ (cs : List (List (Nat × Bool))),
      cnfDecide cs = true → ∃ b, satP b cs
  | cs, h => by
      refine ⟨dedup (canonRow cs), ?_⟩
      unfold satP
      intro c hc
      have hsat : clauseB (dedup (canonRow cs)) c = true :=
        allB_inv (clauseB (dedup (canonRow cs))) cs h c hc
      unfold clauseB at hsat
      obtain ⟨lit, hmem, hl⟩ :=
        anyB_inv (Nat × Bool) (fun z => litB (dedup (canonRow cs)) z.1 z.2) c hsat
      exact ⟨lit, hmem, hl⟩

/-- Canonical completeness: if the canonical candidate itself satisfies the
formula, the decider answers true. (The full classical converse — any witness
row forces the canonical candidate — fails for the greedy candidate; the
complete cs-only decision is `cnfSearch` below.) -/
theorem canonicalComplete :
    ∀ (cs : List (List (Nat × Bool))),
      satP (dedup (canonRow cs)) cs → cnfDecide cs = true
  | cs, h => by
      unfold cnfDecide
      refine allB_true (clauseB (dedup (canonRow cs))) cs ?_
      intro c hc
      obtain ⟨lit, hmem, hl⟩ := h c hc
      exact anyB_true (Nat × Bool) (fun z => litB (dedup (canonRow cs)) z.1 z.2)
        c lit hmem hl

theorem decide_iff_canonical :
    ∀ (cs : List (List (Nat × Bool))),
      (cnfDecide cs = true ↔ satP (dedup (canonRow cs)) cs) := fun cs =>
  Iff.intro
    (fun h => by
      unfold satP
      intro c hc
      have hsat : clauseB (dedup (canonRow cs)) c = true :=
        allB_inv (clauseB (dedup (canonRow cs))) cs h c hc
      unfold clauseB at hsat
      obtain ⟨lit, hmem, hl⟩ :=
        anyB_inv (Nat × Bool) (fun z => litB (dedup (canonRow cs)) z.1 z.2) c hsat
      exact ⟨lit, hmem, hl⟩)
    (fun h => canonicalComplete cs h)

/-- The Prop/Bool bridges for an arbitrary row. -/
theorem satP_of_satB :
    ∀ (b : List (Nat × Bool)) (cs : List (List (Nat × Bool))),
      satB b cs = true → satP b cs
  | b, [], h => by
      intro c hc
      cases hc
  | b, c :: rest, h => by
      unfold satB at h
      unfold allB at h
      obtain ⟨hc, hrest⟩ := andElim (clauseB b c) (allB (clauseB b) rest) h
      unfold clauseB at hc
      obtain ⟨lit, hmem, hl⟩ := anyB_inv (Nat × Bool) (fun z => litB b z.1 z.2) c hc
      intro d hd
      cases hd with
      | head => exact ⟨lit, hmem, hl⟩
      | tail hd' => exact satP_of_satB b rest hrest d hd'

theorem satB_of_satP :
    ∀ (b : List (Nat × Bool)) (cs : List (List (Nat × Bool))),
      satP b cs → satB b cs = true
  | b, [], h => rfl
  | b, c :: rest, h => by
      unfold satB
      refine andIntro (clauseB b c) (allB (clauseB b) rest) ?_ ?_
      · unfold clauseB
        obtain ⟨lit, hmem, hl⟩ := h c Mem2.head
        exact anyB_true (Nat × Bool) (fun z => litB b z.1 z.2) c lit hmem hl
      · exact satB_of_satP b rest (fun d hd => h d (Mem2.tail hd))

/-- Structural length accounting supporting the runtime bound: the canonical
row commits at most one literal per clause, and deduplication only shrinks. -/
def mylen {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => Nat.succ (mylen xs)

def totalLits : List (List (Nat × Bool)) → Nat
  | [] => 0
  | c :: rest => mylen c + totalLits rest

theorem dropLen :
    ∀ (v : Nat) (xs : List (Nat × Bool)), mylen (dropVar v xs) ≤ mylen xs
  | _, [] => Nat.le_refl _
  | v, l :: xs => by
      unfold dropVar
      cases Nat.eqB v l.1 with
      | true => exact Nat.le_trans (dropLen v xs) (Nat.le_succ (mylen xs))
      | false => exact Nat.succ_le_succ (dropLen v xs)

theorem keepLen :
    ∀ (row : List (Nat × Bool)), mylen (dedup row) ≤ mylen row
  | [] => Nat.le_refl _
  | l :: xs => by
      unfold dedup keepFirst
      exact Nat.succ_le_succ (dropLen l.1 xs)

theorem canonLen :
    ∀ (cs : List (List (Nat × Bool))),
      mylen (canonRow cs) ≤ mylen cs
  | [] => Nat.le_refl _
  | [] :: rest =>
      Nat.le_trans (canonLen rest) (Nat.le_succ (mylen rest))
  | (lit :: _) :: rest =>
      Nat.succ_le_succ (canonLen rest)

/-- Search layer: the complete cs-only decision procedure. Candidate rows are
exactly the sublists of the formula's own literal list. -/
def appendL {α : Type} : List α → List α → List α
  | [], ys => ys
  | x :: xs, ys => x :: appendL xs ys

def mapB {α β : Type} (f : α → β) : List α → List β
  | [] => []
  | x :: xs => f x :: mapB f xs

def filterB {α : Type} (p : α → Bool) : List α → List α
  | [] => []
  | x :: xs =>
      match p x with
      | true => x :: filterB p xs
      | false => filterB p xs

def catAll : List (List (Nat × Bool)) → List (Nat × Bool)
  | [] => []
  | c :: rest => appendL c (catAll rest)

def sublists : List (Nat × Bool) → List (List (Nat × Bool))
  | [] => [[]]
  | l :: xs => appendL (sublists xs) (mapB (fun r => l :: r) (sublists xs))

/-- Additive powers of two: the exact enumeration size of `sublists`. -/
def pow2A : Nat → Nat
  | 0 => 1
  | k + 1 => pow2A k + pow2A k

theorem succAdd : ∀ (m n : Nat), Nat.succ m + n = Nat.succ (m + n)
  | m, 0 => rfl
  | m, n + 1 => congrArg Nat.succ (succAdd m n)

theorem zeroAdd : ∀ (n : Nat), 0 + n = n
  | 0 => rfl
  | n + 1 => congrArg Nat.succ (zeroAdd n)

theorem appendLen (α : Type) :
    ∀ (a b : List α), mylen (appendL a b) = mylen a + mylen b
  | [], b => (zeroAdd (mylen b)).symm
  | a :: as, b =>
      Eq.trans (congrArg Nat.succ (appendLen α as b))
        (succAdd (mylen as) (mylen b)).symm

theorem mapLen (α β : Type) :
    ∀ (f : α → β) (xs : List α), mylen (mapB f xs) = mylen xs
  | f, [] => rfl
  | f, x :: xs => congrArg Nat.succ (mapLen α β f xs)

theorem searchLen :
    ∀ (xs : List (Nat × Bool)), mylen (sublists xs) = pow2A (mylen xs)
  | [] => rfl
  | l :: xs =>
      Eq.trans (appendLen (List (Nat × Bool)) (sublists xs)
        (mapB (fun r => l :: r) (sublists xs)))
        (Eq.trans
          (congrArg (fun u => u + mylen (mapB (fun r => l :: r) (sublists xs)))
            (searchLen xs))
          (congrArg (Nat.add (pow2A (mylen xs)))
            (Eq.trans (mapLen (List (Nat × Bool)) (List (Nat × Bool))
              (fun r => l :: r) (sublists xs)) (searchLen xs))))

theorem memAppendL (α : Type) :
    ∀ (a : α) (xs ys : List α), Mem a xs → Mem a (appendL xs ys)
  | a, [], ys, hmem => by cases hmem
  | a, x :: xs, ys, hmem => by
      unfold appendL
      cases hmem with
      | head => exact Mem.head
      | tail hmem' => exact Mem.tail (memAppendL α a xs ys hmem')

theorem memAppendR (α : Type) :
    ∀ (a : α) (xs ys : List α), Mem a ys → Mem a (appendL xs ys)
  | a, [], ys, hmem => hmem
  | a, x :: xs, ys, hmem => by
      unfold appendL
      exact Mem.tail (memAppendR α a xs ys hmem)

theorem memMapB (α β : Type) :
    ∀ (f : α → β) (a : α) (xs : List α), Mem a xs → Mem (f a) (mapB f xs)
  | f, a, [], hmem => by cases hmem
  | f, a, x :: xs, hmem => by
      unfold mapB
      cases hmem with
      | head => exact Mem.head
      | tail hmem' => exact Mem.tail (memMapB α β f a xs hmem')

/-- The filtered literal list is always one of the enumerated candidates. -/
theorem memSublistsFilter :
    ∀ (p : (Nat × Bool) → Bool) (ys : List (Nat × Bool)),
      Mem (filterB p ys) (sublists ys)
  | p, [] => Mem.head
  | p, l :: ys => by
      unfold sublists filterB
      cases h : p l with
      | true =>
          exact memAppendR (List (Nat × Bool)) (l :: filterB p ys) (sublists ys)
            (mapB (fun r => l :: r) (sublists ys))
            (memMapB (List (Nat × Bool)) (List (Nat × Bool)) (fun r => l :: r)
              (filterB p ys) (sublists ys) (memSublistsFilter p ys))
      | false =>
          exact memAppendL (List (Nat × Bool)) (filterB p ys) (sublists ys)
            (mapB (fun r => l :: r) (sublists ys))
            (memSublistsFilter p ys)

theorem memCatAll :
    ∀ (cs : List (List (Nat × Bool))) (cl : List (Nat × Bool)),
      Mem2 cl cs →
      ∀ (e : Nat × Bool), Mem e cl → Mem e (catAll cs)
  | [], cl, h, e, hmem => by cases h
  | c :: rest, cl, h, e, hmem => by
      unfold catAll
      cases h with
      | head => exact memAppendL (Nat × Bool) e c (catAll rest) hmem
      | tail h' =>
          exact memAppendR (Nat × Bool) e c (catAll rest)
            (memCatAll rest cl h' e hmem)

theorem filterMemTrue (α : Type) :
    ∀ (p : α → Bool) (e : α) (xs : List α),
      Mem e xs → p e = true → Mem e (filterB p xs)
  | p, e, [], hmem, hp => by cases hmem
  | p, e, x :: xs, hmem, hp => by
      unfold filterB
      cases hmem with
      | head =>
          cases h : p e with
          | true => exact Mem.head
          | false =>
              rw [h] at hp
              exact absurd hp (by intro hh; cases hh)
      | tail hmem' =>
          cases h : p x with
          | true =>
              show Mem e (x :: filterB p xs)
              exact Mem.tail (filterMemTrue α p e xs hmem' hp)
          | false =>
              show Mem e (filterB p xs)
              exact filterMemTrue α p e xs hmem' hp

theorem filterMemPred (α : Type) :
    ∀ (p : α → Bool) (e : α) (xs : List α),
      Mem e (filterB p xs) → p e = true
  | p, e, [], hmem => by cases hmem
  | p, e, x :: xs, hmem => by
      unfold filterB at hmem
      cases h : p x with
      | true =>
          rw [h] at hmem
          cases hmem with
          | head => exact h
          | tail hmem' => exact filterMemPred α p e xs hmem'
      | false =>
          rw [h] at hmem
          exact filterMemPred α p e xs hmem

/-- Small witnesses: whenever some row satisfies the formula, a satisfying
row exists among the formula's own literals, kept in literal-list order and
filtered to the readings the original row actually used. -/
theorem filterSatisfies :
    ∀ (b : List (Nat × Bool)) (cs : List (List (Nat × Bool))),
      satP b cs →
      satP (filterB (fun e => litB b e.1 e.2) (catAll cs)) cs :=
  fun b cs h => by
    intro d hd
    obtain ⟨e, hmem, he⟩ := h d hd
    refine ⟨e, hmem, litBTransfer (filterB (fun x => litB b x.1 x.2) (catAll cs))
      b e.1 e.2 he ?_ ?_⟩
    · intro e' hem'
      exact filterMemPred (Nat × Bool) (fun x => litB b x.1 x.2) e' (catAll cs) hem'
    · exact filterMemTrue (Nat × Bool) (fun x => litB b x.1 x.2) e (catAll cs)
        (memCatAll cs d hd e hmem) he

/-- The complete cs-only search decider: tries the canonical filtered
candidate rows, enumerated structurally. -/
def cnfSearch (cs : List (List (Nat × Bool))) : Bool :=
  anyB (fun b => satB b cs) (sublists (catAll cs))

theorem searchSound :
    ∀ (cs : List (List (Nat × Bool))),
      cnfSearch cs = true → ∃ b, satP b cs := fun cs h => by
      unfold cnfSearch at h
      obtain ⟨b, hmem, hb⟩ :=
        anyB_inv (List (Nat × Bool)) (fun r => satB r cs) (sublists (catAll cs)) h
      exact ⟨b, satP_of_satB b cs hb⟩

theorem searchComplete :
    ∀ (cs : List (List (Nat × Bool))),
      (∃ b, satP b cs) → cnfSearch cs = true := fun cs hex => by
      obtain ⟨b, hb⟩ := hex
      unfold cnfSearch
      exact anyB_true (List (Nat × Bool)) (fun r => satB r cs) (sublists (catAll cs))
        (filterB (fun e => litB b e.1 e.2) (catAll cs))
        (memSublistsFilter (fun e => litB b e.1 e.2) (catAll cs))
        (satB_of_satP (filterB (fun e => litB b e.1 e.2) (catAll cs)) cs
          (filterSatisfies b cs hb))

theorem iff_search :
    ∀ (cs : List (List (Nat × Bool))),
      (cnfSearch cs = true ↔ ∃ b, satP b cs) := fun cs =>
  Iff.intro (searchSound cs) (fun h => searchComplete cs h)

/-- Genuine step-count accounting for the search layer: the candidate
enumeration has exactly `pow2A` many rows — the honest `2^L` family bound for
the complete decision, against the polynomial `canonLen`/`keepLen` size
bounds of the canonical candidate check. -/
theorem searchCandidates :
    ∀ (cs : List (List (Nat × Bool))),
      mylen (sublists (catAll cs)) = pow2A (mylen (catAll cs)) :=
  fun cs => searchLen (catAll cs)

end SFT.EchoContributions.CnfSatDecider
