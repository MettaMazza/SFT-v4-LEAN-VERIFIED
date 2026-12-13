import SFT.Historical.LoopReturn
namespace HistoricalPhysics
open HistoricalLoop
def mul (x y : Q) : Q := (x.1*y.1,x.2*y.2)
def divQ (x y : Q) : Q := (x.1*y.2,x.2*y.1)
def sq (x : Q) := mul x x
def inside (v l u : Q) := !decide (ltQ v l) && !decide (ltQ u v) &&
 [v,l,u].all (fun x => x.2 != 0) && !decide (ltQ u l)

-- VII-2 and IX-8. The denominator comparison is the original finite
-- calculation. It contains no integration of gravitational dynamics.
def wave (field density permeability : Nat) : Q := (field^2,permeability*density)
theorem waveReadings : ltQ (wave 1 4 1) (wave 2 4 1) ∧
 ltQ (wave 2 4 1) (wave 2 1 1) ∧ eqQ (wave 2 4 1) (4,4) := by decide
theorem unitPermeability (b d : Nat) : wave b d 1 = (b^2,d) := by
 unfold wave
 rw [Nat.one_mul]
def returnsAfter (n p q : Nat) := (n*p)%q
theorem resonanceExamples :
 returnsAfter 1 1 1=0 ∧ returnsAfter 2 1 2=0 ∧ returnsAfter 3 2 3=0 ∧
 returnsAfter 13 1 13=0 ∧ 2<13 := by decide

-- B3 uses only the charged source count and the constant neutral half.
def running (k : Nat) : Q :=
 let c := (k+1,k+2)
 let n := (1,2)
 divQ (sq n) (add (sq c) (sq n))
def firstCrossing (v : Q) : Option Nat :=
 ((List.range 59).map Nat.succ).find? fun i =>
   decide (ltQ v (running (i-1))) && !decide (ltQ v (running i))
theorem earlierCrossing : eqQ (running 0) (1,2) ∧
 ((List.range 15).all fun k => decide (ltQ (running (k+1)) (running k))) = true ∧
 firstCrossing (23113,100000) = some 10 ∧
 ltQ (running 10) (23113,100000) ∧ ltQ (23113,100000) (running 9) := by decide

def branching (m : Nat) : Q := (m-1,m)
theorem scaling :
 eqQ (branching 2) (1,2) ∧ eqQ (mul (branching 2) (3-1,1)) (1,1) ∧
 eqQ (add (mul (2,1) (branching 2)) (1,1)) (2,1) ∧
 eqQ (branching 3) (2,3) ∧ eqQ (add (1,1) (branching 3)) (5,3) := by decide

def abundance (r : Q) := divQ (add r r) (add (1,1) r)
def isotope (r : Q) := mul (abundance r) (59,60)
theorem freezeOut :
 eqQ (abundance (1,7)) (1,4) ∧ ltQ (abundance (1,7)) (3,4) ∧
 eqQ (isotope (1,7)) (59,240) ∧
 inside (abundance (1,7)) (489,2000) (2471,10000) = false ∧
 inside (isotope (1,7)) (489,2000) (2471,10000) = true := by decide

-- V2 Route B. Units are meV. Enclose each square root by squaring
-- positive rational endpoints. Bound the difference without subtraction.
def middle (x : Q) := mul x (mul (307,1000) (978,1000))
def heavy (x : Q) := mul x (22,1000)
def mLo : Q := (8613942,1000000)
def mHi : Q := (8613943,1000000)
def hLo : Q := (50099900,1000000)
def hHi : Q := (50099901,1000000)
theorem massBrackets : ltQ (sq mLo) (742,10) ∧ ltQ (742,10) (sq mHi) ∧
 ltQ (sq hLo) (2510,1) ∧ ltQ (2510,1) (sq hHi) := by decide
theorem phaseEndpoints :
 ltQ (add (14841,10000) (heavy hHi)) (middle mLo) ∧
 ltQ (middle mHi) (add (14842,10000) (heavy hLo)) ∧
 ltQ (36884,10000) (add (middle mLo) (heavy hLo)) ∧
 ltQ (add (middle mHi) (heavy hHi)) (36885,10000) := by decide

-- Aligned ground index n=J-1. The old slope and intercept are anchored.
def anchored (j : Nat) := add (59,100) (mul (110,100) (j-1,1))
def terminal (j : Nat) : Q := (6*j-3,5)
def support : List (Nat × Nat) := [(70219,84833),(126780,136860),(161540,176220),(183000,210400),(221500,244500)]
def hits (law : Nat → Q) := support.zipIdx.map fun ((lo,hi),i) =>
 inside (law (i+1)) (sq (lo,100000)) (sq (hi,100000))
theorem sharedSupport : hits anchored = [true,true,true,true,true] ∧
 hits terminal = [true,true,true,true,true] ∧ ltQ (anchored 1) (terminal 1) := by decide
end HistoricalPhysics
