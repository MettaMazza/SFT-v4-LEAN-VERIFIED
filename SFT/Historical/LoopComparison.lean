import SFT.Historical.LoopBound
import SFT.Physics.FiniteLoopProofs

namespace HistoricalLoopComparison
open HistoricalLoop SFT.Physics SFT.Physics.VacuumLedgerProofs
open SFT.Mathematics.DyadicClosure

private theorem distributeProduct (a b c : Nat) : (a+b)*c=a*c+b*c := by
 rw [Nat.mul_comm (a+b),Nat.mul_add,Nat.mul_comm c a,Nat.mul_comm c b]

private theorem associateProduct (a b c : Nat) : a*b*c=a*(b*c) := by
 induction c with
 | zero => rw [Nat.mul_zero,Nat.mul_zero,Nat.mul_zero]
 | succ c ih => rw [Nat.mul_succ,Nat.mul_succ,Nat.mul_add,ih]

private theorem swapProduct (a b c : Nat) : a*b*c=a*c*b := by
 rw [associateProduct,Nat.mul_comm b c,associateProduct]

private theorem cancelLess {x y : Nat} (a : Nat) (h : x*a<y*a) : x<y :=
 Nat.lt_of_not_ge (fun le => Nat.not_le_of_gt h (Nat.mul_le_mul_right a le))

-- Connect the unreduced review sum to the exact numerator used by the
-- registered accumulator. This works even at the empty bookkeeping depth.
theorem dyadicLedger (n : Nat) :
    eqQ (dyadic n) (total (weights n),2^n) := by
 induction n with
 | zero => exact ⟨by decide,by decide,rfl⟩
 | succ n ih =>
   obtain ⟨hp,_,cross⟩ := ih
   change (dyadic n).1 * 2^n = total (weights n) * (dyadic n).2 at cross
   have step : (dyadic n).1 * 2^(n+1) + 1 * (dyadic n).2 =
       total (weights (n+1)) * (dyadic n).2 := by
     rw [Nat.pow_succ, ← associateProduct, cross, Nat.mul_two, weightSuccessor,
         distributeProduct (total (weights n) + total (weights n)) 1,
         distributeProduct (total (weights n)) (total (weights n))]
   have hd : 0 < (2:Nat)^(n+1) := Nat.pow_pos (by decide)
   refine ⟨Nat.mul_pos hp hd,hd,?_⟩
   change ((dyadic n).1 * 2^(n+1) + 1 * (dyadic n).2) * 2^(n+1) =
     total (weights (n+1)) * ((dyadic n).2 * 2^(n+1))
   rw [step,associateProduct]

theorem dyadicBelowOne (n : Nat) : (dyadic n).1 < (dyadic n).2 := by
 obtain ⟨hp,_,cross⟩ := dyadicLedger n
 change (dyadic n).1 * 2^n = total (weights n) * (dyadic n).2 at cross
 have small : total (weights n) < 2^n := by
   rw [← completeLedger n]
   exact Nat.lt_succ_self _
 apply cancelLess (a := 2^n)
 rw [cross,Nat.mul_comm (dyadic n).2]
 exact Nat.mul_lt_mul_of_pos_right small hp

theorem squaresAtLeastOne (n : Nat) : (squares (n+1)).2 ≤ (squares (n+1)).1 := by
 induction n with
 | zero => exact Nat.le_refl _
 | succ n ih =>
   change (squares (n+1)).2 * (n+2)^2 ≤
     (squares (n+1)).1 * (n+2)^2 + 1 * (squares (n+1)).2
   exact Nat.le_add_right_of_le (Nat.mul_le_mul_right _ ih)

theorem separated (n : Nat) :
    ltQ (dyadic (n+1)) (squares (n+1)) ∧ ltQ (squares (n+1)) (2,1) := by
 have bound := everyPositiveDepth n
 have pos := (dyadicLedger (n+1)).1
 refine ⟨⟨pos,bound.1,?_⟩,bound⟩
 exact Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right (dyadicBelowOne (n+1)) bound.1)
   (by rw [Nat.mul_comm (dyadic (n+1)).2]; exact Nat.mul_le_mul_right _ (squaresAtLeastOne n))

