import SFT.Host.BoundedRecursion
import SFT.MathematicsTranslation.GeneratedLaw
import SFT.Host.RationalArithmetic
import SFT.Host.ListIndex

open scoped SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false

namespace SFT.MathematicsTranslation.Arithmetic

def interval (a b : Nat) := List.range' a (b+1-a)
def divisors (n : Nat) := (interval 1 n).filter fun d => n % d == 0
def primes (b : Nat) := (interval 2 b).filter fun n => divisors n == [1,n]
def phi (n : Nat) := ((interval 1 n).filter fun k => Nat.gcd k n == 1).length

theorem exactProduct {n p : Nat} (hp : 1 < p) (h : n % p = 0) :
    p * (n/p) = n := by
  have eq := SFT.Host.NatFraction.remainder_add_mul_quotient n p (Nat.lt_trans Nat.zero_lt_one hp)
  rw [h, Nat.zero_add] at eq
  exact eq

theorem quotientPositive {n p : Nat} (hn : 0 < n) (hp : 1 < p) (h : n % p = 0) :
    0 < n/p := by
  apply Nat.pos_of_ne_zero
  intro zero
  have eq := exactProduct hp h
  rw [zero, Nat.mul_zero] at eq
  exact Nat.ne_of_gt hn eq.symm

theorem exactQuotientSmaller {n p : Nat} (hn : 0 < n) (hp : 1 < p) (h : n % p = 0) :
    n/p < n := by
  have lt := Nat.mul_lt_mul_of_pos_right hp (quotientPositive hn hp h)
  rw [Nat.one_mul, exactProduct hp h] at lt
  exact lt

private abbrev TrialState := Nat × {d : Nat // 2 ≤ d}
private def trialRank (s : TrialState) := s.1 + (s.1 + 1 - s.2.val)
private def trialStep (next : TrialState → List Nat) (s : TrialState) :=
  let n := s.1
  let d := s.2.val
  if 1 < n then
    if d ≤ n then
      if n % d == 0 then d :: next (n/d, s.2)
      else next (n, ⟨d+1, Nat.le_succ_of_le s.2.property⟩)
    else []
  else []

private theorem positiveDiff {a b : Nat} (h : b < a) : 0 < a - b := by
  induction b generalizing a with
  | zero => exact h
  | succ b ih =>
    cases a with
    | zero => exact False.elim (Nat.not_lt_zero _ h)
    | succ a => rw [Nat.succ_sub_succ]; exact ih (Nat.lt_of_succ_lt_succ h)

private theorem trialLocal (s : TrialState) (f g : TrialState → List Nat)
    (h : ∀ t, trialRank t < trialRank s → f t = g t) : trialStep f s = trialStep g s := by
  obtain ⟨n, ⟨d, hd⟩⟩ := s
  unfold trialStep
  dsimp only
  split
  next hn =>
    split
    next hb =>
      split
      next hit =>
        have lt := exactQuotientSmaller (Nat.lt_trans Nat.zero_lt_one hn) hd (Nat.eq_of_beq_eq_true hit)
        exact congrArg (d :: ·) (h _ (Nat.add_lt_add_of_lt_of_le lt
          (Nat.sub_le_sub_right (Nat.succ_le_succ (Nat.le_of_lt lt)) d)))
      next =>
        apply h
        apply Nat.add_lt_add_left
        exact Nat.pred_lt_of_lt (positiveDiff (Nat.lt_succ_of_le hb))
    next => rfl
  next => rfl

def trial (n d : Nat) (hd : 2 ≤ d) : List Nat :=
  SFT.Host.BoundedRecursion.run (fun _ => []) trialStep trialRank (n, ⟨d,hd⟩)

theorem trial_eq (n d : Nat) (hd : 2 ≤ d) :
    trial n d hd =
      (if _ : 1 < n then if _ : d ≤ n then
        if n % d == 0 then d :: trial (n/d) d hd
        else trial n (d+1) (Nat.le_succ_of_le hd)
      else [] else []) := by
  exact SFT.Host.BoundedRecursion.equation _ _ _ trialLocal _

def factors (n : Nat) := trial n 2 (by decide)

private def countDivisions : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, n, p => if n % p = 0 then 1 + countDivisions k (n/p) p else 0

private theorem countDivisions_stable (i j n p : Nat) (hn : 0 < n) (hp : 1 < p)
    (hi : n ≤ i) (hj : n ≤ j) : countDivisions i n p = countDivisions j n p := by
  induction i generalizing j n with
  | zero => exact False.elim (Nat.not_le_of_gt hn hi)
  | succ i ih =>
    cases j with
    | zero => exact False.elim (Nat.not_le_of_gt hn hj)
    | succ j =>
      by_cases h : n % p = 0
      · rw [countDivisions, countDivisions, ite_eq_left h, ite_eq_left h]
        have less := exactQuotientSmaller hn hp h
        exact congrArg (1 + ·) (ih j (n/p) (quotientPositive hn hp h)
          (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le less hi))
          (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le less hj)))
      · rw [countDivisions, countDivisions, ite_eq_right h, ite_eq_right h]

