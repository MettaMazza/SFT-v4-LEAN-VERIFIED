import Lean
namespace FloatRepair
set_option maxRecDepth 4096
set_option maxHeartbeats 2000000
theorem halfGo (f x : Nat) (h : x < f) :
    Nat.div.go 2 (by decide) f x h * 2 ≤ x := by
  induction f generalizing x with
  | zero => exact False.elim (Nat.not_lt_zero _ h)
  | succ f ih =>
    cases x with
    | zero => exact Nat.le_refl 0
    | succ x =>
      cases x with
      | zero => exact Nat.zero_le 1
      | succ x =>
        have hx := Nat.lt_of_succ_lt_succ h
        have h' := Nat.lt_trans (Nat.lt_succ_self x) hx
        change (Nat.div.go 2 (by decide) f x h' + 1) * 2 ≤ x + 2
        rw [Nat.succ_mul]
        exact Nat.add_le_add_right (ih x h') 2

theorem half (x : Nat) : x / 2 * 2 ≤ x := by
  with_unfolding_all exact halfGo (x+1) x (Nat.lt_succ_self _)

theorem decrease {n : Nat} (hn : n ≠ 0) : n / 2 < n := by
  cases Nat.lt_or_ge (n / 2) n with
  | inl h => exact h
  | inr h =>
    have e := half n
    rw [Nat.mul_comm, Nat.two_mul] at e
    exact False.elim (Nat.not_lt_of_ge e (Nat.lt_of_le_of_lt h
      (Nat.lt_add_of_pos_right (Nat.lt_of_lt_of_le (Nat.zero_lt_of_ne_zero hn) h))))

theorem shift {w x : Nat} (p : x < 2 ^ w) (m : Nat) : x <<< m < 2 ^ (w + m) := by
  induction m generalizing w x with
  | zero => exact p
  | succ m ih =>
    have t : 2*x < 2^(w+1) := by
      rw [Nat.pow_succ, Nat.mul_comm 2 x]
      exact Nat.mul_lt_mul_of_pos_right p (by decide)
    rw [← Nat.add_assoc w m 1, Nat.add_right_comm w m 1]
    exact ih t

theorem shiftBV {w : Nat} (x : BitVec w) (m : Nat) : x.toNat <<< m < 2 ^ (w + m) :=
  shift x.isLt m

theorem halfLt {x k : Nat} (h : x < 2^(k+1)) : x/2 < 2^k := by
  rw [Nat.pow_succ] at h
  cases Nat.lt_or_ge (x/2) (2^k) with
  | inl a => exact a
  | inr a => exact False.elim (Nat.not_lt_of_ge (Nat.le_trans (Nat.mul_le_mul_right 2 a) (half x)) h)

#print axioms decrease
#print axioms shiftBV
#print axioms halfLt
open Lean Elab Term
elab "rawStep" : term => do
  let v := (← getConstInfo `Nat.bitwise._unary).value?.get!
  let t := v.bindingBody!.getAppArgs.back!
  return t.instantiate1 (mkConst ``Bool.or)
def step := rawStep
def measurePair (p : (_ : Nat) ×' Nat) : Nat := PSigma.casesOn p (fun n _ => n)
theorem goBound (fuel x y k : Nat) (h : x < fuel) (a : x < 2^k) (b : y < 2^k) :
    WellFounded.Nat.fix.go (motive := fun _ => Nat) measurePair step fuel ⟨x,y⟩ h < 2^k := by
  induction fuel generalizing x y k with
  | zero => exact False.elim (Nat.not_lt_zero _ h)
  | succ f ih =>
    cases x with
    | zero => exact b
    | succ x =>
      cases y with
      | zero => exact a
      | succ y =>
        cases k with
        | zero => exact False.elim (Nat.not_lt_zero _ (Nat.lt_of_succ_lt_succ a))
        | succ k =>
          have hf := Nat.lt_of_lt_of_le (decrease (n := x+1) (fun h => Nat.noConfusion h)) (Nat.le_of_lt_succ h)
          let r := WellFounded.Nat.fix.go (motive := fun _ => Nat) measurePair step f ⟨(x+1)/2,(y+1)/2⟩ hf
          have hr : r < 2^k := ih _ _ k hf (halfLt a) (halfLt b)
          have e : r+r+1 < 2^(k+1) := by
            rw [Nat.pow_succ, Nat.mul_comm, Nat.two_mul]
            exact Nat.lt_of_lt_of_le (Nat.lt_succ_self (r+r+1)) (by
              rw [show (r+r+1).succ = (r+1)+(r+1) from (congrArg Nat.succ (Nat.add_right_comm r r 1))]
              exact Nat.add_le_add hr hr)
          change (if _h : (decide ((x+1)%2=1) || decide ((y+1)%2=1)) = true then r+r+1 else r+r) < _
          cases decEq ((decide ((x+1)%2=1) || decide ((y+1)%2=1))) true with
          | isTrue ht => rw [dif_pos ht]; exact e
          | isFalse ht => rw [dif_neg ht]; exact Nat.lt_trans (Nat.lt_succ_self _) e

theorem orBound {x y n : Nat} (a : x < 2^n) (b : y < 2^n) : x ||| y < 2^n := by
  with_unfolding_all exact goBound (WellFounded.Nat.eager (x+1)) x y n (by rw [WellFounded.Nat.eager_eq]; exact Nat.lt_succ_self x) a b
#print axioms orBound
end FloatRepair