private theorem commonValue (a b c d t u : Nat) (hd : 0<d)
    (ha : a*d=t*b) (hc : t*u=c*d) : a*u=c*b := by
 apply Nat.eq_of_mul_eq_mul_right hd
 calc
  a*u*d = a*d*u := swapProduct _ _ _
  _ = t*b*u := congrArg (fun k => k*u) ha
  _ = t*u*b := swapProduct _ _ _
  _ = c*d*b := congrArg (fun k => k*b) hc
  _ = c*b*d := swapProduct _ _ _

-- Expose the actual returned rational, including its sign. Comparing
-- absolute numerators is justified by the nonnegative numerator equality.
theorem registeredSeparation (n : Nat) :
    ∃ q : Rat, FiniteLoop.finiteLoopSum (.integer (.ofNat (n+1))) = .ok q ∧
      q.num = .ofNat q.num.natAbs ∧
      eqQ (dyadic (n+1)) (q.num.natAbs,q.den) ∧
      ltQ (q.num.natAbs,q.den) (squares (n+1)) := by
 let t := total (weights (n+1))
 let d := 2^(n+1)
 have hd : 0<d := Nat.pow_pos (by decide)
 let q := natRatio t d hd
 have hq : 0<q.den := Nat.pos_of_ne_zero q.den_nz
 have hv : t*q.den=q.num.natAbs*d := natRatioValue t d hd
 have small : t<d := by
   unfold t d
   rw [← completeLedger (n+1)]
   exact Nat.lt_succ_self _
 have below : q.num.natAbs < q.den := by
   apply cancelLess (a := d)
   rw [← hv,Nat.mul_comm q.den d]
   exact Nat.mul_lt_mul_of_pos_right small hq
 obtain ⟨hp,_,cross⟩ := dyadicLedger (n+1)
 have hs := (everyPositiveDepth n).1
 refine ⟨q,FiniteLoopProofs.sourcePositiveDepth n,natRatioNonnegative t d hd,
   ⟨hp,hq,commonValue _ _ _ d t _ hd cross hv⟩,⟨hq,hs,?_⟩⟩
 change q.num.natAbs * (squares (n+1)).2 < (squares (n+1)).1 * q.den
 apply Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right below hs)
 rw [Nat.mul_comm q.den]
 exact Nat.mul_le_mul_right _ (squaresAtLeastOne n)

-- An arbitrary finite list of nonnegative weights at a common positive
-- denominator has a finite budget. Without control of the weights or
-- support size, finiteness at each depth gives no uniform bound.
theorem finiteBudget (xs : List Nat) (cap : Nat) (h : ∀ x ∈ xs, x ≤ cap) :
    total xs ≤ xs.length * cap := by
 induction xs with
 | nil =>
   change 0 ≤ 0 * cap
   exact Nat.zero_le _
 | cons x xs ih =>
   change x + total xs ≤ (xs.length+1)*cap
   rw [distributeProduct xs.length 1 cap,Nat.one_mul,Nat.add_comm (xs.length*cap)]
   exact Nat.add_le_add (h x List.mem_cons_self)
     (ih (fun y hy => h y (List.mem_cons_of_mem x hy)))

theorem unitSum (n : Nat) : total (List.replicate n 1) = n := by
 induction n with
 | zero => rfl
 | succ n ih =>
   rw [List.replicate_succ]
   change 1 + total (List.replicate n 1) = n+1
   rw [ih,Nat.add_comm]

theorem exceedsAnyFixedBudget (b : Nat) : b < total (List.replicate (b+1) 1) := by
 rw [unitSum]
 exact Nat.lt_succ_self _
end HistoricalLoopComparison