def valuation (n p : Nat) (_hn : 0 < n) (_hp : 1 < p) : Nat := countDivisions n n p

theorem valuation_unfold (n p : Nat) (hn : 0 < n) (hp : 1 < p) :
    valuation n p hn hp = if h : n % p = 0 then
      1 + valuation (n/p) p (quotientPositive hn hp h) hp else 0 := by
  cases n with
  | zero => exact False.elim (Nat.not_lt_zero _ hn)
  | succ n =>
    change countDivisions (n+1) (n+1) p = _
    by_cases h : (n+1) % p = 0
    · rw [countDivisions, ite_eq_left h, dite_eq_left h]
      exact congrArg (1 + ·) (countDivisions_stable _ _ _ _ (quotientPositive hn hp h) hp
        (Nat.le_of_lt_succ (exactQuotientSmaller hn hp h)) (Nat.le_refl _))
    · rw [countDivisions, ite_eq_right h, dite_eq_right h]

private def partitionStep (f : Nat × Nat → List (List Nat)) (s : Nat × Nat) :=
  if s.1 = 0 then [[]] else (interval s.2 s.1).flatMap fun k =>
    if 0 < k then (f (s.1-k,k)).map (k :: ·) else []

private theorem flatMapAgree {α β : Type} (xs : List α) (f g : α → List β)
    (h : ∀ x, f x = g x) : xs.flatMap f = xs.flatMap g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    change f a ++ xs.flatMap f = g a ++ xs.flatMap g
    rw [h, ih]

private theorem partitionLocal (s : Nat × Nat) (f g : Nat × Nat → List (List Nat))
    (h : ∀ t : Nat × Nat, t.1 < s.1 → f t = g t) : partitionStep f s = partitionStep g s := by
  unfold partitionStep
  split
  next => rfl
  next hn =>
    apply flatMapAgree
    intro k
    split
    next hk =>
      exact congrArg (List.map (k :: ·)) (h _ (Nat.sub_lt (Nat.pos_of_ne_zero hn) hk))
    next => rfl

def partitions (n least : Nat) : List (List Nat) :=
  SFT.Host.BoundedRecursion.run (fun _ => []) partitionStep Prod.fst (n, least)

theorem partitions_eq (n least : Nat) :
    partitions n least = if n = 0 then [[]] else
      (interval least n).flatMap fun k =>
        if 0 < k then (partitions (n-k) k).map (k :: ·) else [] :=
  SFT.Host.BoundedRecursion.equation _ _ _ partitionLocal _

private def quotients : Nat → Nat → Nat → List Nat
  | 0, _, _ => []
  | remaining+1, a, b =>
    if b = 0 then [] else a/b :: quotients remaining b (a%b)

private theorem quotients_stable (i j a b : Nat) (hi : b ≤ i) (hj : b ≤ j) :
    quotients i a b = quotients j a b := by
  induction i generalizing j a b with
  | zero =>
    cases Nat.eq_zero_of_le_zero hi
    cases j <;> rfl
  | succ i ih =>
    cases j with
    | zero =>
      cases Nat.eq_zero_of_le_zero hj
      rfl
    | succ j =>
      by_cases hz : b = 0
      · cases hz; rfl
      · rw [quotients, quotients, ite_eq_right hz, ite_eq_right hz]
        exact congrArg (List.cons (a/b)) (ih j b (a%b)
          (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Nat.mod_lt a (Nat.pos_of_ne_zero hz)) hi))
          (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Nat.mod_lt a (Nat.pos_of_ne_zero hz)) hj)))

