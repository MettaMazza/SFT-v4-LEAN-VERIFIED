import SFT.Foundation.ExactOperations
import SFT.Host.IntegerEquality

/-!
  SFT.EchoContributions.Prelude

  Zero-axiom (`Lean.collectAxioms = []`), zero-free-parameter constructive algebra,
  bounded-census, and SFT-carrier bridge prelude for `SFT.EchoContributions.*`.

  Built directly on sealed `SFT.Foundation.ExactOperations`, `SFT.Foundation.FractionReduction`,
  and `SFT.Host.IntegerEquality` (`differenceCases`, `addParts`, `subtractParts`, `times`, `balance`).

  Provides (all kernel-verified with literally `[]` axioms):
  1. Zero-axiom `Nat` & `Int` structural equality (`natEq`, `intEq`, plus `open scoped SFT.Host.IntegerEquality`).
  2. Zero-axiom structural list & bounded-census helpers (`listAll`, `listAll_mem`, `forallUpTo`, `forallUpTo_sound`, `natRange`).
  3. Complete zero-axiom `Nat` semiring & `Int` commutative-ring law library (`nat_add_mul`, `nat_mul_assoc`,
     `int_add_comm`, `int_add_assoc`, `int_mul_comm`, `int_mul_assoc`, `int_mul_add`, `int_add_mul`,
     `int_zero_add`, `int_mul_one`, `int_zero_mul`, `int_neg_mul`, `int_neg_add`, `int_sub_self`).
  4. Zero-axiom reflective `Int` polynomial normalizer (`IExpr`, `normIExpr`, `eval_normIExpr`, `int_ring_eq`):
     proves arbitrary polynomial identities over `Int` (including general Cassini-type steps) by `rfl` with `[]` axioms.
  5. Sealed SFT carrier bridges (`toSFTPositiveFraction`, `toSFTPositiveFraction_val`).
-/

namespace SFT.EchoContributions.Prelude
open SFT.Foundation.ExactOperations
open SFT.Foundation.FractionReduction (mulAssoc)
open SFT.Host.IntegerEquality (differenceCases addParts subtractParts times balance)

/-! ## 1. Zero-axiom structural Nat/Int equality (explicit non-overlapping cases, 0 propext) -/

def natEq : Nat → Nat → Bool
  | 0, 0 => true
  | 0, _ + 1 => false
  | _ + 1, 0 => false
  | n + 1, m + 1 => natEq n m

theorem natEq_refl (n : Nat) : natEq n n = true := by
  induction n with
  | zero => rfl
  | succ _ ih => exact ih

theorem natEq_eq : ∀ {a b : Nat}, natEq a b = true → a = b
  | 0, 0, _ => rfl
  | 0, _ + 1, h => by cases h
  | _ + 1, 0, h => by cases h
  | _ + 1, _ + 1, h => congrArg Nat.succ (natEq_eq h)

theorem natEq_true_iff (a b : Nat) : natEq a b = true ↔ a = b :=
  ⟨natEq_eq, fun h => by cases h; exact natEq_refl a⟩

def intEq : Int → Int → Bool
  | .ofNat a, .ofNat b => natEq a b
  | .ofNat _, .negSucc _ => false
  | .negSucc _, .ofNat _ => false
  | .negSucc a, .negSucc b => natEq a b

theorem intEq_refl : ∀ (x : Int), intEq x x = true
  | .ofNat a => natEq_refl a
  | .negSucc a => natEq_refl a

theorem intEq_eq : ∀ {a b : Int}, intEq a b = true → a = b
  | .ofNat _, .ofNat _, h => congrArg Int.ofNat (natEq_eq h)
  | .ofNat _, .negSucc _, h => by cases h
  | .negSucc _, .ofNat _, h => by cases h
  | .negSucc _, .negSucc _, h => congrArg Int.negSucc (natEq_eq h)

theorem intEq_true_iff (a b : Int) : intEq a b = true ↔ a = b :=
  ⟨intEq_eq, fun h => by cases h; exact intEq_refl a⟩

