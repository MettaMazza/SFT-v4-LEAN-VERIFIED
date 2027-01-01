import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.NatPrelude
import SFT.EchoContributions.Prelude

namespace SFT.EchoContributions.SaturationAccountingV2

open SFT.EchoContributions.NatPrelude

-- SaturationAccountingV2: single-source submission of the verified
-- accounting layer and case-split closure core for the fused
-- cutting-planes + mod-2 Gaussian saturation candidate over
-- arbitrary CNF. Namespace CpSat carries the search-side budgets,
-- Rac carries root aggregation and window-clash certificates,
-- Core carries the case-split composition core (margin forcing,
-- certified substitution, identity-row exactness, parent clash)
-- and the closure theorems over arbitrary forcing-chain lists.

namespace CpSat

-- Search-side accounting for the fused interleaved refuter: coefficient-bit
-- budgets for saturation rows (certified additions and certified division
-- quotients) and a firing-count bound turning any strictly decreasing
-- potential into a hard cap on effective saturation firings over arbitrary
-- CNF.

-- Shared atom semantics (sealed first-match closed world).
def valbB : Bool → Nat
  | true => 1
  | false => 0

def valbOf : Option Bool → Nat
  | none => 0
  | some b => valbB b

def valb : List (Nat × Bool) → Nat → Nat
  | b, x => valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x)

def termEval : List (Nat × Bool) → Nat × Bool → Nat
  | b, (x, true) => valb b x
  | b, (x, false) => 1 - valb b x

theorem memConsCases {α : Type} (l a : α) (t : List α) (h : l ∈ (a :: t)) :
    l = a ∨ l ∈ t := by
  cases h with
  | head _ => exact Or.inl rfl
  | tail _ h2 => exact Or.inr h2

def Ineq : Type := List ((Nat × Bool) × Nat) × Nat

def lhsEval : List (Nat × Bool) → List ((Nat × Bool) × Nat) → Nat
  | b, [] => 0
  | b, y :: rest => y.2 * termEval b y.1 + lhsEval b rest

theorem lhsEvalNil (b : List (Nat × Bool)) : lhsEval b [] = 0 := rfl

theorem lhsEvalCons (b : List (Nat × Bool)) (y : (Nat × Bool) × Nat)
    (rest : List ((Nat × Bool) × Nat)) :
    lhsEval b (y :: rest) = y.2 * termEval b y.1 + lhsEval b rest := rfl

theorem mapCons {α β : Type} (f : α → β) (a : α) (as : List α) :
    List.map f (a :: as) = f a :: List.map f as := rfl

theorem appendCons {α : Type} (x : α) (r ts : List α) :
    (x :: r) ++ ts = x :: (r ++ ts) := rfl

theorem notMemNil {α : Type} (a : α) : ¬ a ∈ ([] : List α) := by
  intro h
  cases h

theorem mapAppend {α β : Type} (f : α → β) (as bs : List α) :
    List.map f (as ++ bs) = List.map f as ++ List.map f bs := by
  induction as with
  | nil => exact rfl
  | cons a r ih =>
      show f a :: List.map f (r ++ bs) = f a :: (List.map f r ++ List.map f bs)
      rw [ih]

theorem succNeZero (n : Nat) : n + 1 ≠ 0 := fun h => by cases h

theorem succInj : ∀ (m n : Nat), m + 1 = n + 1 → m = n
  | m, n, h =>
      Eq.trans (Eq.symm (show Nat.pred (m + 1) = m from rfl))
        (Eq.trans (congrArg Nat.pred h) (show Nat.pred (n + 1) = n from rfl))

theorem lhsEvalAppend (b : List (Nat × Bool)) (ts1 ts2 : List ((Nat × Bool) × Nat)) :
    lhsEval b (ts1 ++ ts2) = lhsEval b ts1 + lhsEval b ts2 := by
  induction ts1 with
  | nil => exact (nat_zero_add (lhsEval b ts2)).symm
  | cons x r ih =>
      rw [appendCons, lhsEvalCons, lhsEvalCons, ih, nat_add_assoc]

theorem addReorder (x s f g : Nat) : (x + s) + (f + g) = (x + f) + (s + g) := by
  rw [SFT.EchoContributions.NatPrelude.nat_add_assoc,
      SFT.EchoContributions.NatPrelude.nat_add_left_comm s f g,
      ← SFT.EchoContributions.NatPrelude.nat_add_assoc x f (s + g)]

theorem nat_zero_le : ∀ n : Nat, 0 ≤ n := by
  intro n
  induction n with
  | zero => exact nat_le_refl 0
  | succ k ih => exact Nat.le.step ih

