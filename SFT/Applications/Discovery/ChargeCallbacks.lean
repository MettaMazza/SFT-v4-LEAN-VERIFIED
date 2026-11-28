import SFT.Applications.Discovery.ElectromagnetismCallbacks
namespace SFT.Applications.Discovery.ChargeCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks

def mediatorSelfCharge (colour : Presence) : Presence := colour
def totalChargeSource (matter colour : Presence) : Presence := presentSum [matter,mediatorSelfCharge colour]
def selfCouples (colour : Presence) : Bool := (mediatorSelfCharge colour).isSome
def accumulatedSource (matter colour : Presence) (levels : Int) : Presence := presentSum (matter :: List.replicate levels.toNat (mediatorSelfCharge colour))
def greaterPresence (a b : Presence) : Except String Bool := match a with
 | none => .error "absent presence is not ordered"
 | some a => match b with
  | none => .error "absent presence is not ordered"
  | some b => .ok (less b a)
def runs (colour : Presence) (matter : Presence := some one) : Except String Bool := greaterPresence (accumulatedSource matter colour 8) (accumulatedSource matter colour 1)
def strongerWithRange (colour : Presence) (matter : Presence := some one) : List Presence := [1,2,4,8].map (accumulatedSource matter colour)
def tubeField (r : Fraction) (enclosed coupling : Fraction := one) : Except String Fraction := fieldStrength r enclosed 1 coupling
def separationWork (a b : Fraction) (steps : Int) (enclosed coupling : Fraction := one) (d : Int := 1) : Except String Presence := do
 let span ← takePart b a
 let dr ← ratio span (fraction steps 1)
 let (_,terms) ← (List.range steps.toNat).foldlM (fun (r,terms) _ => do
  let term := multiply (← fieldStrength r enclosed d coupling) dr
  pure (add r dr,terms ++ [some term])) (a,[])
 return presentSum terms

def confines (enclosed coupling : Fraction := one) : Except String (Bool × Bool) := do
 let near1 ← separationWork one (fraction 2 1) 200 enclosed coupling 1
 let far1 ← separationWork (fraction 2 1) (fraction 4 1) 400 enclosed coupling 1
 let tube ← greaterPresence far1 near1
 let near3 ← separationWork one (fraction 2 1) 200 enclosed coupling 3
 let far3 ← separationWork (fraction 2 1) (fraction 4 1) 400 enclosed coupling 3
 return (tube,← greaterPresence near3 far3)