def natLtB : Nat → Nat → Bool
  | 0, 0 => false
  | 0, _ + 1 => true
  | _ + 1, 0 => false
  | a + 1, b + 1 => natLtB a b

/-! ## 2. Zero-axiom structural List & bounded-census helpers -/

def listAll {α : Type} (p : α → Bool) : List α → Bool
  | [] => true
  | x :: xs => match p x with | true => listAll p xs | false => false

theorem listAll_nil {α : Type} (p : α → Bool) : listAll p [] = true := rfl

theorem listAll_cons {α : Type} (p : α → Bool) (x : α) (xs : List α) :
    listAll p (x :: xs) = true ↔ p x = true ∧ listAll p xs = true := by
  cases hx : p x with
  | false =>
    constructor
    · intro h; simp only [listAll, hx] at h; cases h
    · intro h; cases h.1
  | true =>
    constructor
    · intro h; simp only [listAll, hx] at h; exact ⟨rfl, h⟩
    · intro h; simp only [listAll, hx]; exact h.2

theorem listAll_mem {α : Type} {p : α → Bool} {xs : List α} (h : listAll p xs = true) :
    ∀ {x : α}, x ∈ xs → p x = true := by
  induction xs with
  | nil => intro x hx; cases hx
  | cons y ys ih =>
    have hsplit := (listAll_cons p y ys).mp h
    intro x hx
    cases hx with
    | head => exact hsplit.1
    | tail _ hmem => exact ih hsplit.2 hmem

/-- `forallUpTo n p` checks `p 0 && p 1 && ... && p (n - 1)` structurally with zero axioms. -/
def forallUpTo : Nat → (Nat → Bool) → Bool
  | 0, _ => true
  | n + 1, p => match p n with | true => forallUpTo n p | false => false

theorem forallUpTo_sound : ∀ {n : Nat} {p : Nat → Bool},
    forallUpTo n p = true → ∀ k, k < n → p k = true
  | 0, _, _, _, hk => absurd hk (Nat.not_lt_zero _)
  | n + 1, p, h, k, hk => by
    cases hpn : p n with
    | false =>
      simp only [forallUpTo, hpn] at h
      cases h
    | true =>
      simp only [forallUpTo, hpn] at h
      cases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hk) with
      | inl heq => rw [heq]; exact hpn
      | inr hlt => exact forallUpTo_sound h k hlt

def natRangeAux : Nat → List Nat → List Nat
  | 0, acc => acc
  | n + 1, acc => natRangeAux n (n :: acc)

def natRange (n : Nat) : List Nat := natRangeAux n []

/-! ## 3. Zero-axiom Nat & Int commutative-ring laws (via SFT.Host.IntegerEquality) -/

theorem nat_mul_assoc (a b c : Nat) : a * b * c = a * (b * c) := mulAssoc a b c

theorem nat_add_mul (a b c : Nat) : (a + b) * c = a * c + b * c := by
  rw [Nat.mul_comm (a + b) c, Nat.mul_add, Nat.mul_comm c a, Nat.mul_comm c b]

theorem nat_mul_add (a b c : Nat) : a * (b + c) = a * b + a * c := Nat.mul_add a b c

theorem nat_mul_left_comm (a b c : Nat) : a * (b * c) = b * (a * c) := by
  rw [← mulAssoc, Nat.mul_comm a b, mulAssoc]

theorem int_ofNat_add (a b : Nat) : Int.ofNat (a + b) = Int.ofNat a + Int.ofNat b := rfl
theorem int_ofNat_mul (a b : Nat) : Int.ofNat (a * b) = Int.ofNat a * Int.ofNat b := rfl
theorem int_sub_eq_add_neg (a b : Int) : a - b = a + -b := Int.sub_eq_add_neg

private theorem subNatNat_zero : Int.subNatNat 0 0 = (0 : Int) := rfl
private theorem subNatNat_one : Int.subNatNat 1 0 = (1 : Int) := rfl

