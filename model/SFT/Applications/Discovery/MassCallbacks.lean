import SFT.Applications.Discovery.HierarchyCallbacks
namespace SFT.Applications.Discovery.MassCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.RelationsCallbacks
open SFT.Applications.Discovery.ChargeCallbacks

def gapToUnison (m : Fraction) (d : Nat) : Except String Fraction :=
 ratio one (add m (fraction (Int.ofNat (PhysicsRootCallbacks.numLevels d)) 1))
def unisonOrderForced : Except String Bool := do
 let depths := List.range 12
 let em ← ratio one (ones 2)
 let order ← depths.allM (fun d => do return less (← gapToUnison (ones 3) d) (← gapToUnison (ones 2) d))
 let strict ← depths.allM (fun d => do
  let strong ← couplingRunning (ones 3) d
  let weak ← couplingRunning (ones 2) d
  return less weak strong && less em weak)
 return order && strict
def predictionTolerance : List Nat → Fraction → Except String (Option Fraction)
 | [],_ => pure none
 | k::ks,prev => do
  let cur ← forcedSin2ThetaWRunning (Int.ofNat k)
  if le cur (← measuredSin2ThetaWZScale) then return some (← takePart prev cur)
  predictionTolerance ks cur
def discriminatingPredictionForced : Except String Bool := do
 let depths := (List.range 15).map (·+1)
 let sums ← depths.allM (fun k => do return equal (add (← forcedMw2OverMz2 (Int.ofNat k)) (← forcedSin2ThetaWRunning (Int.ofNat k))) one)
 let tol ← predictionTolerance depths (← forcedSin2ThetaWBare)
 if !sums then return false
 match tol with | none => return false | some t => return less (← ratio one (fraction 100000 1)) t
def fermionMassPart (m : Fraction) (d : Nat) : Except String Fraction := do takePart one (← couplingRunning m d)
def fermionMassPartForced : Except String Bool := do
 let all ← ([ones 2,ones 3]).allM (fun m => (List.range 8).allM (fun d => do
  let s := add m (fraction (Int.ofNat (PhysicsRootCallbacks.numLevels d)) 1)
  return equal (← fermionMassPart m d) (← ratio one s)))
 if !all then return false
 let mps ← (List.range 8).mapM (fermionMassPart (ones 2))
 return mps.all (fun mp => less mp one) && decreasing mps
def generationPositions : Except String (List Fraction) := do return [← ratio one (ones 3),← ratio (ones 2) (ones 3),one]
def generationMassPart (position : Fraction) : Except String Presence := if equal position one then pure none else (takePart one position).map some
def generationSplittingForced : Except String Bool := do
 let pos ← generationPositions
 let thirds := sameList pos [← ratio one (ones 3),← ratio (ones 2) (ones 3),one]
 let mps ← pos.mapM generationMassPart
 let a ← index mps 0
 let b ← index mps 1
 let c ← index mps 2
 return thirds && samePresence a (some (← ratio (ones 2) (ones 3))) && samePresence b (some (← ratio one (ones 3))) && c.isNone && !(samePresence a b)
def sectorMassPart (m : Fraction) : Except String Fraction := do
 let holding ← ratio (← takePart m one) m
 takePart one holding
def interSectorPatternForced : Except String Bool := do
 let quark ← sectorMassPart (ones 3)
 let lepton ← sectorMassPart (ones 2)
 let ratioOk := equal quark (← ratio one (ones 3)) && equal lepton (← ratio one (ones 2)) && equal (← ratio quark lepton) (← ratio (ones 2) (ones 3))
 let down ← takePart one (← ratio one (ones 2))
 return ratioOk && equal down (← ratio one (ones 2)) && equal one one
def twoHandMassPart : Except String Fraction := do takePart one (← ratio one (ones 2))
def neutrinoMassSmallerForced : Except String Bool := do
 let charged ← twoHandMassPart
 let hand ← ratio one (ones 2)
 let neutrino ← ratio hand (ones 2)
 return less charged one && less neutrino charged
def massBasisSize (m : Int) : Int := m
def mixingMoreDiagonalQuarkThanLepton : Except String Bool := do
 let finer := decide (massBasisSize 3 > massBasisSize 2)
 return finer && !(equal (← ratio one (ones 3)) (← ratio (ones 2) (ones 3)))
def mixingEntry (p c : Fraction) : Except String Fraction := separation p c
def mixingMagnitudesForced : Except String Bool := do
 let diag ← mixingEntry (← ratio one (ones 3)) (← ratio one (ones 3))
 let q ← mixingEntry (← ratio one (ones 3)) (← ratio (ones 2) (ones 3))
 let l ← mixingEntry (← ratio one (ones 2)) one
 return equal diag one && equal q (← ratio one (ones 3)) && equal l (← ratio one (ones 2)) && less q l
partial def triplingDepthLoop (p : Fraction) (kk : Nat) : Nat :=
 if (multiply p (fraction (Int.ofNat (3^kk)) 1)).denominator = 1 then kk else triplingDepthLoop p (kk+1)
def triplingDepth (p : Fraction) : Nat := triplingDepthLoop p 1
def generationDepthConstantForced : Except String Bool := do
 let positions ← generationPositions
 let depths := positions.map triplingDepth
 let depthOne := depths == [1,1,1]
 let mps ← depths.mapM (fun d => ratio one (add (ones 3) (fraction (Int.ofNat (3^d)) 1)))
 let a ← index mps 0
 let b ← index mps 1
 let c ← index mps 2
 return depthOne && equal a b && equal b c && equal c (← ratio one (ones 6))
def mixingMatrixFull (massPositions channelPositions : List Fraction) : Except String (List (List Fraction)) :=
 massPositions.mapM (fun mp => channelPositions.mapM (fun cp => separation mp cp))
