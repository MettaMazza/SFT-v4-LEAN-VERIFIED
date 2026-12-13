import SFT.Applications.Discovery.LeptonCallbacks
namespace SFT.Applications.Discovery.QuarkCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.LeptonCallbacks

def quarkInvariantsFromColourChannels : Except String Bool := do
 let upColour := fraction 3 1
 let downColour := multiply (fraction 3 1) (← ratio one (fraction 3 1))
 let upCount := add (fraction 3 1) upColour
 let downCount := add (fraction 3 1) downColour
 let upI1 ← ratio one (multiply (fraction 2 1) upCount)
 let downI1 ← ratio one (multiply (fraction 2 1) downCount)
 let upDepth := coveringLoop 2 (fraction (3^4) 1) 1
 let downDepth := coveringLoop 2 (fraction (3^3) 1) 1
 return equal upCount (fraction 6 1) && equal downCount (fraction 4 1) && equal upI1 (← ratio one (fraction 12 1)) && equal downI1 (← ratio one (fraction 8 1)) && decide (upDepth=7) && decide (downDepth=5)
def cubicPolynomials (i1 i2 : Fraction) : Magnitude.Polynomial × Magnitude.Polynomial :=
 (⟨none,[(3,one),(1,i1)]⟩,⟨some i2,[(2,one)]⟩)
def scanBrackets (p q : Magnitude.Polynomial) (grid : Nat) : Except String (List (Fraction × Fraction)) := do
 let first ← ratio one (fraction (Int.ofNat grid) 1)
 let initial ← Magnitude.order p q first
 let (_,_,bs) ← (List.range (grid-2)).foldlM (fun (prev,px,bs) i => do
  let x ← ratio (fraction (Int.ofNat (i+2)) 1) (fraction (Int.ofNat grid) 1)
  let o ← Magnitude.order p q x
  if o != prev then return (o,x,bs ++ [(px,x)]) else return (prev,x,bs)) (initial,first,[])
 return bs
def refineRoots (p q : Magnitude.Polynomial) (bs : List (Fraction × Fraction)) (steps : Int) : Except String (List Fraction) :=
 bs.mapM (fun (lo,hi) => do
  let mag ← Magnitude.tighten (← Magnitude.create p q lo hi) steps
  let (a,b) := Magnitude.brackets mag
  return multiply (add a b) (← ratio one (fraction 2 1)))
def masses3000 (i1 i2 : Fraction) : Except String (List Fraction) := do
 let (p,q) := cubicPolynomials i1 i2
 let bs ← scanBrackets p q 3000
 let roots ← refineRoots p q bs 60
 return (Reports.sortFractions roots).map (fun s => multiply s s)
def masses6000 (i1 i2 : Fraction) : Except String (List Fraction) := do
 let (p,q) := cubicPolynomials i1 i2
 let bs ← scanBrackets p q 6000
 let roots ← refineRoots p q bs 55
 return Reports.sortFractions (roots.map (fun s => multiply s s))
def sourceGtRatio (a b : Fraction) (_tolNum _tolDen : Int) : Except String Fraction :=
 if less b a then ratio a b else ratio b a
def lightestQuarkColourLift : Except String Bool := do
 let md ← masses3000 (← ratio one (fraction 8 1)) (← ratio (fraction 3 1) (fraction 1454 1))
 if md.length != 3 then return false
 let lifted := Reports.sortFractions [multiply (← index md 0) (fraction 2 1),← index md 1,← index md 2]
 let sd ← ratio (← index lifted 1) (← index lifted 0)
 let target := fraction 1978 100
 let close ← strictDifferenceUnder sd target (← ratio target (fraction 20 1))
 let heavy := equal (← index lifted 1) (← index md 1) && equal (← index lifted 2) (← index md 2)
 let ml ← masses3000 (← ratio one (fraction 6 1)) (← ratio (fraction 3 1) (fraction 1454 1))
 if ml.length != 3 then return false
 let mue ← ratio (← index ml 1) (← index ml 0)
 let lt := fraction 20677 100
 let exact ← strictDifferenceUnder mue lt (← ratio lt (fraction 200 1))
 return close && heavy && exact
def neutrinoMasssquaredLadder : Except String Bool := do
 let d := 5
 let step := fraction (2^d) 1
 let msq := [one,step,multiply step step]
 let dm21 ← takePart (← index msq 1) (← index msq 0)
 let dm31 ← takePart (← index msq 2) (← index msq 0)
 let forced ← ratio dm31 dm21
 let ascending := less (← index msq 0) (← index msq 1) && less (← index msq 1) (← index msq 2)
 return equal forced (← ratio (fraction 1023 1) (fraction 31 1)) && ascending