theorem int_zero_add (a : Int) : 0 + a = a := by
  apply differenceCases (fun x => 0 + x = x) _ a
  intro p q
  rw [← subNatNat_zero, addParts, Nat.zero_add, Nat.zero_add]

private theorem neg_subNatNat (p q : Nat) : -(Int.subNatNat p q) = Int.subNatNat q p := by
  have h := subtractParts 0 0 p q
  rw [subNatNat_zero, Int.sub_eq_add_neg, int_zero_add, Nat.zero_add, Nat.zero_add] at h
  exact h

theorem int_add_zero (a : Int) : a + 0 = a := Int.add_zero a

theorem int_add_comm (a b : Int) : a + b = b + a := by
  apply differenceCases (fun x => x + b = b + x) _ a
  intro p q
  apply differenceCases (fun y => Int.subNatNat p q + y = y + Int.subNatNat p q) _ b
  intro r s
  rw [addParts, addParts, Nat.add_comm p r, Nat.add_comm q s]

theorem int_add_assoc (a b c : Int) : (a + b) + c = a + (b + c) := by
  apply differenceCases (fun x => (x + b) + c = x + (b + c)) _ a
  intro p q
  apply differenceCases (fun y => (Int.subNatNat p q + y) + c = Int.subNatNat p q + (y + c)) _ b
  intro r s
  apply differenceCases (fun z => (Int.subNatNat p q + Int.subNatNat r s) + z = Int.subNatNat p q + (Int.subNatNat r s + z)) _ c
  intro u v
  rw [addParts, addParts, addParts, addParts, Nat.add_assoc, Nat.add_assoc]

theorem int_zero_mul (a : Int) : 0 * a = 0 := by
  apply differenceCases (fun x => 0 * x = 0) _ a
  intro p q
  rw [← subNatNat_zero, times, Nat.zero_mul, Nat.zero_mul]

theorem int_mul_zero (a : Int) : a * 0 = 0 := Int.mul_zero a

theorem int_one_mul (a : Int) : 1 * a = a := Int.one_mul a

theorem int_mul_one (a : Int) : a * 1 = a := by
  apply differenceCases (fun x => x * 1 = x) _ a
  intro p q
  rw [← subNatNat_one, times, Nat.mul_one, Nat.mul_zero, Nat.mul_zero, Nat.mul_one, Nat.add_zero, Nat.zero_add]

