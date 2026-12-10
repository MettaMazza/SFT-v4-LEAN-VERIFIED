import SFT.Historical.Phase

namespace HistoricalPrediction
open HistoricalFidelity HistoricalPhase SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

/-- Skip whole periods after any witnessed return. -/
theorem skip (x : Part) (p : Nat) (h : walk p x = x) (k r : Nat) :
    walk (p*k+r) x = walk r x := by
  induction k with
  | zero => rw [Nat.mul_zero,Nat.zero_add]
  | succ k ih =>
    rw [Nat.mul_succ,Nat.add_comm (p*k) p,Nat.add_assoc,composeWalk,h,ih]

theorem jump (x : Part) (a p : Nat) (hp : 0 < p) (h : walk p (walk a x) = walk a x) (n : Nat) :
    walk (a+n) x = walk (n%p) (walk a x) := by
  rw [composeWalk]
  have t := skip (walk a x) p h (n/p) (n%p)
  rw [Nat.add_comm,SFT.Foundation.FractionReduction.remainderQuotient n p hp] at t
  exact t

theorem googol : walk (10^100) R(13,80) = R(3,5) := by
  have start : walk 4 R(13,80) = R(3,5) := rfl
  have cycle : walk 4 (walk 4 R(13,80)) = walk 4 R(13,80) := by
    rw [start]
    rfl
  have t := jump R(13,80) 4 4 (by decide) cycle (10^100-4)
  have e : 4+(10^100-4:Nat)=10^100 := by decide
  have m : (10^100-4:Nat)%4=0 := by decide
  rw [e,m,start] at t
  exact t

theorem sameDenominator :
    walk (10^100) R(27,80) = R(2,5) := by
  have start : walk 4 R(27,80) = R(2,5) := rfl
  have cycle : walk 4 (walk 4 R(27,80)) = walk 4 R(27,80) := by
    rw [start]
    rfl
  have t := jump R(27,80) 4 4 (by decide) cycle (10^100-4)
  have e : 4+(10^100-4:Nat)=10^100 := by decide
  have m : (10^100-4:Nat)%4=0 := by decide
  rw [e,m,start] at t
  exact t

-- The V1 circle report gives 112. Test the least return after clearing 4.
def firstReturn (x : Part) (bound : Nat) :=
  ((List.range bound).map Nat.succ).find? (returns x)
theorem circle :
    walk 2 R(355,452)=R(16,113) ∧
    firstReturn R(16,113) 112=some 28 ∧
    walk 1 R(11,14)=R(4,7) ∧ firstReturn R(4,7) 7=some 3 := by
  repeat' first | constructor | rfl
end HistoricalPrediction