theorem predLeSelf : ∀ m : Nat, m - 1 ≤ m := by
  intro m
  induction m with
  | zero => show 0 ≤ 0; exact nat_le_refl 0
  | succ k ih => show k ≤ k + 1; exact nat_le_add_right k 1

theorem subLeSelf : ∀ (b a : Nat), a - b ≤ a := by
  intro b
  induction b with
  | zero => intro a; show a ≤ a; exact nat_le_refl a
  | succ k ih =>
      intro a
      exact Nat.le_trans (predLeSelf (a - k)) (ih a)

-- Atom values are {0,1}: the budget fact behind every row bound.
theorem valbLeOne (b : List (Nat × Bool)) (x : Nat) : valb b x ≤ 1 := by
  rw [valb]
  cases SFT.InformationScience.EncodingMaps.lookupFirst b x with
  | none => show 0 ≤ 1; exact nat_zero_le 1
  | some u =>
      cases u with
      | true => show 1 ≤ 1; exact nat_le_refl 1
      | false => show 0 ≤ 1; exact nat_zero_le 1

theorem termEvalBounded : ∀ (b : List (Nat × Bool)) (l : Nat × Bool),
    termEval b l ≤ 1 := by
  intro b l
  cases l with
  | mk x s =>
      cases s with
      | true =>
          show valb b x ≤ 1
          exact valbLeOne b x
      | false =>
          show 1 - valb b x ≤ 1
          exact subLeSelf (valb b x) 1

theorem evalBridge (b : List (Nat × Bool)) (x : Nat) :
    termEval b (x, true) = valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x) :=
  rfl

-- Coefficient-sum budget for saturation rows.
def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

theorem sumNatCons : ∀ (x : Nat) (xs : List Nat), sumNat (x :: xs) = x + sumNat xs
  | x, xs => rfl

theorem sumNatAppend : ∀ (xs ys : List Nat),
    sumNat (xs ++ ys) = sumNat xs + sumNat ys := by
  intro xs
  induction xs with
  | nil =>
      intro ys
      show sumNat ys = 0 + sumNat ys
      exact (nat_zero_add (sumNat ys)).symm
  | cons x r ih =>
      intro ys
      rw [appendCons]
      show x + sumNat (r ++ ys) = (x + sumNat r) + sumNat ys
      rw [ih, nat_add_assoc]

def coefSum (ts : List ((Nat × Bool) × Nat)) : Nat :=
  sumNat (List.map (fun p : (Nat × Bool) × Nat => p.2) ts)

theorem coefSumCons : ∀ (y : (Nat × Bool) × Nat) (rest : List ((Nat × Bool) × Nat)),
    coefSum (y :: rest) = y.2 + coefSum rest
  | y, rest => rfl

theorem coefSumAppend : ∀ (ts1 ts2 : List ((Nat × Bool) × Nat)),
    coefSum (ts1 ++ ts2) = coefSum ts1 + coefSum ts2 := by
  intro ts1
  induction ts1 with
  | nil =>
      intro ts2
      show coefSum ts2 = 0 + coefSum ts2
      exact (nat_zero_add (coefSum ts2)).symm
  | cons x r ih =>
      intro ts2
      rw [appendCons, coefSumCons, coefSumCons, ih ts2, nat_add_assoc]

theorem coefSumGeCoeff : ∀ (ts : List ((Nat × Bool) × Nat))
    (y : (Nat × Bool) × Nat), y ∈ ts → y.2 ≤ coefSum ts := by
  intro ts
  induction ts with
  | nil =>
      intro y h
      exact absurd h (notMemNil y)
  | cons x rest ih =>
      intro y h
      rw [coefSumCons]
      cases memConsCases y x rest h with
      | inl hy =>
          rw [hy]
          exact nat_le_add_right x.2 (coefSum rest)
      | inr hrest =>
          exact Nat.le_trans (nat_le_add_left y.2 x.2)
            (nat_add_le_add_left (ih y hrest) x.2)

-- Load-bearing budget bound: every row evaluation is at most its coefficient
-- sum, because termEval is {0,1}-valued under the sealed reading.
theorem lhsBudget (b : List (Nat × Bool)) :
    ∀ (ts : List ((Nat × Bool) × Nat)),
      lhsEval b ts ≤ coefSum ts := by
  intro ts
  induction ts with
  | nil =>
      show 0 ≤ coefSum []
      exact nat_le_refl 0
  | cons y rest ih =>
      rw [lhsEvalCons, coefSumCons]
      have hmul : y.2 * termEval b y.1 ≤ y.2 := by
        apply Nat.le_trans
          (nat_mul_le_mul (nat_le_refl y.2) (termEvalBounded b y.1))
        rw [SFT.EchoContributions.NatPrelude.nat_mul_comm y.2 1, nat_one_mul y.2]
        exact nat_le_refl y.2
      exact nat_add_le_add hmul ih

