import SFT.Materials.ElecLedgerLaws
import SFT.Materials.ThermalCorrespondence

namespace SFT.Materials.ElectricalCorrespondence
open MechanicalLedgerLaws (ratio)
open CrystallographyLaws (held)
open SFT.Host.NaturalRatLaws
open scoped SFT.Host.RationalArithmetic

theorem sumParts (flows : List Nat) (total : Nat) :
    (flows.map (fun f => ratio f total)).sum = ratio flows.sum total := by
  cases total with
  | zero =>
    induction flows with
    | nil => rfl
    | cons x xs ih =>
      exact (congrArg (SFT.Host.NatFraction.add (ratio x 0)) ih).trans rfl
  | succ d =>
    have hd := Nat.succ_pos d
    have rep (xs : List Nat) :
        Represents ((xs.map (fun f => ratio f (d+1))).sum) xs.sum (d+1) := by
      induction xs with
      | nil =>
        have hz := wholeAt 0 (d+1)
        rw [Nat.zero_mul] at hz
        exact hz
      | cons f fs ih => exact plus (ofRatio f _ hd) ih
    exact unique hd (rep flows) (ofRatio _ _ hd)

theorem transferenceClosure (flows : List Nat) (h : 0 < flows.sum) :
    (flows.map (fun f => ratio f flows.sum)).sum = 1 := by
  rw [sumParts]
  have one := wholeAt 1 flows.sum
  rw [Nat.one_mul] at one
  exact unique h (ofRatio _ _ h) one

theorem labelledClosure (rows : List (String × Nat)) (h : 0 < (rows.map Prod.snd).sum) :
    let n := (rows.map Prod.snd).sum
    let parts := rows.map fun x => (x.1,ratio x.2 n)
    (parts.map Prod.snd).sum = 1 := by
  let n := (rows.map Prod.snd).sum
  have labels (rs : List (String × Nat)) :
      ((rs.map fun x => (x.1,ratio x.2 n)).map Prod.snd) =
      ((rs.map Prod.snd).map fun f => ratio f n) := by
    induction rs with
    | nil => rfl
    | cons x xs ih => exact congrArg (ratio x.2 n :: ·) ih
  dsimp only
  rw [labels rows]
  exact transferenceClosure _ h

theorem reciprocalClosure (r area length : Nat) (hr : 0 < r) (ha : 0 < area) (hl : 0 < length) :
    let rho := ratio (r*area) length
    rho * (1/rho) = 1 := by
  have hn := Nat.mul_pos hr ha
  have rho := ofRatio (r*area) length hl
  have inv := times (ofWhole 1) (inverse rho hn)
  rw [Nat.one_mul,Nat.one_mul] at inv
  have result := times rho inv
  rw [Nat.mul_comm length (r*area)] at result
  have one := wholeAt 1 ((r*area)*length)
  rw [Nat.one_mul] at one
  exact unique (Nat.mul_pos hn hl) result one

theorem barrierClosure (incident transmitted reflected : Nat)
    (hp : 0 < incident) (hc : transmitted + reflected = incident) :
    ratio transmitted incident + ratio reflected incident = 1 := by
  have result := plus (ofRatio transmitted incident hp) (ofRatio reflected incident hp)
  rw [hc] at result
  have one := wholeAt 1 incident
  rw [Nat.one_mul] at one
  exact unique hp result one

theorem insertionBalance (host inserted removed : Nat)
    (hi : inserted ≤ host) (hr : removed ≤ inserted) :
    (host-inserted) + removed + (inserted-removed) = host ∧
    (held (inserted-removed) = none ↔ inserted = removed) := by
  constructor
  · rw [Nat.add_assoc,Nat.add_comm removed (inserted-removed),SFT.Foundation.FractionReduction.subtractAdd _ _ hr,SFT.Foundation.FractionReduction.subtractAdd _ _ hi]
  · have undo := SFT.Foundation.FractionReduction.subtractAdd _ _ hr
    cases e : inserted-removed with
    | zero =>
      rw [e,Nat.zero_add] at undo
      exact ⟨fun _ => undo.symm, fun _ => rfl⟩
    | succ n =>
      constructor
      · intro h
        cases h
      · intro h
        subst removed
        have hz := SFT.Foundation.ExactCast.addSubtract 0 inserted
        rw [Nat.zero_add] at hz
        rw [hz] at e
        cases e

end SFT.Materials.ElectricalCorrespondence