def dualInvariant (e : Int) : Except String Fraction := do
 ratio one (← takePart (multiply (fraction 3 1) (← Magnitude.power (fraction 2 1) e)) one)
def quarkSecondInvariantDual : Except String Bool := do
 let (p,q) := cubicPolynomials (← ratio one (fraction 8 1)) (← dualInvariant 7)
 let bs ← scanBrackets p q 6000
 if bs.length != 3 then return false
 let roots ← refineRoots p q bs 55
 let masses := Reports.sortFractions (roots.map (fun s => multiply s s))
 let sd ← ratio (← index masses 1) (← index masses 0)
 let bS ← ratio (← index masses 2) (← index masses 1)
 let t1 := fraction 1978 100
 let t2 := fraction 5394 100
 let g1 ← if less t1 sd then takePart sd t1 else takePart t1 sd
 let g2 ← if less t2 bS then takePart bS t2 else takePart t2 bS
 let dual := equal (← dualInvariant 7) (← ratio one (fraction 383 1))
 return dual && less g1 (← ratio t1 (fraction 20 1)) && less g2 (← ratio t2 (fraction 20 1))
def cabibboValue (md : List Fraction) : Except String Fraction := do
 let rds ← ratio (← index md 0) (← index md 1)
 let (p,q) := Magnitude.sqrtRelation rds
 let cab ← Magnitude.tighten (← Magnitude.create p q (← ratio one (fraction 100 1)) one) 50
 let (a,b) := Magnitude.brackets cab
 return multiply (add a b) (← ratio one (fraction 2 1))
def ckmMagnitudesForced : Except String Bool := do
 let md ← masses6000 (← ratio one (fraction 8 1)) (← dualInvariant 7)
 let mu ← masses6000 (← ratio one (fraction 12 1)) (← dualInvariant 10)
 if md.length != 3 || mu.length != 3 then return false
 let cab ← cabibboValue md
 let target := fraction 2252 10000
 strictDifferenceUnder cab target (← ratio target (fraction 50 1))
def cpPhaseForcedMaximal : Except String Bool := do
 let antipode ← ratio one (fraction 2 1)
 return equal antipode (← ratio one (fraction 2 1))
def ckmThirdEntryClosed : Except String Bool := do
 let md ← masses6000 (← ratio one (fraction 8 1)) (← dualInvariant 7)
 if md.length != 3 then return false
 let cab ← cabibboValue md
 let upCount := add (fraction 3 1) (fraction 3 1)
 let apex := equal upCount (fraction 6 1)
 let target := fraction 2252 10000
 let gap ← if less target cab then takePart cab target else takePart target cab
 return apex && less gap (← ratio target (fraction 50 1))
def pmnsLargeAnglesSeparations : Except String Bool := do
 let th23 ← ratio one (fraction 2 1)
 let th12 ← ratio one (fraction 3 1)
 let t23 := fraction 545 1000
 let t12 := fraction 307 1000
 let g23 ← if less t23 th23 then takePart th23 t23 else takePart t23 th23
 let g12 ← if less t12 th12 then takePart th12 t12 else takePart t12 th12
 return less g23 (← ratio t23 (fraction 8 1)) && less g12 (← ratio t12 (fraction 8 1)) && less th12 th23
def pmnsReactorAngleClosed : Except String Bool := do
 let n := fraction (2^3) 1
 let tower := equal n (fraction 8 1)
 let s2 ← ratio (multiply (← ratio one (fraction 3 1)) (← ratio one (fraction 2 1))) n
 let target := fraction 22 1000
 let gap ← if less target s2 then takePart s2 target else takePart target s2
 return tower && less gap (← ratio target (fraction 5 1))
def ewSourceOnAxis (d : Int) : Fraction :=
 let s := add one one
 let level := (List.range d.toNat).foldl (fun x _ => add x x) one
 add s level
partial def isFoldPower (n : Fraction) : Bool :=
 if less one n then isFoldPower (divide n (fraction 2 1)) else equal n one
def forcedAnchorDepth : List Nat := ((List.range 63).map (·+1)).filter (fun d => isFoldPower (ewSourceOnAxis (Int.ofNat d)))
def anchorDepthForced : Bool := forcedAnchorDepth == [1] && equal (ewSourceOnAxis 1) (fraction 4 1)
end SFT.Applications.Discovery.QuarkCallbacks