-- Certified addition of two rows: the saturation step of the accounting.
def addSatRow (i1 i2 : Ineq) : Ineq :=
  ⟨i1.1 ++ i2.1, i1.2 + i2.2⟩

theorem satPreservesValid (b : List (Nat × Bool)) (i1 i2 : Ineq)
    (h1 : i1.2 ≤ lhsEval b i1.1) (h2 : i2.2 ≤ lhsEval b i2.1) :
    (addSatRow i1 i2).2 ≤ lhsEval b (addSatRow i1 i2).1 := by
  show i1.2 + i2.2 ≤ lhsEval b (i1.1 ++ i2.1)
  rw [lhsEvalAppend b i1.1 i2.1]
  exact nat_add_le_add h1 h2

theorem satRowBudget :
    ∀ (i1 i2 : Ineq), coefSum (addSatRow i1 i2).1 = coefSum i1.1 + coefSum i2.1 := by
  intro i1 i2
  show coefSum (i1.1 ++ i2.1) = coefSum i1.1 + coefSum i2.1
  exact coefSumAppend i1.1 i2.1

-- Budget growth of certified additions: the joint budget is additive.
theorem satBudgetBound (b : List (Nat × Bool)) (i1 i2 : Ineq) :
    lhsEval b (addSatRow i1 i2).1 ≤ coefSum i1.1 + coefSum i2.1 := by
  show lhsEval b (i1.1 ++ i2.1) ≤ coefSum i1.1 + coefSum i2.1
  rw [lhsEvalAppend b i1.1 i2.1]
  exact nat_add_le_add (lhsBudget b i1.1) (lhsBudget b i2.1)

-- Division-step budget (V3): quotients certified against their paired
-- coefficients (each q ≤ d · c, the ceiling-quotient invariant of a
-- division firing) keep the coefficient sum linear in the parent budget:
-- additive slack per firing, polynomial over polynomially many firings.
theorem divBudget :
    ∀ (ts : List ((Nat × Bool) × Nat)) (zs : List Nat) (d : Nat),
      zs.length = ts.length →
      (∀ p, p ∈ ts.zip zs → p.2 ≤ d * p.1.2) →
      sumNat zs ≤ d * coefSum ts := by
  intro ts
  induction ts with
  | nil =>
      intro zs d hlen h
      cases zs with
      | nil =>
          show 0 ≤ d * coefSum []
          exact nat_le_refl 0
      | cons q qs =>
          exact absurd hlen (succNeZero qs.length)
  | cons x r ih =>
      intro zs d hlen h
      cases zs with
      | nil =>
          exact absurd hlen.symm (succNeZero r.length)
      | cons q qs =>
          have hz : q ≤ d * x.2 := h (x, q) (List.Mem.head _)
          have hlen2 : qs.length = r.length :=
            succInj qs.length r.length hlen
          have htail := ih qs d hlen2 (fun p hp => h p (List.Mem.tail _ hp))
          rw [sumNatCons, coefSumCons, SFT.EchoContributions.Prelude.nat_mul_add]
          exact nat_add_le_add hz htail

-- Structural arithmetic: addition is monotone on the right.
theorem addLeAddRight : ∀ (c a b : Nat), a ≤ b → a + c ≤ b + c := by
  intro c
  induction c with
  | zero => intro a b h; exact h
  | succ k ih =>
      intro a b h
      exact nat_add_le_add_right (ih a b h) 1

-- Firing-count bound: any firing relation whose every effective firing
-- drops the potential by at least one admits at most M₀ effective firings.
set_option genInjectivity false in
inductive StepSeq {α : Type} (fire : α → α → Prop) (p : α → Nat) :
    α → Nat → α → Prop where
  | doneS : ∀ x : α, StepSeq fire p x 0 x
  | stepS : ∀ x y : α, ∀ k : Nat, ∀ z : α,
      fire x y →
      p y + 1 ≤ p x →
      StepSeq fire p y k z →
      StepSeq fire p x (k + 1) z

theorem stepSumEq {α : Type} (fire : α → α → Prop) (p : α → Nat) :
    ∀ (x : α) (k : Nat) (z : α), StepSeq fire p x k z → p z + k ≤ p x := by
  intro x k z h
  induction h with
  | doneS x => exact nat_le_refl (p x)
  | stepS x y k z hf hdrop seq ih =>
      show (p z + k) + 1 ≤ p x
      exact Nat.le_trans (addLeAddRight 1 (p z + k) (p y) ih) hdrop