def continuedFraction (a b : Nat) : List Nat := quotients b a b

theorem continuedFraction_unfold (a b : Nat) :
    continuedFraction a b = (if _ : b = 0 then [] else a/b :: continuedFraction b (a%b)) := by
  cases b with
  | zero => rfl
  | succ n =>
    exact congrArg (List.cons _) (quotients_stable n (a%(n+1)) (n+1) (a%(n+1))
      (Nat.le_of_lt_succ (Nat.mod_lt a (Nat.succ_pos n))) (Nat.le_refl _))

def sequence : List Nat :=
  (List.range 8).foldl (fun xs _ =>
    xs ++ [SFT.Host.ListIndex.get! xs.reverse 0 + SFT.Host.ListIndex.get! xs.reverse 1]) [1,1]

def pairs (m n : Nat) := (List.range m).flatMap fun a => (List.range n).map fun b => (a,b)

-- The initial 009 expression returns an empty list, distinct from None.
-- The initial 014 expression compares a function object itself with None.
set_option genInjectivity false in
inductive InitialObject where
  | listValue (xs : List Nat)
  | functionValue (f : Unit → Option Unit)
  | noneValue

theorem InitialObject.listValue.inj {a b} (h : InitialObject.listValue a = InitialObject.listValue b) : a = b := by
  cases h
  rfl

theorem InitialObject.listValue.inj_iff {a b} : InitialObject.listValue a = InitialObject.listValue b ↔ a = b :=
  ⟨InitialObject.listValue.inj, congrArg InitialObject.listValue⟩

theorem InitialObject.functionValue.inj {a b} (h : InitialObject.functionValue a = InitialObject.functionValue b) : a = b := by
  cases h
  rfl

theorem InitialObject.functionValue.inj_iff {a b} : InitialObject.functionValue a = InitialObject.functionValue b ↔ a = b :=
  ⟨InitialObject.functionValue.inj, congrArg InitialObject.functionValue⟩

def present : InitialObject → Bool
  | .noneValue => false
  | _ => true

def initial009 := present (.listValue [])
def initial014 := present (.functionValue fun _ => none)

-- The two later assignments replace the initial predicates before LawSpec construction.
def observation001 : Bool := interval 1 8 == [1,2,3,4,5,6,7,8]
def observation002 : Bool := (List.range 3 ++ List.range 5).length == 8
def observation003 : Bool := (pairs 3 4).length == 12
def observation004 : Bool := ((divisors 18).filter fun d => 24 % d == 0).getLast? == some 6 && Nat.lcm 18 24 == 72 && Nat.gcd 18 24 * Nat.lcm 18 24 == 18*24
def observation005 : Bool := 17 == 3*5+2 && decide (2 < 5)
def observation006 : Bool := primes 30 == [2,3,5,7,11,13,17,19,23,29]
def observation007 : Bool := (interval 2 100).all (fun n => (factors n).prod == n && (factors n).all fun p => (primes p).contains p)
def observation008 : Bool := (6:Rat)/8 == 3/4 && (1:Rat)/3 + 1/4 == 7/12
def observation009 : Bool := continuedFraction 355 113 == [3,7,16]
def observation010 : Bool := 17%5 == 2%5 && 18%5 != 2%5
def observation011 : Bool := ((interval 1 105).filter fun x => x%3 == 2 && x%5 == 3 && x%7 == 2) == [23]
def observation012 : Bool := valuation 40 2 (by decide) (by decide) == 3 && valuation 81 3 (by decide) (by decide) == 4
def observation013 : Bool := ((interval 1 7).map fun x => (x,8-x)).length == 7 && 3*3+4*4 == 5*5
def observation014 : Bool := sequence == [1,1,2,3,5,8,13,21,34,55]
def observation015 : Bool := (List.range 8).all (fun n => ((pairs (n+1) (n+1)).filter fun p => p.1+p.2 == n).length == n+1)
def observation016 : Bool := (partitions 8 1).length == 22 && 2^7 == 128
def observation017 : Bool := (divisors 12).length == 6 && (divisors 12).sum == 28 && phi 12 == 4
def observation018 : Bool := (primes 100).length == 25 && (interval 2 50).all (fun n => (primes (2*n)).any fun p => decide (n < p ∧ p < 2*n))

end SFT.MathematicsTranslation.Arithmetic
