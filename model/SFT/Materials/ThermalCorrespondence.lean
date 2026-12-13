import SFT.Host.NaturalRatLaws
import SFT.Materials.ThermLedgerLaws

namespace SFT.Materials.ThermalCorrespondence
open ThermLedgerLaws
open SFT.Host.NaturalRatLaws
open scoped SFT.Host.RationalArithmetic

theorem ratioEqDiv (m n : Nat) : ratio m n = (m : Rat) / (n : Rat) := naturalDivision m n

theorem restore (n d : Nat) (hd : 0 < d) : ratio n d * (d : Rat) = (n : Rat) := by
  have product := times (ofRatio n d hd) (ofWhole d)
  rw [Nat.mul_one] at product
  exact unique hd product (wholeAt n d)

theorem diffusivityClosure (k density heat : Nat) (hd : 0 < density) (hh : 0 < heat) :
    ratio k (density*heat) * ((density*heat : Nat) : Rat) = (k : Rat) :=
  restore _ _ (Nat.mul_pos hd hh)

theorem reciprocal (n d : Nat) (hn : 0 < n) (hd : 0 < d) :
    ratio n d * ratio d n = 1 := by
  have prod := times (ofRatio n d hd) (ofRatio d n hn)
  have one := wholeAt 1 (d*n)
  rw [Nat.one_mul,Nat.mul_comm d n] at one
  rw [Nat.mul_comm d n] at prod
  exact unique (Nat.mul_pos hn hd) prod one

theorem radiationClosure (r t a n : Nat) (hn : 0 < n) (h : r+t+a=n) :
    ratio r n + ratio t n + ratio a n = 1 := by
  have sum := plus (plus (ofRatio r n hn) (ofRatio t n hn)) (ofRatio a n hn)
  have one := wholeAt 1 n
  rw [Nat.one_mul] at one
  rw [h] at sum
  exact unique hn sum one

theorem meanRestoresTotal (segments : List Nat) (labels : List String)
    (hne : segments ≠ []) (h : segments.length = labels.length) :
    ratio segments.sum labels.length * (labels.length : Rat) = (segments.sum : Rat) := by
  apply restore
  rw [← h]
  cases segments with
  | nil => exact (hne rfl).elim
  | cons _ xs => exact Nat.succ_pos _

theorem coupledRestoresNumerator (s t r k : Nat) (hr : 0 < r) (hk : 0 < k) :
    ratio (s*s*t) (r*k) * ((r*k : Nat) : Rat) = ((s*s*t : Nat) : Rat) :=
  restore _ _ (Nat.mul_pos hr hk)

theorem storageRestoresLatent (a b c : Nat) (hb : 0 < b) :
    ratio b (a+b+c) * ((a+b+c : Nat) : Rat) = (b : Rat) :=
  restore _ _ (Nat.lt_of_lt_of_le hb (Nat.le_trans (Nat.le_add_left b a) (Nat.le_add_right (a+b) c)))

-- The source reports these two observables independently.
theorem thresholdWithoutCrack :
    shock [3] ["heating"] [none] 3 =
      .ok ([3],["heating"],[none],3,none,true,true) := by with_unfolding_all rfl

theorem crackBelowThreshold :
    shock [2] ["cooling"] [some 1] 3 =
      .ok ([2],["cooling"],[some 1],3,some 1,false,true) := by with_unfolding_all rfl

end SFT.Materials.ThermalCorrespondence