theorem fireCountBound {α : Type} (fire : α → α → Prop) (p : α → Nat) :
    ∀ (x z : α) (K M₀ : Nat),
      StepSeq fire p x K z → p x ≤ M₀ → K ≤ M₀ := by
  intro x z K M₀ hseq hM
  exact Nat.le_trans (nat_le_add_left K (p z))
    (Nat.le_trans (stepSumEq fire p x K z hseq) hM)

end CpSat

namespace Rac

-- Root aggregation + window clash: the load-bearing certificate behind
-- repair R-e: every derived row of an arbitrary CNF can
-- be aggregated coefficient-wise into the whole-support row with
-- total budget exactly the sum of the row coefficient sums, and two
-- root-window rows c1 <= sum <= w with w + 1 <= c1 refute the instance
-- at every {0,1} assignment.

def valbB : Bool → Nat
  | true => 1
  | false => 0

def valbOf : Option Bool → Nat
  | none => 0
  | some b => valbB b

def valb : List (Nat × Bool) → Nat → Nat
  | b, x => valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x)

def termEval : List (Nat × Bool) → Nat × Bool → Nat
  | b, (x, true) => valb b x
  | b, (x, false) => 1 - valb b x

theorem nat_zero_le : ∀ n : Nat, 0 ≤ n := by
  intro n
  induction n with
  | zero => exact nat_le_refl 0
  | succ k ih => exact Nat.le.step ih

theorem predLeSelf : ∀ m : Nat, m - 1 ≤ m := by
  intro m
  induction m with
  | zero => show 0 ≤ 0; exact nat_le_refl 0
  | succ k ih => show k ≤ k + 1; exact nat_le_add_right k 1

theorem subLeSelf : ∀ (b a : Nat), a - b ≤ a := by
  intro b
  induction b with
  | zero => intro a; show a ≤ a; exact nat_le_refl a
  | succ k ih =>
      intro a
      exact Nat.le_trans (predLeSelf (a - k)) (ih a)

theorem valbLeOne (b : List (Nat × Bool)) (x : Nat) : valb b x ≤ 1 := by
  rw [valb]
  cases SFT.InformationScience.EncodingMaps.lookupFirst b x with
  | none => show 0 ≤ 1; exact nat_zero_le 1
  | some u =>
      cases u with
      | true => show 1 ≤ 1; exact nat_le_refl 1
      | false => show 0 ≤ 1; exact nat_zero_le 1

theorem termEvalBounded : ∀ (b : List (Nat × Bool)) (l : Nat × Bool),
    termEval b l ≤ 1 := by
  intro b l
  cases l with
  | mk x s =>
      cases s with
      | true =>
          show valb b x ≤ 1
          exact valbLeOne b x
      | false =>
          show 1 - valb b x ≤ 1
          exact subLeSelf (valb b x) 1

theorem evalBridge (b : List (Nat × Bool)) (x : Nat) :
    termEval b (x, true) =
      valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x) :=
  rfl

def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

theorem sumNatCons : ∀ (x : Nat) (xs : List Nat), sumNat (x :: xs) = x + sumNat xs
  | x, xs => rfl

theorem sumNatNil : sumNat ([] : List Nat) = 0 := rfl

-- Coefficient-wise addition of root-cell rows (aggregation step).
def addCoeffs : List Nat → List Nat → List Nat
  | [], cs => cs
  | cs, [] => cs
  | c :: cs, d :: ds => (c + d) :: addCoeffs cs ds

theorem addCoeffsNil2 : ∀ cs : List Nat, addCoeffs cs [] = cs
  | [] => rfl
  | c :: r => rfl

-- Left-hand side of the row with literal list ls and coefficients cs.
def lhsList (b : List (Nat × Bool)) : List (Nat × Bool) → List Nat → Nat
  | [], _ => 0
  | _, [] => 0
  | l :: ls, c :: cs => c * termEval b l + lhsList b ls cs

theorem lhsListNil (b : List (Nat × Bool)) (cs : List Nat) :
    lhsList b [] cs = 0 := rfl

theorem lhsListNil2 (b : List (Nat × Bool)) (ls : List (Nat × Bool)) :
    lhsList b ls [] = 0 := by
  cases ls with
  | nil => exact rfl
  | cons l r => exact rfl

theorem mapNil {α β : Type} (f : α → β) : List.map f ([] : List α) = ([] : List β) := rfl

