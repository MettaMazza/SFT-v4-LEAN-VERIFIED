import SFT.Materials.ElecLedgerLaws
import SFT.Materials.ThermalCorrespondence

namespace SFT.Materials.ElectricalCorrespondence
open MechanicalLedgerLaws (ratio)
open CrystallographyLaws (held)

theorem sumParts (flows : List Nat) (total : Nat) :
    (flows.map (fun f => ratio f total)).sum = ratio flows.sum total := by
  induction flows with
  | nil => simp [ratio, Rat.div_def]
  | cons f fs ih =>
    rw [List.map_cons, List.sum_cons, ih, List.sum_cons]
    unfold ratio
    rw [Rat.natCast_add, Rat.div_def, Rat.div_def, Rat.div_def, Rat.add_mul]

theorem transferenceClosure (flows : List Nat) (h : 0 < flows.sum) :
    (flows.map (fun f => ratio f flows.sum)).sum = 1 := by
  rw [sumParts, ratio, Rat.div_def]
  exact Rat.mul_inv_cancel _ (fun hz => (Nat.ne_of_gt h) (Rat.natCast_eq_zero_iff.mp hz))

theorem labelledClosure (rows : List (String × Nat)) (h : 0 < (rows.map Prod.snd).sum) :
    let n := (rows.map Prod.snd).sum
    let parts := rows.map fun x => (x.1,ratio x.2 n)
    (parts.map Prod.snd).sum = 1 := by
  simpa only [List.map_map, Function.comp_def] using transferenceClosure (rows.map Prod.snd) h

theorem reciprocalClosure (r area length : Nat) (hr : 0 < r) (ha : 0 < area) (hl : 0 < length) :
    let rho := ratio (r*area) length
    rho * (1/rho) = 1 := by
  have h : ratio (r*area) length ≠ 0 := by
    intro hz
    have eq : ratio (r*area) length * (length : Rat) = ((r*area : Nat) : Rat) :=
      ThermalCorrespondence.restore _ _ hl
    rw [hz, Rat.zero_mul] at eq
    exact (Nat.ne_of_gt (Nat.mul_pos hr ha)) (Rat.natCast_eq_zero_iff.mp eq.symm)
  dsimp only
  rw [Rat.div_def 1, Rat.one_mul, Rat.mul_inv_cancel _ h]

theorem barrierClosure (incident transmitted reflected : Nat)
    (hp : 0 < incident) (hc : transmitted + reflected = incident) :
    ratio transmitted incident + ratio reflected incident = 1 := by
  subst incident
  have h : 0 < [transmitted,reflected].sum := by simpa using hp
  simpa [Rat.add_zero] using transferenceClosure [transmitted,reflected] h

theorem insertionBalance (host inserted removed : Nat)
    (hi : inserted ≤ host) (hr : removed ≤ inserted) :
    (host-inserted) + removed + (inserted-removed) = host ∧
    (held (inserted-removed) = none ↔ inserted = removed) := by
  constructor
  · omega
  · simp [held]
    <;> omega

end SFT.Materials.ElectricalCorrespondence
