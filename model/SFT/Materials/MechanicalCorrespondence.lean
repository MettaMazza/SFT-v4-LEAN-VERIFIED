import SFT.Materials.MechanicalLedgerLaws

import SFT.Foundation.FractionReduction
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic
open SFT.Foundation.FractionReduction (subtractAdd)
namespace SFT.Materials.MechanicalCorrespondence
open MechanicalLedgerLaws CrystallographyLaws MicrostructureLaws

-- Unlike positive(), the source yield loop only compares a load against one.
-- Retain the original load type, including exact fractional loads, in the result.
def yieldWith {α : Type} (belowOne : α → Bool) (xs : List (α × String)) :
    Except String (List (α × String) × Option Nat × Option α) := do
  if xs.length < 2 || xs.any (fun x => belowOne x.1 || !["recoverable","retained"].contains x.2) then
    throw "yield path invalid"
  let first := xs.zipIdx.find? (fun x => x.1.2 == "retained")
  pure (xs,first.map (fun x => x.2+1),first.map (fun x => x.1.1))

def rationalYield := yieldWith (fun x : Rat => decide (x < 1))

theorem integerYield (xs : States) :
    yieldWith (fun x : Int => decide (x < 1)) xs = yieldPath xs := rfl

theorem retainedFraction :
    rationalYield [(1,"recoverable"),(3/2,"retained"),(2,"retained")] =
      .ok ([(1,"recoverable"),(3/2,"retained"),(2,"retained")],some 2,some (3/2)) := by
  with_unfolding_all rfl

theorem noRetainedLoad :
    rationalYield [(1,"recoverable"),(3/2,"recoverable")] =
      .ok ([(1,"recoverable"),(3/2,"recoverable")],none,none) := by
  with_unfolding_all rfl

theorem absenceTogether (applied recovered : Nat) (h : recovered ≤ applied) :
    (held (applied-recovered) = none ↔ recovered = applied) ∧
    (part (applied-recovered) applied = none ↔ recovered = applied) := by
  have restore := subtractAdd applied recovered h
  cases e : applied-recovered with
  | zero =>
    rw [e,Nat.zero_add] at restore
    exact ⟨⟨fun _ => restore,fun _ => rfl⟩,⟨fun _ => restore,fun _ => rfl⟩⟩
  | succ n =>
    have distinct : recovered ≠ applied := by
      intro eq
      subst recovered
      rw [Nat.sub_self] at e
      contradiction
    exact ⟨⟨(fun he => nomatch he),fun eq => (distinct eq).elim⟩,
           ⟨(fun he => nomatch he),fun eq => (distinct eq).elim⟩⟩

theorem propagationInclusive (cycles start : Nat) (hp : 1 ≤ start) (h : start ≤ cycles) :
    (start-1) + (cycles-start+1) = cycles := by
  calc
   _ = (start-1+1)+(cycles-start) := by rw [Nat.add_comm (cycles-start) 1, Nat.add_assoc]
   _ = start+(cycles-start) := congrArg (· + (cycles-start)) (subtractAdd start 1 hp)
   _ = cycles := (Nat.add_comm _ _).trans (subtractAdd cycles start h)

theorem ruptureElapsed (first last rupture : Nat) (h : first ≤ last) (k : last ≤ rupture) :
    first + (rupture-first) = rupture := (Nat.add_comm _ _).trans (subtractAdd rupture first (Nat.le_trans h k))

theorem impactUnique (total absorbed rebound damage : Nat)
    (h : absorbed + rebound + damage = total) :
    damage = total - (absorbed + rebound) := by
  subst total
  rw [Nat.add_comm (absorbed+rebound) damage,SFT.Foundation.ExactCast.addSubtract]

end SFT.Materials.MechanicalCorrespondence
