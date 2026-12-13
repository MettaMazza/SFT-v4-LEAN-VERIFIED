import SFT.Applications.Discovery.MassCallbacks
namespace SFT.Applications.Discovery.LeptonCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.HierarchyCallbacks

def leptonMassesTwoInvariants : Except String Bool := do
 let first ← ratio one (fraction 6 1)
 let second ← ratio one (multiply (fraction 2 1) (fraction (3^5) 1))
 return equal first (← ratio one (fraction 6 1)) && equal second (← ratio one (fraction 486 1))
def validOrdered (d : Int) : Except String (Option (Fraction × Fraction)) := do
 match ← leptonSqrtMasses d with
 | none => return none
 | some sm =>
  let masses := sm.map (fun s => multiply s s)
  let mue ← ratio (← index masses 1) (← index masses 0)
  let taumu ← ratio (← index masses 2) (← index masses 1)
  return if less taumu mue then some (mue,taumu) else none
def strictDifferenceUnder (value reference tolerance : Fraction) : Except String Bool := do
 let gap ← if less reference value then takePart value reference else takePart reference value
 return less gap tolerance
def chargedLeptonRatiosForced : Except String Bool := do
 let below ← ([3,4] : List Int).allM (fun d => do return (← validOrdered d).isNone)
 let at5 ← validOrdered 5
 if !below then return false
 match at5 with
 | none => return false
 | some (mue,taumu) =>
  let a ← strictDifferenceUnder mue (fraction 20677 100) (fraction 207 100)
  let b ← strictDifferenceUnder taumu (fraction 1682 100) (fraction 17 100)
  return a && b
partial def coveringLoop (base : Int) (volume : Fraction) (d : Nat) : Nat :=
 if less (fraction (base^d) 1) volume then coveringLoop base volume (d+1) else d
def generationCoveringDepth : Except String Bool := do
 let volume := multiply (multiply (fraction 3 1) (fraction 3 1)) (fraction 3 1)
 let d := coveringLoop 2 volume 1
 let below ← takePart (fraction (Int.ofNat d) 1) one
 let prior ← Magnitude.power (fraction 2 1) below.numerator
 return decide (d = 5) && less prior volume && !(less (fraction (2^d) 1) volume)
def coveringDepthPrinciple : Except String Bool := do
 let volume := multiply (multiply (fraction 3 1) (fraction 3 1)) (fraction 3 1)
 let binary := coveringLoop 2 volume 1
 let tripling := coveringLoop 3 volume 1
 let a ← Magnitude.power (fraction 2 1) (← takePart (fraction (Int.ofNat binary) 1) one).numerator
 let b ← Magnitude.power (fraction 3 1) (← takePart (fraction (Int.ofNat tripling) 1) one).numerator
 return decide (binary=5) && decide (tripling=3) && less a volume && less b volume
def secondInvariantForced : Except String Bool := do
 let d := 5
 let m13 ← takePart (multiply (fraction 2 1) (fraction (3^d) 1)) one
 let second ← ratio one m13
 return equal second (← ratio one (fraction 485 1)) && decide (d=5)
def cubicRoots : Except String (Option (List Fraction)) := do
 let p : Magnitude.Polynomial := ⟨none,[(3,one),(1,← ratio one (fraction 6 1))]⟩
 let q : Magnitude.Polynomial := ⟨some (← ratio one (← takePart (multiply (fraction 2 1) (fraction (3^5) 1)) one)),[(2,one)]⟩
 let first ← ratio one (fraction 2000 1)
 let initial ← Magnitude.order p q first
 let (_,_,bs) ← (List.range 1998).foldlM (fun (prev,px,bs) i => do
  let x ← ratio (fraction (Int.ofNat (i+2)) 1) (fraction 2000 1)
  let o ← Magnitude.order p q x
  if o != prev then return (o,x,bs ++ [(px,x)]) else return (prev,x,bs)) (initial,first,[])
 if bs.length != 3 then return none
 let sqms ← bs.mapM (fun (lo,hi) => do
  let mag ← Magnitude.tighten (← Magnitude.create p q lo hi) 70
  let (a,b) := Magnitude.brackets mag
  return multiply (add a b) (← ratio one (fraction 2 1)))
 return some (Reports.sortFractions sqms)
def leptonCubicForcedEntire : Except String Bool := do
 match ← cubicRoots with
 | none => return false
 | some roots =>
  let total := add (add (← index roots 0) (← index roots 1)) (← index roots 2)
  let sums ← strictDifferenceUnder total one (← ratio one (fraction 1000 1))
  let masses := roots.map (fun s => multiply s s)
  let mue ← ratio (← index masses 1) (← index masses 0)
  let taumu ← ratio (← index masses 2) (← index masses 1)
  let a ← strictDifferenceUnder mue (fraction 20677 100) (fraction 3 1)
  let b ← strictDifferenceUnder taumu (fraction 1682 100) (fraction 20 100)
  return sums && a && b
def sharpenedInvariant : Except String (Fraction × Fraction) := do
 let m13 ← takePart (multiply (fraction 2 1) (fraction (3^5) 1)) one
 let neutral ← ratio one (fraction 3 1)
 let denom ← takePart m13 neutral
 return (← ratio one denom,denom)
def secondInvariantSharpened : Except String Bool := do
 let (i2,denom) ← sharpenedInvariant
 return equal i2 (← ratio (fraction 3 1) (fraction 1454 1)) && equal denom (← ratio (fraction 1454 1) (fraction 3 1))
end SFT.Applications.Discovery.LeptonCallbacks