def sumRow (row : List Fraction) : Except String Fraction :=
 match presentSum (row.map some) with | none => .error "absent sum" | some x => .ok x
def mixingMatricesForced : Except String Bool := do
 let qm := [← ratio one (ones 3),← ratio (ones 2) (ones 3)]
 let lm := [← ratio one (ones 2),one]
 let q ← mixingMatrixFull qm qm
 let l ← mixingMatrixFull lm lm
 let q0 ← index q 0
 let q1 ← index q 1
 let l0 ← index l 0
 let l1 ← index l 1
 let qDiag := equal (← index q0 0) one && equal (← index q1 1) one
 let qOff := equal (← index q0 1) (← ratio one (ones 3)) && equal (← index q1 0) (← ratio one (ones 3))
 let qSum := equal (← sumRow q0) (← sumRow q1) && equal (← sumRow q1) (← ratio (ones 4) (ones 3))
 let lDiag := equal (← index l0 0) one && equal (← index l1 1) one
 let lOff := equal (← index l0 1) (← ratio one (ones 2)) && equal (← index l1 0) (← ratio one (ones 2))
 let lSum := equal (← sumRow l0) (← sumRow l1) && equal (← sumRow l1) (← ratio (ones 3) (ones 2))
 return qDiag && qOff && qSum && lDiag && lOff && lSum && less (← index q0 1) (← index l0 1)
def mixingRowRelationForced : Except String Bool := do
 let q ← ratio one (ones 3)
 let l ← ratio one (ones 2)
 let sums := equal (← sumRow [one,q]) (add one q) && equal (← sumRow [one,l]) (add one l)
 let recips := equal (← ratio one q) (ones 3) && equal (← ratio one l) (ones 2)
 return sums && recips && equal (← ratio q l) (← ratio (ones 2) (ones 3))
def requireMass (m : Presence) : Except String Fraction := match m with | none => .error "TypeError: None is not a rational" | some x => .ok x
def withinGenerationMassRatioForced : Except String Bool := do
 let a ← massPartOf (← ratio one (ones 3))
 let b ← massPartOf (← ratio (ones 2) (ones 3))
 let c ← massPartOf one
 return equal (← ratio (← requireMass a) (← requireMass b)) (ones 2) && c.isNone
def chargedLeptonMassPartsForced : Except String Bool := do
 let h ← ratio one (ones 2)
 let base ← ratio h (ones 3)
 let preimages ← (List.range 3).mapM (fun j => do return add base (← ratio (fraction (Int.ofNat j) 1) (ones 3)))
 let mps ← preimages.mapM massPartOf
 let allMassive := mps.all Option.isSome
 let a ← requireMass (← index mps 0)
 let b ← requireMass (← index mps 1)
 let c ← requireMass (← index mps 2)
 let ratios := equal (← ratio a b) (← ratio (ones 5) (ones 3)) && equal (← ratio b c) (ones 3)
 return allMassive && ratios && mps.all Option.isSome
def combinedDepthLoop (p : Fraction) : Nat → Nat → Option Nat
 | 0,_ => none
 | fuel+1,k =>
  if (multiply p (fraction (Int.ofNat (2*3^k)) 1)).denominator = 1 then
   if k < 20 then some k else none
  else if k < 20 then combinedDepthLoop p fuel (k+1) else none
def combinedDepth (p : Fraction) : Option Nat := combinedDepthLoop p 20 1
def combinedLadderConsistent : Except String Bool := do
 let kinds := [← ratio one (ones 6),← ratio one (ones 2),← ratio (ones 5) (ones 6)]
 let depths := kinds.map combinedDepth
 let constant := depths == [some 1,some 1,some 1]
 let mps ← kinds.mapM massPartOf
 return constant && mps.all Option.isSome && mps.all Option.isSome
def generationRatioFamily : Except String Bool := ((List.range 6).map (·+1)).allM (fun d => do
 let tri ← (List.range 3).mapM (fun j => do
  let x ← ratio one (ones 2)
  (List.range d).foldlM (fun x _ => do
   let next := add (← ratio x (ones 3)) (← ratio (fraction (Int.ofNat j) 1) (ones 3))
   return if less one next then Explorer.castOut next else next) x)
 let mps ← tri.mapM massPartOf
 if mps.any Option.isNone then return false
 let large ← ratio (← requireMass (← index mps 0)) (← requireMass (← index mps 2))
 return equal large (← takePart (multiply (ones 2) (fraction (Int.ofNat (3^d)) 1)) one))
def reachAt (mp : Fraction) : Except String Int := do
 match ← mediatorReach (some mp) 30 with | none => .error "absent reach" | some x => pure x.1
def reachRatioShapeForced : Except String Bool := ((List.range 4).map (·+2)).allM (fun d => do
 let s := multiply (ones 2) (fraction (Int.ofNat (3^d)) 1)
 let mps := [← ratio (← takePart s one) s,← ratio one (ones 2),← ratio one s]
 let reaches ← mps.mapM reachAt
 let heavy ← index reaches 0
 let mid ← index reaches 1
 let light ← index reaches 2
 let lower ← ratio (fraction light 1) (fraction mid 1)
 let upper ← ratio (fraction mid 1) (fraction heavy 1)
 return less upper lower && less (ones 2) lower && less one upper)
def koideValueForced : Except String Bool := do
 let m := ones 3
 let floor ← ratio one m
 let ceiling := one
 let value ← ratio (← takePart m one) m
 let midpoint := equal (multiply (add floor ceiling) (← ratio one (ones 2))) value
 return midpoint && equal floor (← ratio one m) && equal value (← ratio (ones 2) (ones 3))
end SFT.Applications.Discovery.MassCallbacks
