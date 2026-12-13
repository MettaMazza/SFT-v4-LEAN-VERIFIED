import SFT.Host.ListIteration
import Std.Data.HashMap
import SFT.Historical.Prediction
import SFT.Historical.Bidirectional
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace HistoricalMarket
open HistoricalPrediction HistoricalFidelity HistoricalPhase HistoricalSearch SFT.Foundation.ExactOperations
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

def price (n : Nat) := phase (walk n R(3,5)) (walk n R(2,3))
theorem cycle : [0,1,2,3,4].map price =
 [.ok R(14,15),.ok R(13,15),.ok R(11,15),.ok R(7,15),.ok R(14,15)] := rfl
theorem projection (n : Nat) : price (4*n) = price 0 := by
 unfold price
 have b := skip R(3,5) 4 rfl n 0
 have s := skip R(2,3) 4 rfl n 0
 rw [Nat.add_zero] at b s
 rw [b,s]
theorem distant : price (10^20) = .ok R(14,15) := by
 have e : (10^20:Nat)=4*(10^20/4) := by decide
 rw [e,projection]
 rfl

-- Prices in twentieths of a dollar as supplied in market_backtester.py.
def prices : Array Nat := #[3610,3625,3596,3642,3668,3658,3684,3702,3676,3690,
 3724,3750,3738,3762,3788,3776,3758,3782,3805,3830,3816,3842,3868,3858,3884,3902,3876,3890,3924,3950]
def step (q x : Nat) := if x+x>q then x+x-q else x+x
def advance (q : Nat) : Nat → Nat → Nat
 | 0,x => x
 | n+1,x => advance q n (step q x)
theorem fittedTrace : [0,1,2,3,4,5,6,7].map (fun n => walk n R(63,64)) =
 [R(63,64),R(31,32),R(15,16),R(7,8),R(3,4),R(1,2),one,one] := rfl

abbrev Ratio := Nat × Nat
def reduce (a b : Nat) : Ratio := let g := Nat.gcd a b; (a/g,b/g)
def less (x y : Ratio) := x.1*y.2 < y.1*x.2
instance (x y : Ratio) : Decidable (less x y) := inferInstanceAs (Decidable (x.1*y.2 < y.1*x.2))
def squareDiff (a b : Nat) := (a-b+(b-a))^2
def errorAt (data : Array Nat) (scale p q : Nat) : Ratio := Id.run do
 let mut x := p
 let mut sum := 0
 for v in data.toList do
   sum := sum + squareDiff (scale*x) (v*q)
   x := step q x
 return (sum,data.size*(scale*q)^2)

-- Enumerate unreduced pairs. Cross multiplication avoids floating tie errors.
def fit (data : Array Nat) (scale bound : Nat) (includeOne := true) : Option (Nat × Nat × Ratio) := Id.run do
 let mut best := none
 for q in List.range' (2) ((bound+1)-(2)) do
   for p in List.range' (1) (((if includeOne then q+1 else q))-(1)) do
     let loss := errorAt data scale p q
     if best.all (fun t : Nat × Nat × Ratio => less loss t.2.2) then best := some (p,q,loss)
 return best

def period (p q : Nat) : Option Nat := Id.run do
 let mut x := p
 for k in List.range' (1) ((q+2)-(1)) do
   x := step q x
   if x == p then return some k
 return none

def score (data : Array Nat) (p q : Nat) : Nat := Id.run do
 let mut x := p
 let mut count := 0
 for i in List.range' (1) ((data.size)-(1)) do
   let y := step q x
   if decide (y>x) == decide (data[i]!>data[i-1]!) then count := count+1
   x := y
 return count

set_option genInjectivity false in
structure Hit where
 p : Nat
 q : Nat
 wins : Nat
 per : Option Nat
 deriving Repr, Inhabited

theorem Hit.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Hit.mk x0 x1 x2 x3 = Hit.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Hit.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Hit.mk x0 x1 x2 x3 = Hit.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Hit.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def scan (data : Array Nat) (bound : Nat) : Array Hit := Id.run do
 let mut hits := #[]
 for q in List.range' (2) ((bound+1)-(2)) do
   for p in List.range' (1) ((q+1)-(1)) do
     let w := score data p q
     if 2*w ≥ data.size-1 then hits := hits.push ⟨p,q,w,period p q⟩
 return hits

def choose (hits : Array Hit) : Option Hit := Id.run do
 let mut counts : List (Nat × Nat) := []
 let mut order := #[]
 for h in hits.toList do
   if let some k := h.per then
     if (counts.lookup k).isNone then order := order.push k
     counts := (k,(counts.lookup k).getD 0 + 1)::counts
 let mut mode := none
 let mut high := 0
 for k in order.toList do
   if (counts.lookup k).getD 0 > high then
     mode := some k
     high := (counts.lookup k).getD 0
 let mut best : Option Hit := none
 for h in hits.toList do
   if mode.isNone || h.per == mode then
     if best.all (fun b => h.wins>b.wins || (h.wins==b.wins && h.q<b.q)) then best := some h
 return best

def strategy (data : Array Nat) (up : Nat → Bool) : Ratio := Id.run do
 let mut a := 1
 let mut b := 1
 for i in List.range' (1) ((data.size)-(1)) do
   let x := data[i-1]!
   let y := data[i]!
   if up i then
     a := a*y
     b := b*x
   else
     a := a*x
     b := b*y
 return reduce a b
end HistoricalMarket

namespace HistoricalMarket
def nearestEven (a b : Nat) :=
 let q := a/b
 let r := 2*(a%b)
 if r>b || (r==b && q%2==1) then q+1 else q

def quantize (xs : Array Nat) : Array Nat :=
 let peak := xs.toList.foldl max 0
 (xs.toList.map fun p => max 1 (min 100 (nearestEven (1000*p) (11*peak)))).toArray

def residue (q x : Nat) := if x%q==0 then q else x%q

def transitionHits (xs : Array Nat) (q depth : Nat) : Nat := Id.run do
 let mut hits := 0
 for i in List.range' (1) ((xs.size)-(1)) do
   if advance q depth (residue q xs[i-1]!) == residue q xs[i]! then hits := hits+1
 return hits

-- Operate on supplied observations so that a historical run never fetches
-- a replacement time series. Equal scores keep the first depth.
private def insertByScore {α : Type} (le : α → α → Bool) (x : α) : List α → List α
 | [] => [x]
 | y::ys => if le x y then x::y::ys else y::insertByScore le x ys
def orderByScore {α : Type} (xs : List α) (le : α → α → Bool) :=
 xs.foldr (insertByScore le) []

def tracker (xs : Array Nat) : Option (List (Nat × Nat) × Nat × Nat × Nat × Nat) := Id.run do
 if xs.size<2 || xs.toList.any (· == 0) then return none
 let states := quantize xs
 let positives := ((List.range 499).map (fun i => (i+2,transitionHits states (i+2) 1))).filter
   (fun t => 2*t.2 ≥ xs.size-1)
 let mut best := 1
 let mut high := 0
 for d in List.range' (1) ((101)-(1)) do
   let hits := transitionHits states 100 d
   if hits>high then
     best := d
     high := hits
 let next := advance 100 best states.back!
 return some (orderByScore positives (fun a b => a.2 ≥ b.2),best,high,next,step 100 next)

theorem roundingControls : nearestEven 5 2=2 ∧ nearestEven 7 2=4 ∧
 residue 100 200=100 ∧ step 100 50=100 ∧ step 100 100=100 := by
 repeat' first | constructor | rfl
end HistoricalMarket
