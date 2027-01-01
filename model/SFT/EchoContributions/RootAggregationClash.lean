import SFT.InformationScience.EncodingMaps
import SFT.EchoContributions.NatPrelude
import SFT.EchoContributions.Prelude

namespace SFT.EchoContributions.RootAggregationClash

open SFT.EchoContributions.NatPrelude

-- Root aggregation + window clash: the load-bearing certificate behind
-- repair R-e (hand note 32): every derived row of an arbitrary CNF can
-- be aggregated coefficient-wise into the whole-support root cell with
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

end SFT.EchoContributions.RootAggregationClash