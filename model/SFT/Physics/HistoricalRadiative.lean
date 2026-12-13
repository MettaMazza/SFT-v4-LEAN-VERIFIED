import SFT.Physics.FiniteLoopProofs

namespace SFT.Physics.HistoricalRadiative
open LeptonIntervals
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

-- PDG 2025, equations 10.16 and 10.24. Finite rational arithmetic only.
-- Interpreting the two Machin expressions as bounds for real pi uses
-- the Machin identity and the alternating remainder estimate externally.
def partialAngle (q : Nat) (hq : 0 < q) : Nat → Rat
 | 0 => zero
 | k+1 =>
   let d := (2*k+1)*q^(2*k+1)
   let term := normalize (if k%2 == 0 then 1 else -1) d
     (Nat.mul_pos (Nat.zero_lt_succ _) (Nat.pow_pos hq))
   add (partialAngle q hq k) term

def machin (n m : Nat) : Rat :=
 subtract (multiply (normalize 16 1 (by decide)) (partialAngle 5 (by decide) n))
          (multiply (normalize 4 1 (by decide)) (partialAngle 239 (by decide) m))

def rootLo := normalize 141421356 100000000 (by decide)
def rootHi := normalize 141421357 100000000 (by decide)
def term (g mass root piBound : Rat) : Except String Rat :=
 LeptonRatios.divide
  (multiply (normalize 3 1 (by decide)) (multiply g (multiply mass mass)))
  (multiply (normalize 8 1 (by decide)) (multiply root (multiply piBound piBound)))

-- g in units of 10^-12 GeV^-2, mass in units of 1/200 GeV.
def band (g mass : Nat) : Except String (Rat × Rat) := do
 let gf := normalize (.ofNat g) 1000000000000 (by decide)
 let mt := normalize (.ofNat mass) 200 (by decide)
 pure (← term gf mt rootHi (machin 7 6), ← term gf mt rootLo (machin 6 7))

theorem rootSquares : 141421356^2 < 2*100000000^2 ∧
    2*100000000^2 < 141421357^2 := by decide

theorem angleBounds :
 (normalize 314159265 100000000 (by decide)).blt (machin 6 7) = true ∧
 (machin 6 7).blt (machin 7 6) = true ∧
 (machin 7 6).blt (normalize 314159266 100000000 (by decide)) = true :=
 ⟨rfl,rfl,rfl⟩

def roundingCheck : Except String Bool := do
 let (lo,_) ← band 11663779 34522
 let (_,hi) ← band 11663791 34522
 pure ((normalize 9335 1000000 (by decide)).blt lo && lo.blt hi &&
       hi.blt (normalize 9345 1000000 (by decide)))

theorem endpointRounding : roundingCheck = .ok true := rfl
end SFT.Physics.HistoricalRadiative