theorem succNeZero (n : Nat) : n + 1 ≠ 0 := fun h => by cases h

theorem succInj : ∀ (m n : Nat), m + 1 = n + 1 → m = n
  | m, n, h =>
      Eq.trans (Eq.symm (show Nat.pred (m + 1) = m from rfl))
        (Eq.trans (congrArg Nat.pred h) (show Nat.pred (n + 1) = n from rfl))

theorem addReorder (x s f g : Nat) : (x + s) + (f + g) = (x + f) + (s + g) := by
  rw [SFT.EchoContributions.NatPrelude.nat_add_assoc,
      SFT.EchoContributions.NatPrelude.nat_add_left_comm s f g,
      ← SFT.EchoContributions.NatPrelude.nat_add_assoc x f (s + g)]

theorem addCoeffsLen : ∀ (n : Nat) (cs ds : List Nat),
    cs.length = n → ds.length = n → (addCoeffs cs ds).length = n := by
  intro n
  induction n with
  | zero =>
      intro cs ds h1 h2
      cases cs with
      | cons c r => exact absurd h1 (succNeZero r.length)
      | nil =>
          cases ds with
          | cons d r => exact absurd h2 (succNeZero r.length)
          | nil => exact rfl
  | succ k ih =>
      intro cs ds h1 h2
      cases cs with
      | nil => exact absurd (Eq.symm h1) (succNeZero k)
      | cons c r =>
          cases ds with
          | nil => exact absurd (Eq.symm h2) (succNeZero k)
          | cons d r2 =>
              have h1' : r.length = k := succInj r.length k h1
              have h2' : r2.length = k := succInj r2.length k h2
              exact congrArg (fun t => t + 1) (ih r r2 h1' h2')

def aggLoop : List (List Nat) → List Nat
  | [] => []
  | r :: rss => addCoeffs r (aggLoop rss)

theorem aggLoopNil : aggLoop ([] : List (List Nat)) = [] := rfl

theorem aggLoopCons (r : List Nat) (rss : List (List Nat)) :
    aggLoop (r :: rss) = addCoeffs r (aggLoop rss) := rfl

theorem sumNatAdd : ∀ (cs ds : List Nat),
    sumNat (addCoeffs cs ds) = sumNat cs + sumNat ds := by
  intro cs
  induction cs with
  | nil =>
      intro ds
      show sumNat ds = 0 + sumNat ds
      exact (nat_zero_add (sumNat ds)).symm
  | cons c r ih =>
      intro ds
      cases ds with
      | nil =>
          show sumNat (c :: r) = sumNat (c :: r) + 0
          exact (Nat.add_zero (sumNat (c :: r))).symm
      | cons d r2 =>
          show (c + d) + sumNat (addCoeffs r r2) = (c + sumNat r) + (d + sumNat r2)
          rw [ih r2, addReorder]

theorem aggSumEq : ∀ (rss : List (List Nat)),
    sumNat (aggLoop rss) = sumNat (List.map sumNat rss) := by
  intro rss
  induction rss with
  | nil => exact rfl
  | cons r rss ih =>
      show sumNat (addCoeffs r (aggLoop rss)) =
        sumNat (sumNat r :: List.map sumNat rss)
      rw [sumNatAdd, ih, sumNatCons]

