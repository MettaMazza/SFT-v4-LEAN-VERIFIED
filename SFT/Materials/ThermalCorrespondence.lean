import SFT.Materials.ThermLedgerLaws

namespace SFT.Materials.ThermalCorrespondence
open ThermLedgerLaws

theorem restore (n d : Nat) (hd : 0 < d) : ratio n d * (d : Rat) = (n : Rat) := by
  exact Rat.div_mul_cancel (fun h => (Nat.ne_of_gt hd) (Rat.natCast_eq_zero_iff.mp h))

theorem diffusivityClosure (k density heat : Nat) (hd : 0 < density) (hh : 0 < heat) :
    ratio k (density*heat) * ((density*heat : Nat) : Rat) = (k : Rat) :=
  restore _ _ (Nat.mul_pos hd hh)

theorem reciprocal (n d : Nat) (hn : 0 < n) (hd : 0 < d) :
    ratio n d * ratio d n = 1 := by
  have h : (n : Rat) ≠ 0 := fun eq => (Nat.ne_of_gt hn) (Rat.natCast_eq_zero_iff.mp eq)
  unfold ratio
  rw [Rat.div_def (d : Rat) (n : Rat), ← Rat.mul_assoc, Rat.div_mul_cancel, Rat.mul_inv_cancel _ h]
  exact fun eq => (Nat.ne_of_gt hd) (Rat.natCast_eq_zero_iff.mp eq)

theorem radiationClosure (r t a n : Nat) (hn : 0 < n) (h : r+t+a=n) :
    ratio r n + ratio t n + ratio a n = 1 := by
  have nz : (n : Rat) ≠ 0 := fun eq => (Nat.ne_of_gt hn) (Rat.natCast_eq_zero_iff.mp eq)
  unfold ratio
  rw [Rat.div_def, Rat.div_def, Rat.div_def, ← Rat.add_mul, ← Rat.add_mul,
      ← Rat.natCast_add, ← Rat.natCast_add, h, Rat.mul_inv_cancel _ nz]

theorem meanRestoresTotal (segments : List Nat) (labels : List String)
    (hne : segments ≠ []) (h : segments.length = labels.length) :
    ratio segments.sum labels.length * (labels.length : Rat) = (segments.sum : Rat) := by
  apply restore
  rw [← h]
  exact List.length_pos_iff.mpr hne

theorem coupledRestoresNumerator (s t r k : Nat) (hr : 0 < r) (hk : 0 < k) :
    ratio (s*s*t) (r*k) * ((r*k : Nat) : Rat) = ((s*s*t : Nat) : Rat) :=
  restore _ _ (Nat.mul_pos hr hk)

theorem storageRestoresLatent (a b c : Nat) (hb : 0 < b) :
    ratio b (a+b+c) * ((a+b+c : Nat) : Rat) = (b : Rat) :=
  restore _ _ (by omega)

-- The source reports these two observables independently.
theorem thresholdWithoutCrack :
    shock [3] ["heating"] [none] 3 =
      .ok ([3],["heating"],[none],3,none,true,true) := by with_unfolding_all rfl

theorem crackBelowThreshold :
    shock [2] ["cooling"] [some 1] 3 =
      .ok ([2],["cooling"],[some 1],3,some 1,false,true) := by with_unfolding_all rfl

end SFT.Materials.ThermalCorrespondence
