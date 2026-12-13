import SFT.Host.ListIteration
import SFT.Historical.Correspondence
import SFT.Historical.DarkSectors
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace HistoricalFrontier
open HistoricalFidelity HistoricalSearch HistoricalDerivation HistoricalDark HistoricalPhase
open SFT.Foundation SFT.Foundation.FoldCastLaws SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

-- V2 bio_frontier.py interprets the clearing depth as a division limit.
-- The examples distinguish reaching ONE from entering an odd cycle.
theorem clearing :
 walk 2 R(1,8)=R(1,2) ∧ walk 3 R(1,8)=one ∧
 walk 3 R(1,48)=R(1,6) ∧ walk 4 R(1,48)=R(1,3) ∧
 walk 5 R(1,64)=R(1,2) ∧ walk 6 R(1,64)=one ∧
 foldPart R(1,3)=R(2,3) ∧ walk 2 R(1,3)=R(1,3) := by
 repeat' first | constructor | rfl

theorem cappedExample : summary R(1,10) 5=some (1,4,5) ∧
 summary R(3,8) 4=some (3,1,4) := ⟨rfl,rfl⟩

theorem standing :
 scale 5 R(1,4)=some R(1,4) ∧ scale 5 R(1,2)=some R(1,2) ∧
 scale 5 R(3,4)=some R(3,4) := ⟨rfl,rfl,rfl⟩

def radius (initial n : Nat) := initial*2^n
theorem spacing (initial n : Nat) : radius initial (n+1)=radius initial n*2 := by
 unfold radius
 rw [Nat.pow_succ,SFT.Foundation.FractionReduction.mulAssoc]

theorem reciprocalHalving (r : Nat) (h : 0<r) :
 foldPart (normalizePart 1 (2*r) (by decide)
   (Nat.le_trans h (Nat.le_mul_of_pos_left r (by decide)))) =
 normalizePart 1 r (by decide) h := by
 rw [foldNormalized]
 apply normalizationByFactors _ _ _ _ 2
 · rw [← twoTimes]
   exact ExactCast.castRetains _ _ (Nat.mul_pos (by decide) h) (Nat.mul_le_mul_left 2 h)
 · rfl

-- Two disjoint period-three orbits modulo seven have equal populations.
-- Ranking these populations gives 3,3 and fails the proposed halving rule.
theorem equalPopulations :
 summary R(1,7) 3=some (0,3,3) ∧ summary R(3,7) 3=some (0,3,3) ∧
 (∀ m n, walk m R(1,7) ≠ walk n R(3,7)) :=
 ⟨rfl,rfl,HistoricalFidelity.disjoint⟩

-- Integer cubing brackets both exact centres within half a unit of the
-- fourth decimal place. No floating cube root enters the bin decision.
theorem centres :
 125985^3 < 2*100000^3 ∧ 2*100000^3 < 125995^3 ∧
 158735^3 < 4*100000^3 ∧ 4*100000^3 < 158745^3 := by decide

/-- For nonnegative z=p/q use the half-open bin centred at cbrt(k)-1,
    width 1/100. A zero denominator is rejected. -/
def inBin (k p q : Nat) : Bool :=
 let n := 200*(p+q)
 let centre := k*(200*q)^3
 q>0 && (n-q)^3 < centre && centre ≤ (n+q)^3

set_option genInjectivity false in
structure Bin where
 count : Nat
 smoothNum : Nat
 smoothDen : Nat

theorem Bin.mk.inj {x0 x1 x2 y0 y1 y2} (h : Bin.mk x0 x1 x2 = Bin.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Bin.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Bin.mk x0 x1 x2 = Bin.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Bin.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


/-- Compare the sum of observed/smoothed counts. The two subtracted units
    cancel when comparing the forced pair against a null pair. -/
def joint (x y : Bin) : Option (Nat × Nat) :=
 if x.smoothNum*y.smoothNum*x.smoothDen*y.smoothDen == 0 then none
 else some (x.count*x.smoothDen*y.smoothNum+y.count*y.smoothDen*x.smoothNum,
            x.smoothNum*y.smoothNum)

def passes (exceedances : Nat) := decide (100*exceedances < 10000)

def test (forced : Bin × Bin) (nullPairs : Array (Bin × Bin)) : Option (Nat × Bool) := do
 guard (nullPairs.size == 10000)
 let (a,b) ← joint forced.1 forced.2
 let mut n := 0
 for (x,y) in nullPairs.toList do
   let (c,d) ← joint x y
   if c*b ≥ a*d then n := n+1
 return (n,passes n)

theorem boundaries :
 inBin 2 2599 10000=true ∧ inBin 4 5874 10000=true ∧
 inBin 2 5874 10000=false ∧ inBin 4 2599 10000=false ∧
 inBin 2 1 0=false ∧ passes 99=true ∧ passes 100=false := by
 repeat' first | constructor | rfl
end HistoricalFrontier