def reachSteps (mass floor : Fraction) : Nat → Nat → Fraction → Presence → Except String (Nat × Presence)
 | 0,t,forward,rest => .ok (t,presentSum [some forward,rest])
 | remaining+1,t,forward,rest => do
  let captured := multiply forward mass
  let next ← takePart forward captured
  let rest' := presentSum [rest,some captured]
  if less next floor then return (t+1,presentSum [some next,rest'])
  reachSteps mass floor remaining (t+1) next rest'
def mediatorReach (mass : Presence) (floorK : Int := 20) (maxTicks : Int := 4000) : Except String (Option (Int × Presence)) := do
 match mass with
 | none => return none
 | some mass =>
  if floorK < 0 then throw "both arguments should be Rational instances"
  let (t,total) ← reachSteps mass (fraction 1 (2^floorK.toNat)) maxTicks.toNat 0 one none
  return some (if maxTicks < 0 then maxTicks else Int.ofNat t,total)
def rangeShortensWithMass (small large : Fraction) (floorK : Int := 20) : Except String Bool := do
 let a ← mediatorReach (some small) floorK
 let b ← mediatorReach (some large) floorK
 return match a with | none => false | some a => match b with | none => false | some b => decide (b.1<a.1)

def criticalCoupling (m : Fraction) : Except String Fraction := do ratio (← takePart m one) m
def channelSplit (m : Fraction) : Except String (Fraction × Fraction) := do
 let charged ← criticalCoupling m
 return (charged,← takePart one charged)
def mixingRatio (m : Fraction) : Except String Fraction := do let (c,n) ← channelSplit m; ratio n c
def splitForcedAndConserved (m : Fraction) : Except String Bool := do
 let (c,n) ← channelSplit m
 return equal c (← criticalCoupling m) && equal n (← ratio one m) && equal (add c n) one
def preservedCombination (m : Fraction) : Except String Presence := do let (c,n) ← channelSplit m; return presentSum [some c,some n]
def massPartOf (part : Fraction) : Except String Presence := if equal part one then .ok none else (takePart one part).map some
def masslessMassiveSplit (m : Fraction) : Except String (Bool × Bool × Bool) := do
 let (c,n) ← channelSplit m
 let combo ← preservedCombination m
 let comboMass ← match combo with | none => .error "absent combination" | some p => massPartOf p
 let massless := comboMass.isNone && (← mediatorReach comboMass).isNone
 let cMass ← massPartOf c
 let charged := cMass.isSome && (← mediatorReach cMass).isSome
 let nMass ← massPartOf n
 return (massless,charged,nMass.isSome && (← mediatorReach nMass).isSome)

def transverseWidth (colour : Presence) (length : Int) (w0 : Fraction := one) : Except String Fraction :=
 match mediatorSelfCharge colour with
 | none => .ok (multiply w0 (fraction length 1))
 | some sc => ratio w0 (add one sc)
def formsTube (colour : Presence) : Except String Bool := do return equal (← transverseWidth colour 100) (← transverseWidth colour 1)
def fieldValueAdmissible (v : Presence) : Bool := match v with | none => false | some v => le v one
def symmetricVacuumAvailable : Bool := fieldValueAdmissible none
def vacuumDisplaced : Bool := !symmetricVacuumAvailable && fieldValueAdmissible (some one)
def strongFieldCorrections (colour : Presence) (rounds : Int := 5) (matter : Fraction := one) : Except String (List Presence) := do
 let (_,out) ← (List.range rounds.toNat).foldlM (fun (prev,out) n => do
  let src := accumulatedSource (some matter) colour (Int.ofNat (n+1))
  match src with
  | none => throw "absent source"
  | some src =>
   let corr ← if less prev src then (takePart src prev).map some else pure none
   pure (src,out ++ [corr])) (matter,[])
 return out
def strongIsNonlinear (colour : Presence) : Except String Bool := do return (← strongFieldCorrections colour).all Option.isSome
def correctionsDoNotShrink (colour : Presence) : Except String Bool := do
 let c ← strongFieldCorrections colour
 return c.all Option.isSome && (c.zip (c.drop 1)).all (fun (a,b) => match a with | none => false | some a => match b with | none => false | some b => le a b)
def strongCarrierMass : Presence := none
def strongCarrierLuminal : Except String Bool := do return (← mediatorReach strongCarrierMass).isNone
def masslessAndConfining : Except String Bool := do return (← strongCarrierLuminal) && (← formsTube (some one))
def chargedCurrent (hand : Fraction) : Fraction := antipodal hand
def neutralCurrent (hand : Fraction) : Fraction := hand
def twoDistinctCurrents (hand : Fraction) : Bool := !(equal (chargedCurrent hand) hand) && equal (neutralCurrent hand) hand

def weakSteps (mass floor : Fraction) : Nat → Fraction → Except String Presence
 | 0,forward => .ok (some forward)
 | n+1,forward => do
  let next ← takePart forward (multiply forward mass)
  if less next floor then return none
  weakSteps mass floor n next
def weakForceAt (ticks : Int) (mass : Fraction) : Except String Presence := weakSteps mass (fraction 1 (2^20)) ticks.toNat one
def finiteRangeLaw (mass : Fraction := fraction 1 8) : Except String Bool := do return (← weakForceAt 5 mass).isSome && (← weakForceAt 400 mass).isNone

def effectiveCoupling (colour : Presence) (level : Int) (matter : Fraction := one) : Except String Fraction := do
 match accumulatedSource (some matter) colour level with | none => throw "absent source" | some src => ratio src matter
def betaStep (colour : Presence) (level : Int) (matter : Fraction := one) : Except String Presence := do
 let g0 ← effectiveCoupling colour level matter
 let g1 ← effectiveCoupling colour (level+1) matter
 if less g0 g1 then return some (← takePart g1 g0)
 return none
def betaSlopeConstant (colour : Presence) : Except String Bool := do
 let steps ← [1,2,3,4,5].mapM (fun k => betaStep colour k)
 return steps.all Option.isSome && (steps.zip (steps.drop 1)).all (fun (a,b) => samePresence a b)
def channelMassPart (channel : Fraction) : Except String Fraction := takePart one channel
def weakMassRatio (m : Fraction) : Except String Fraction := do
 let (c,n) ← channelSplit m
 ratio (← channelMassPart c) (← channelMassPart n)
def massRatioForced (m : Fraction) : Except String Bool := do return equal (← weakMassRatio m) (← ratio one (← takePart m one))

def testSelfCoupling : Bool := !selfCouples none && selfCouples (some one) && samePresence (totalChargeSource (some (fraction 2 1)) none) (some (fraction 2 1)) && samePresence (totalChargeSource (some (fraction 2 1)) (some one)) (some (fraction 3 1))
def testRunning : Except String Bool := do
 let a := strongerWithRange (some one)
 let b := strongerWithRange none
 return !(← runs none) && (← runs (some one)) && (← (a.zip (a.drop 1)).allM (fun (a,b) => greaterPresence b a)) && (b.zip (b.drop 1)).all (fun (a,b) => samePresence a b)
def testFluxTube : Except String Bool := do return !(← formsTube none) && (← formsTube (some one)) && !(equal (← transverseWidth none 100) (← transverseWidth none 1)) && equal (← transverseWidth (some one) 100) (← transverseWidth (some one) 1)
def testSymmetryBreaking : Except String Bool := do return !symmetricVacuumAvailable && vacuumDisplaced && samePresence (← preservedCombination (fraction 2 1)) (some one)
def testStrongFieldEq : Except String Bool := do return (← strongIsNonlinear (some one)) && (← correctionsDoNotShrink (some one)) && !(← strongIsNonlinear none)
def testStrongLuminal : Except String Bool := do return (← strongCarrierLuminal) && (← masslessAndConfining)
def testWeakCurrents : Bool :=
 let lo := multiply (fraction 2 5) half
 let hi := antipodal lo
 equal (chargedCurrent lo) hi && equal (neutralCurrent lo) lo && twoDistinctCurrents lo
def testWeakForceLaw : Except String Bool := do return (← finiteRangeLaw) && (← weakForceAt 5 (fraction 1 8)).isSome
def testBetaSlope : Except String Bool := do return (← betaSlopeConstant (some one)) && (← betaStep none 1).isNone
def testWeakMassRatio : Except String Bool := do return (← [2,3,4].allM (fun m => massRatioForced (fraction m 1))) && equal (← weakMassRatio (fraction 3 1)) half
def testMixing : Except String Bool := do
 let ok ← ([2,3] : List Int).allM (fun m => do
  let m := fraction m 1
  let (c,n) ← channelSplit m
  return equal (add c n) one && (← splitForcedAndConserved m))
 return ok && equal (← mixingRatio (fraction 2 1)) one && equal (← mixingRatio (fraction 3 1)) half
def testMasslessMassiveSplit : Except String Bool := ([2,3] : List Int).allM (fun m => do
 let m := fraction m 1
 if !(samePresence (← preservedCombination m) (some one)) then return false
 let (a,b,c) ← masslessMassiveSplit m
 return a && b && c)
def testMassiveRange : Except String Bool := do
 if (← mediatorReach none).isSome then return false
 let r2 ← mediatorReach (some half)
 let r8 ← mediatorReach (some (fraction 1 8))
 match r2 with
 | none => return false
 | some r2 => match r8 with
  | none => return false
  | some r8 => return samePresence r2.2 (some one) && samePresence r8.2 (some one) && decide (r2.1<r8.1) && (← rangeShortensWithMass (fraction 1 32) half)
def testConfinement : Except String Bool := do
 let a ← tubeField one
 let b ← tubeField (fraction 2 1)
 let c ← tubeField (fraction 4 1)
 let (linear,free) ← confines
 return equal a b && equal b c && equal (← fieldStrength (fraction 2 1) one 3) (fraction 1 4) && linear && free
end SFT.Applications.Discovery.ChargeCallbacks