theorem int_mul_comm (a b : Int) : a * b = b * a := by
  apply differenceCases (fun x => x * b = b * x) _ a
  intro p q
  apply differenceCases (fun y => Int.subNatNat p q * y = y * Int.subNatNat p q) _ b
  intro r s
  rw [times, times]
  apply balance
  conv => lhs; simp only [Nat.mul_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  conv => rhs; simp only [Nat.mul_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem int_mul_assoc (a b c : Int) : (a * b) * c = a * (b * c) := by
  apply differenceCases (fun x => (x * b) * c = x * (b * c)) _ a
  intro p q
  apply differenceCases (fun y => (Int.subNatNat p q * y) * c = Int.subNatNat p q * (y * c)) _ b
  intro r s
  apply differenceCases (fun z => (Int.subNatNat p q * Int.subNatNat r s) * z = Int.subNatNat p q * (Int.subNatNat r s * z)) _ c
  intro u v
  rw [times, times, times, times]
  apply balance
  conv => lhs; simp only [nat_add_mul, Nat.mul_add, mulAssoc, Nat.mul_comm, nat_mul_left_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  conv => rhs; simp only [nat_add_mul, Nat.mul_add, mulAssoc, Nat.mul_comm, nat_mul_left_comm, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem int_mul_add (a b c : Int) : a * (b + c) = a * b + a * c := by
  apply differenceCases (fun x => x * (b + c) = x * b + x * c) _ a
  intro p q
  apply differenceCases (fun y => Int.subNatNat p q * (y + c) = Int.subNatNat p q * y + Int.subNatNat p q * c) _ b
  intro r s
  apply differenceCases (fun z => Int.subNatNat p q * (Int.subNatNat r s + z) = Int.subNatNat p q * Int.subNatNat r s + Int.subNatNat p q * z) _ c
  intro u v
  rw [addParts, times, times, times, addParts]
  apply balance
  conv => lhs; simp only [Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  conv => rhs; simp only [Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem int_add_mul (a b c : Int) : (a + b) * c = a * c + b * c := by
  rw [int_mul_comm (a + b) c, int_mul_add, int_mul_comm c a, int_mul_comm c b]

theorem int_neg_mul (a b : Int) : (-a) * b = -(a * b) := by
  apply differenceCases (fun x => (-x) * b = -(x * b)) _ a
  intro p q
  apply differenceCases (fun y => (-(Int.subNatNat p q)) * y = -(Int.subNatNat p q * y)) _ b
  intro r s
  rw [neg_subNatNat, times, times, neg_subNatNat, Nat.add_comm (q * r) (p * s), Nat.add_comm (q * s) (p * r)]

theorem int_mul_neg (a b : Int) : a * (-b) = -(a * b) := by
  rw [int_mul_comm a (-b), int_neg_mul, int_mul_comm b a]

theorem int_neg_add (a b : Int) : -(a + b) = -a + -b := by
  apply differenceCases (fun x => -(x + b) = -x + -b) _ a
  intro p q
  apply differenceCases (fun y => -(Int.subNatNat p q + y) = -(Int.subNatNat p q) + -y) _ b
  intro r s
  rw [addParts, neg_subNatNat, neg_subNatNat, neg_subNatNat, addParts]

theorem int_sub_self (a : Int) : a - a = 0 := by
  apply differenceCases (fun x => x - x = 0) _ a
  intro p q
  rw [subtractParts, ← subNatNat_zero]
  apply balance
  rw [Nat.add_zero, Nat.zero_add, Nat.add_comm]

/-! ## 4. Zero-axiom Reflective Polynomial Normalizer over Int (`int_ring_eq`)

Proves ANY polynomial identity over `Int` with literally `[]` kernel axioms via `rfl`
on canonical sorted sums of monomials (`List (Int × List Nat)`). -/

set_option genInjectivity false in
inductive IExpr where
  | const : Int → IExpr
  | var : Nat → IExpr
  | add : IExpr → IExpr → IExpr
  | sub : IExpr → IExpr → IExpr
  | mul : IExpr → IExpr → IExpr
  | neg : IExpr → IExpr

def evalIExpr (ρ : Nat → Int) : IExpr → Int
  | .const c => c
  | .var i => ρ i
  | .add a b => evalIExpr ρ a + evalIExpr ρ b
  | .sub a b => evalIExpr ρ a - evalIExpr ρ b
  | .mul a b => evalIExpr ρ a * evalIExpr ρ b
  | .neg a => -(evalIExpr ρ a)

def evalVars (ρ : Nat → Int) : List Nat → Int
  | [] => 1
  | v :: vs => ρ v * evalVars ρ vs

def evalPoly (ρ : Nat → Int) : List (Int × List Nat) → Int
  | [] => 0
  | (c, vs) :: rest => c * evalVars ρ vs + evalPoly ρ rest

def insertVar (v : Nat) : List Nat → List Nat
  | [] => [v]
  | w :: ws => match natLtB v w with | true => v :: w :: ws | false => w :: insertVar v ws

theorem evalVars_insert (ρ : Nat → Int) (v : Nat) : ∀ (ws : List Nat),
    evalVars ρ (insertVar v ws) = ρ v * evalVars ρ ws
  | [] => rfl
  | w :: ws => by
    change evalVars ρ (match natLtB v w with | true => v :: w :: ws | false => w :: insertVar v ws) = _
    cases h : natLtB v w with
    | true => rfl
    | false =>
      change ρ w * evalVars ρ (insertVar v ws) = ρ v * (ρ w * evalVars ρ ws)
      rw [evalVars_insert ρ v ws, ← int_mul_assoc, int_mul_comm (ρ w) (ρ v), int_mul_assoc]

def mergeVars : List Nat → List Nat → List Nat
  | [], ys => ys
  | x :: xs, ys => insertVar x (mergeVars xs ys)

theorem evalVars_merge (ρ : Nat → Int) : ∀ (xs ys : List Nat),
    evalVars ρ (mergeVars xs ys) = evalVars ρ xs * evalVars ρ ys
  | [], ys => by
    change evalVars ρ ys = 1 * evalVars ρ ys
    exact (int_one_mul _).symm
  | x :: xs, ys => by
    change evalVars ρ (insertVar x (mergeVars xs ys)) = (ρ x * evalVars ρ xs) * evalVars ρ ys
    rw [evalVars_insert, evalVars_merge, int_mul_assoc]

set_option genInjectivity false in
inductive Ord3 where
  | lt | eq | gt

/-- Total lexicographic ordering on variable lists. -/
def cmpVars : List Nat → List Nat → Ord3
  | [], [] => .eq
  | [], _ :: _ => .lt
  | _ :: _, [] => .gt
  | x :: xs, y :: ys =>
    match natEq x y with
    | true => cmpVars xs ys
    | false => match natLtB x y with | true => .lt | false => .gt

theorem cmpVars_eq (xs ys : List Nat) (h : cmpVars xs ys = .eq) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons _ _ => cases h
  | cons x xs ih =>
    cases ys with
    | nil => cases h
    | cons y ys =>
      change (match natEq x y with | true => cmpVars xs ys | false => match natLtB x y with | true => Ord3.lt | false => Ord3.gt) = .eq at h
      cases heq : natEq x y with
      | true =>
        rw [heq] at h
        rw [natEq_eq heq, ih ys h]
      | false =>
        rw [heq] at h
        cases hlt : natLtB x y with
        | true => rw [hlt] at h; cases h
        | false => rw [hlt] at h; cases h

def addTerm (c : Int) (vs : List Nat) : List (Int × List Nat) → List (Int × List Nat)
  | [] => match intEq c 0 with | true => [] | false => [(c, vs)]
  | (c', vs') :: rest =>
    match cmpVars vs vs' with
    | .lt => match intEq c 0 with | true => (c', vs') :: rest | false => (c, vs) :: (c', vs') :: rest
    | .eq =>
      let s := c + c'
      match intEq s 0 with | true => rest | false => (s, vs') :: rest
    | .gt => (c', vs') :: addTerm c vs rest

theorem evalPoly_addTerm (ρ : Nat → Int) (c : Int) (vs : List Nat) : ∀ (p : List (Int × List Nat)),
    evalPoly ρ (addTerm c vs p) = c * evalVars ρ vs + evalPoly ρ p
  | [] => by
    change evalPoly ρ (match intEq c 0 with | true => [] | false => [(c, vs)]) = c * evalVars ρ vs + 0
    cases hc : intEq c 0 with
    | true =>
      change 0 = c * evalVars ρ vs + 0
      rw [intEq_eq hc, int_zero_mul, int_add_zero]
    | false => rfl
  | (c', vs') :: rest => by
    change evalPoly ρ (match cmpVars vs vs' with
      | .lt => match intEq c 0 with | true => (c', vs') :: rest | false => (c, vs) :: (c', vs') :: rest
      | .eq => match intEq (c + c') 0 with | true => rest | false => (c + c', vs') :: rest
      | .gt => (c', vs') :: addTerm c vs rest) = c * evalVars ρ vs + (c' * evalVars ρ vs' + evalPoly ρ rest)
    cases hcmp : cmpVars vs vs' with
    | lt =>
      cases hc : intEq c 0 with
      | true =>
        change c' * evalVars ρ vs' + evalPoly ρ rest = c * evalVars ρ vs + (c' * evalVars ρ vs' + evalPoly ρ rest)
        rw [intEq_eq hc, int_zero_mul, int_zero_add]
      | false => rfl
    | eq =>
      have hveq : vs = vs' := cmpVars_eq vs vs' hcmp
      cases hs : intEq (c + c') 0 with
      | true =>
        change evalPoly ρ rest = c * evalVars ρ vs + (c' * evalVars ρ vs' + evalPoly ρ rest)
        rw [hveq, ← int_add_assoc, ← int_add_mul, intEq_eq hs, int_zero_mul, int_zero_add]
      | false =>
        change (c + c') * evalVars ρ vs' + evalPoly ρ rest = c * evalVars ρ vs + (c' * evalVars ρ vs' + evalPoly ρ rest)
        rw [hveq, ← int_add_assoc, ← int_add_mul]
    | gt =>
      change c' * evalVars ρ vs' + evalPoly ρ (addTerm c vs rest) = c * evalVars ρ vs + (c' * evalVars ρ vs' + evalPoly ρ rest)
      rw [evalPoly_addTerm, ← int_add_assoc, int_add_comm (c' * evalVars ρ vs') (c * evalVars ρ vs), int_add_assoc]

def addPoly : List (Int × List Nat) → List (Int × List Nat) → List (Int × List Nat)
  | [], q => q
  | (c, vs) :: rest, q => addTerm c vs (addPoly rest q)

theorem evalPoly_addPoly (ρ : Nat → Int) : ∀ (p q : List (Int × List Nat)),
    evalPoly ρ (addPoly p q) = evalPoly ρ p + evalPoly ρ q
  | [], q => by
    change evalPoly ρ q = 0 + evalPoly ρ q
    exact (int_zero_add _).symm
  | (c, vs) :: rest, q => by
    change evalPoly ρ (addTerm c vs (addPoly rest q)) = (c * evalVars ρ vs + evalPoly ρ rest) + evalPoly ρ q
    rw [evalPoly_addTerm, evalPoly_addPoly, int_add_assoc]

def negPoly : List (Int × List Nat) → List (Int × List Nat)
  | [] => []
  | (c, vs) :: rest => (-c, vs) :: negPoly rest

theorem evalPoly_negPoly (ρ : Nat → Int) : ∀ (p : List (Int × List Nat)),
    evalPoly ρ (negPoly p) = -(evalPoly ρ p)
  | [] => rfl
  | (c, vs) :: rest => by
    change (-c) * evalVars ρ vs + evalPoly ρ (negPoly rest) = -(c * evalVars ρ vs + evalPoly ρ rest)
    rw [evalPoly_negPoly, int_neg_mul, int_neg_add]

def mulTermPoly (c : Int) (vs : List Nat) : List (Int × List Nat) → List (Int × List Nat)
  | [] => []
  | (c', vs') :: rest => addTerm (c * c') (mergeVars vs vs') (mulTermPoly c vs rest)

theorem evalPoly_mulTermPoly (ρ : Nat → Int) (c : Int) (vs : List Nat) : ∀ (q : List (Int × List Nat)),
    evalPoly ρ (mulTermPoly c vs q) = (c * evalVars ρ vs) * evalPoly ρ q
  | [] => by
    change 0 = (c * evalVars ρ vs) * 0
    exact (int_mul_zero _).symm
  | (c', vs') :: rest => by
    change evalPoly ρ (addTerm (c * c') (mergeVars vs vs') (mulTermPoly c vs rest)) =
      (c * evalVars ρ vs) * (c' * evalVars ρ vs' + evalPoly ρ rest)
    rw [evalPoly_addTerm, evalPoly_mulTermPoly, evalVars_merge, int_mul_add]
    have hterm : (c * c') * (evalVars ρ vs * evalVars ρ vs') = (c * evalVars ρ vs) * (c' * evalVars ρ vs') := by
      rw [int_mul_assoc, int_mul_assoc]
      apply congrArg (c * ·)
      rw [← int_mul_assoc, int_mul_comm c' (evalVars ρ vs), int_mul_assoc]
    rw [hterm]

def mulPoly : List (Int × List Nat) → List (Int × List Nat) → List (Int × List Nat)
  | [], _ => []
  | (c, vs) :: rest, q => addPoly (mulTermPoly c vs q) (mulPoly rest q)

theorem evalPoly_mulPoly (ρ : Nat → Int) : ∀ (p q : List (Int × List Nat)),
    evalPoly ρ (mulPoly p q) = evalPoly ρ p * evalPoly ρ q
  | [], q => by
    change 0 = 0 * evalPoly ρ q
    exact (int_zero_mul _).symm
  | (c, vs) :: rest, q => by
    change evalPoly ρ (addPoly (mulTermPoly c vs q) (mulPoly rest q)) =
      (c * evalVars ρ vs + evalPoly ρ rest) * evalPoly ρ q
    rw [evalPoly_addPoly, evalPoly_mulTermPoly, evalPoly_mulPoly, int_add_mul]

def normIExpr : IExpr → List (Int × List Nat)
  | .const c => match intEq c 0 with | true => [] | false => [(c, [])]
  | .var i => [(1, [i])]
  | .add a b => addPoly (normIExpr a) (normIExpr b)
  | .sub a b => addPoly (normIExpr a) (negPoly (normIExpr b))
  | .mul a b => mulPoly (normIExpr a) (normIExpr b)
  | .neg a => negPoly (normIExpr a)

theorem eval_normIExpr (ρ : Nat → Int) : ∀ (e : IExpr),
    evalIExpr ρ e = evalPoly ρ (normIExpr e)
  | .const c => by
    change c = evalPoly ρ (match intEq c 0 with | true => [] | false => [(c, [])])
    cases hc : intEq c 0 with
    | true => exact intEq_eq hc
    | false =>
      change c = c * 1 + 0
      rw [int_mul_one, int_add_zero]
  | .var i => by
    change ρ i = 1 * (ρ i * 1) + 0
    rw [int_one_mul, int_mul_one, int_add_zero]
  | .add a b => by
    change evalIExpr ρ a + evalIExpr ρ b = evalPoly ρ (addPoly (normIExpr a) (normIExpr b))
    rw [evalPoly_addPoly, ← eval_normIExpr ρ a, ← eval_normIExpr ρ b]
  | .sub a b => by
    change evalIExpr ρ a - evalIExpr ρ b = evalPoly ρ (addPoly (normIExpr a) (negPoly (normIExpr b)))
    rw [evalPoly_addPoly, evalPoly_negPoly, ← eval_normIExpr ρ a, ← eval_normIExpr ρ b, int_sub_eq_add_neg]
  | .mul a b => by
    change evalIExpr ρ a * evalIExpr ρ b = evalPoly ρ (mulPoly (normIExpr a) (normIExpr b))
    rw [evalPoly_mulPoly, ← eval_normIExpr ρ a, ← eval_normIExpr ρ b]
  | .neg a => by
    change -(evalIExpr ρ a) = evalPoly ρ (negPoly (normIExpr a))
    rw [evalPoly_negPoly, ← eval_normIExpr ρ a]

/-- Zero-axiom reflective ring theorem: if two `IExpr` polynomial ASTs normalize identically,
    their `Int` evaluations are equal for EVERY assignment `ρ : Nat → Int` with `[]` axioms. -/
theorem int_ring_eq (ρ : Nat → Int) (a b : IExpr) (h : normIExpr a = normIExpr b) :
    evalIExpr ρ a = evalIExpr ρ b := by
  rw [eval_normIExpr, eval_normIExpr, h]

/-! ## 5. Sealed SFT Carrier Bridge (`SFT.Foundation.ExactOperations`) -/

/-- Lift any positive `Nat` ratio `(n, d)` into a canonical reduced SFT `PositiveFraction`. -/
def toSFTPositiveFraction (n d : Nat) (hn : 0 < n) (hd : 0 < d) : PositiveFraction :=
  normalizePositive n d hn hd

theorem toSFTPositiveFraction_val (n d : Nat) (hn : 0 < n) (hd : 0 < d) :
    n * (toSFTPositiveFraction n d hn hd).denominator =
      (toSFTPositiveFraction n d hn hd).numerator * d :=
  normalizedValuePreserved n d hn hd

end SFT.EchoContributions.Prelude