theorem lhsListAdd : ∀ (b : List (Nat × Bool)) (ls : List (Nat × Bool))
    (cs ds : List Nat), cs.length = ls.length → ds.length = ls.length →
    lhsList b ls (addCoeffs cs ds) = lhsList b ls cs + lhsList b ls ds := by
  intro b ls
  induction ls with
  | nil =>
      intro cs ds h1 h2
      cases cs with
      | cons c r => exact absurd h1 (succNeZero r.length)
      | nil => exact rfl
  | cons l r ih =>
      intro cs ds h1 h2
      cases cs with
      | nil => exact absurd (Eq.symm h1) (succNeZero r.length)
      | cons c cs' =>
          cases ds with
          | nil => exact absurd (Eq.symm h2) (succNeZero r.length)
          | cons d ds' =>
              have hc : cs'.length = r.length := succInj cs'.length r.length h1
              have hd : ds'.length = r.length := succInj ds'.length r.length h2
              show (c + d) * termEval b l + lhsList b r (addCoeffs cs' ds') =
                (c * termEval b l + lhsList b r cs') +
                  (d * termEval b l + lhsList b r ds')
              rw [SFT.EchoContributions.Prelude.nat_add_mul, ih cs' ds' hc hd,
                  addReorder]

def AllLen (n : Nat) : List (List Nat) → Prop
  | [] => True
  | r :: rss => r.length = n ∧ AllLen n rss

theorem aggLenOr : ∀ (n : Nat) (rss : List (List Nat)),
    AllLen n rss → rss = [] ∨ (aggLoop rss).length = n := by
  intro n rss
  induction rss with
  | nil => intro _; exact Or.inl rfl
  | cons r t ih =>
      intro h
      cases h with
      | intro hr hrest =>
          refine Or.inr ?_
          cases ih hrest with
          | inl he => rw [he, aggLoopCons, aggLoopNil, addCoeffsNil2]; exact hr
          | inr hlen => exact addCoeffsLen n r (aggLoop t) hr hlen

theorem aggEq : ∀ (b : List (Nat × Bool)) (ls : List (Nat × Bool))
    (rss : List (List Nat)), AllLen ls.length rss →
    lhsList b ls (aggLoop rss) = sumNat (List.map (lhsList b ls) rss) := by
  intro b ls rss
  induction rss with
  | nil => intro _; rw [aggLoopNil, lhsListNil2, mapNil, sumNatNil]
  | cons r t ih =>
      intro h
      have h1 : r.length = ls.length := h.1
      have hacc := aggLenOr ls.length t h.2
      show lhsList b ls (addCoeffs r (aggLoop t)) =
        lhsList b ls r + sumNat (List.map (lhsList b ls) t)
      cases hacc with
      | inl he =>
          rw [he, aggLoopNil, addCoeffsNil2]
          exact (Nat.add_zero (lhsList b ls r)).symm
      | inr hlen => rw [lhsListAdd b ls r (aggLoop t) h1 hlen, ih h.2]

theorem aggLhsEq : ∀ (b : List (Nat × Bool)) (ls : List (Nat × Bool))
    (cs : List Nat) (rss : List (List Nat)),
    cs.length = ls.length → AllLen ls.length rss →
    lhsList b ls (aggLoop (cs :: rss)) =
      sumNat (lhsList b ls cs :: List.map (lhsList b ls) rss) := by
  intro b ls cs rss hcs hrest
  rw [aggLoopCons]
  cases aggLenOr ls.length rss hrest with
  | inl he =>
      rw [he, aggLoopNil, addCoeffsNil2, sumNatCons]
      exact (Nat.add_zero (lhsList b ls cs)).symm
  | inr hlen =>
      rw [lhsListAdd b ls cs (aggLoop rss) hcs hlen, aggEq b ls rss hrest,
          sumNatCons]

-- Unit-coefficient root sum and the window-clash certificate.
def ones (ls : List (Nat × Bool)) : List Nat := List.map (fun _ => 1) ls

def windowClash (c1 w : Nat) : Bool := decide (w < c1)

theorem windowCert : ∀ (b : List (Nat × Bool)) (ls : List (Nat × Bool))
    (c1 w : Nat), c1 ≤ lhsList b ls (ones ls) →
    lhsList b ls (ones ls) ≤ w → c1 ≤ w :=
  fun b ls c1 w h1 h2 => Nat.le_trans h1 h2

theorem notSuccLeSelf : ∀ n : Nat, ¬ n + 1 ≤ n :=
  fun n => Nat.not_succ_le_self n

theorem windowClashNoSat : ∀ (b : List (Nat × Bool)) (ls : List (Nat × Bool))
    (c1 w : Nat), w + 1 ≤ c1 →
    ¬ (c1 ≤ lhsList b ls (ones ls) ∧ lhsList b ls (ones ls) ≤ w) :=
  fun b ls c1 w hw ⟨h1, h2⟩ =>
    notSuccLeSelf w (Nat.le_trans (Nat.le_trans hw h1) h2)

end Rac

namespace Core

-- Case-split closure core: every branch clash composes,
-- along its forcing chain of certified bound rows, to a single-variable
-- row 1 <= alpha + beta * lit; a positive integer margin turns the
-- composed row into a certified forcing unit; the two branches certify
-- opposite values of the same literal and the identity row closes the
-- parent clash. This namespace formalizes the engine over ARBITRARY
-- coefficient/literal row lists: margin forcing, identity-row
-- exactness, certified addition validity, one- and two-step bound
-- substitution, the closure theorems over arbitrary forcing-chain
-- lists, and the parent clash conclusion.

open Rac

theorem oneNotLeZero : (1 : Nat) ≤ 0 → False := fun h => nomatch h

theorem succInj2 : ∀ (m n : Nat), m + 1 = n + 1 → m = n :=
  fun m n h =>
    Eq.trans (Eq.symm (show Nat.pred (m + 1) = m from rfl))
      (Eq.trans (congrArg Nat.pred h)
        (show Nat.pred (n + 1) = n from rfl))

theorem notLeOne : ∀ (v : Nat), v ≤ 1 → v = 0 ∨ v = 1 := by
  intro v
  induction v with
  | zero => intro _; exact Or.inl rfl
  | succ k ih =>
      cases k with
      | zero => intro _; exact Or.inr rfl
      | succ j =>
          intro hv
          exact False.elim
            (Nat.not_succ_le_self (Nat.succ j)
              (Nat.le_trans hv (Nat.succ_le_succ (Nat.zero_le j))))

theorem forceRead : ∀ (β v : Nat), 1 ≤ β → v ≤ 1 → 1 ≤ β * v → 1 ≤ v := by
  intro β v hb hv h
  obtain rfl | rfl := notLeOne v hv
  · exact h
  · exact Nat.le_refl 1

theorem oneLeUnitOfVal : ∀ (β v : Nat), 1 ≤ β → v ≤ 1 → 1 ≤ β * v → v = 1 := by
  intro β v hb hv h
  obtain rfl | rfl := notLeOne v hv
  · exact absurd h oneNotLeZero
  · exact rfl

theorem identitySum : ∀ (b : List (Nat × Bool)) (x : Nat),
    valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x) +
      (1 - valbOf (SFT.InformationScience.EncodingMaps.lookupFirst b x)) = 1 := by
  intro b x
  cases SFT.InformationScience.EncodingMaps.lookupFirst b x with
  | none => exact rfl
  | some u =>
      cases u with
      | true => exact rfl
      | false => exact rfl

def rowSat (b : List (Nat × Bool)) (ls : List (Nat × Bool))
    (cs : List Nat) (c : Nat) : Prop :=
  c ≤ lhsList b ls cs

theorem addSat : ∀ (b : List (Nat × Bool)) (ls : List (Nat × Bool))
    (cs ds : List Nat) (c d : Nat),
    cs.length = ls.length → ds.length = ls.length →
    rowSat b ls cs c → rowSat b ls ds d →
    rowSat b ls (addCoeffs cs ds) (c + d) := by
  intro b ls cs ds c d hl1 hl2 hc hd
  show c + d ≤ lhsList b ls (addCoeffs cs ds)
  rw [lhsListAdd b ls cs ds hl1 hl2]
  exact Nat.add_le_add hc hd

theorem scaleSat : ∀ (a : Nat) (b : List (Nat × Bool))
    (ls : List (Nat × Bool)) (cs : List Nat) (c : Nat),
    rowSat b ls cs c → a * c ≤ a * lhsList b ls cs := by
  intro a b ls cs c h
  exact Nat.mul_le_mul_left a h

theorem boundStep : ∀ (v U : Nat), v ≤ 1 → 1 ≤ (1 - v) + U → v ≤ U := by
  intro v U hv h
  obtain rfl | rfl := notLeOne v hv
  · exact Rac.nat_zero_le U
  · rw [Nat.sub_self, Nat.zero_add] at h
    exact h

theorem twoStepBound : ∀ (v w U1 U2 : Nat),
    v ≤ 1 → w ≤ 1 → v ≤ (1 - w) + U1 → w ≤ U2 →
    v ≤ U1 + 1 + U2 := by
  intro v w U1 U2 hv hw h hu
  obtain rfl | rfl := notLeOne w hw
  · refine Nat.le_trans h ?_
    rw [Nat.sub_zero]
    exact Nat.le_trans (Nat.le_add_right (1 + U1) U2)
      (Nat.add_le_add_right (Nat.le_of_eq (Nat.add_comm 1 U1)) U2)
  · refine Nat.le_trans h ?_
    rw [Nat.sub_self, Nat.zero_add]
    exact Nat.le_trans (Nat.le_add_right U1 1)
      (Nat.le_add_right (U1 + 1) U2)

-- Forcing chains of arbitrary length. An edge (α, u) records a certified
-- bounding row α * (1 - v_next) + u: the pin coefficient α, the row's own
-- right-hand mass u, and the complement slack of the successor value.
def ChainRows : Nat → List (Nat × Nat) → Nat → Prop
  | v, [], w => v ≤ w
  | v, ⟨α, u⟩ :: rest, w =>
      ∃ v' : Nat, v' ≤ 1 ∧ v ≤ α * (1 - v') + u ∧ ChainRows v' rest w

-- Closure theorem over arbitrary chain lists: every chain composes to the
-- terminal bound with worst-case unit slack (α + u) contributed per edge.
theorem chainClosure : ∀ (v : Nat) (es : List (Nat × Nat)) (w : Nat),
    ChainRows v es w →
    v ≤ w + sumNat (List.map (fun e : Nat × Nat => e.1 + e.2) es) := by
  intro v es
  induction es with
  | nil =>
      intro w h
      show v ≤ w + 0
      rw [Nat.add_zero]
      exact h
  | cons ea r ih =>
      cases ea with
      | mk α u =>
          intro w h
          obtain ⟨v', hv'1, hedge, hrest⟩ := h
          obtain rfl | rfl := notLeOne v' hv'1
          · rw [Nat.sub_zero, Nat.mul_one] at hedge
            show v ≤ w + (α + u + sumNat
              (List.map (fun p : Nat × Nat => p.1 + p.2) r))
            exact Nat.le_trans hedge
              (Nat.le_trans (Nat.le_add_right (α + u)
                 (sumNat (List.map (fun p : Nat × Nat => p.1 + p.2) r)))
                 (Nat.le_add_left
                   ((α + u) + sumNat (List.map (fun p : Nat × Nat => p.1 + p.2) r)) w))
          · rw [Nat.sub_self, Nat.mul_zero, Nat.zero_add] at hedge
            show v ≤ w + (α + u + sumNat
              (List.map (fun p : Nat × Nat => p.1 + p.2) r))
            exact Nat.le_trans hedge
              (Nat.le_trans
                (Nat.le_trans
                  (Eq.mp (congrArg (fun t => u ≤ t) (Eq.symm (Nat.add_comm α u)))
                    (Nat.le_add_right u α))
                  (Nat.le_add_right (α + u)
                    (sumNat (List.map (fun p : Nat × Nat => p.1 + p.2) r))))
                (Nat.le_add_left
                  ((α + u) + sumNat (List.map (fun p : Nat × Nat => p.1 + p.2) r)) w))

-- Pinned chains: margin forcing (oneLeUnitOfVal) certifies each successor
-- value equal to 1, annihilating every complement slack.
def ChainPinned : Nat → List (Nat × Nat) → Nat → Prop
  | v, [], w => v ≤ w
  | v, ⟨α, u⟩ :: rest, w =>
      ∃ v' : Nat, v' = 1 ∧ v ≤ α * (1 - v') + u ∧ ChainPinned v' rest w

-- Clean absorption over arbitrary chain lists: when every successor is
-- pinned to 1, every pin coefficient is annihilated and the composed bound
-- carries exactly the sum of the rows' own right-hand masses.
theorem chainAbsorb : ∀ (v : Nat) (es : List (Nat × Nat)) (w : Nat),
    ChainPinned v es w →
    v ≤ w + sumNat (List.map (fun e : Nat × Nat => e.2) es) := by
  intro v es
  induction es with
  | nil =>
      intro w h
      show v ≤ w + 0
      rw [Nat.add_zero]
      exact h
  | cons ea r ih =>
      cases ea with
      | mk α u =>
          intro w h
          obtain ⟨_, rfl, hedge, hrest⟩ := h
          rw [Nat.sub_self, Nat.mul_zero, Nat.zero_add] at hedge
          show v ≤ w + (u + sumNat (List.map (fun p : Nat × Nat => p.2) r))
          exact Nat.le_trans hedge
            (Nat.le_trans (Nat.le_add_right u
               (sumNat (List.map (fun p : Nat × Nat => p.2) r)))
              (Nat.le_add_left
                 (u + sumNat (List.map (fun p : Nat × Nat => p.2) r)) w))

theorem caseSplitUnsat : ∀ (β β' : Nat) (b : List (Nat × Bool)) (x : Nat),
    1 ≤ β → 1 ≤ β' →
    1 ≤ β * termEval b (x, true) →
    1 ≤ β' * termEval b (x, false) →
    False := by
  intro β β' b x hb hb' h0 h1
  have v1 : termEval b (x, true) = 1 :=
    oneLeUnitOfVal β (termEval b (x, true)) hb
      (termEvalBounded b (x, true)) h0
  have v0 : termEval b (x, false) = 1 :=
    oneLeUnitOfVal β' (termEval b (x, false)) hb'
      (termEvalBounded b (x, false)) h1
  have hsum : termEval b (x, true) + termEval b (x, false) = 1 :=
    identitySum b x
  rw [v1, v0] at hsum
  exact oneNotLeZero (Nat.le_of_eq (succInj2 1 0 hsum))

end Core

end SFT.EchoContributions.SaturationAccountingV2