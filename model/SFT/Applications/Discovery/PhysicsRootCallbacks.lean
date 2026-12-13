import SFT.Applications.Discovery.FoundationCallbacks
namespace SFT.Applications.Discovery.PhysicsRootCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Explorer
open SFT.Applications.Discovery.FoundationCallbacks

-- Original pure/wave.py operations.
def rotate (phase step : Fraction) : Fraction := castOut (add phase step)
def relativePhase (p1 p2 : Fraction) : Except String Fraction := do
 if equal p2 one then return p1
 return castOut (add p1 (← takePart one p2))
def beatFrequency (f1 f2 : Fraction) : Except String Fraction :=
 if equal f1 f2 then .ok one else if less f2 f1 then takePart f1 f2 else takePart f2 f1

def relativeAdvance (relative : List Fraction) : Except String (Option Fraction) := do
 let pairs := relative.zip (relative.drop 1)
 match pairs with
 | [] => return none
 | (a,b)::_ =>
  let first ← relativePhase b a
  let results ← pairs.mapM (fun (x,y) => do return equal (← relativePhase y x) first)
  return if results.all id then some first else none

def waveRun (f1 f2 : Fraction) (ticks : Nat) (p1 p2 : Option Fraction := none) : Except String (List Fraction) := do
 let state ← (List.range ticks).foldlM (fun (out,a,b) _ => do
  let a := rotate a f1
  let b := rotate b f2
  let relative ← relativePhase a b
  return (out++[relative],a,b)) (([],p1.getD f1,p2.getD f2) : List Fraction × Fraction × Fraction)
 return state.1

-- Original correspondence.py root calculations and independent target operations.
def expansionFactor (m : Int := 2) : Int := m
def branchesPerFold (m : Int := 2) : Int := m
def thermoInverts (m : Int) : Bool := decide (m≥2)
def syncThreshold (m : Int := 2) : Except String Fraction :=
 if m=0 then .error "Fraction(1, 0)" else takePart one (fraction 1 m)
def syncMatchesFramework (m : Int) : Except String Bool := do
 let left ← syncThreshold m
 let right ← syncThreshold m
 return equal left right

def levelSpacing (k : Nat) : Fraction := fraction 1 (Int.ofNat (2^k))
def numLevels (k : Nat) : Nat := 2^k
def spectrumLevel (level : Nat) (spacing : Fraction) : Fraction :=
 (List.range level).foldl (fun value _ => add value spacing) (multiply spacing half)
def oscillatorForm (level : Nat) (spacing : Fraction) : Fraction := multiply (fraction (Int.ofNat (2*level+1)) 2) spacing

def frameworkUniform (depth : Nat) : Except String Bool := do
 let points := evenLattice (2^depth)
 let gs ← gaps points
 return match gs with | [] => true | first::_ => gs.all (fun x => equal x first)

set_option genInjectivity false in
structure ThermoRow where
 m : Int
 expansion : Int
 branches : Int
 matched : Bool

theorem ThermoRow.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : ThermoRow.mk x0 x1 x2 x3 = ThermoRow.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem ThermoRow.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : ThermoRow.mk x0 x1 x2 x3 = ThermoRow.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact ThermoRow.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

set_option genInjectivity false in
structure SyncRow where
 m : Int
 framework : Fraction
 matched : Bool

theorem SyncRow.mk.inj {x0 x1 x2 y0 y1 y2} (h : SyncRow.mk x0 x1 x2 = SyncRow.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem SyncRow.mk.inj_iff {x0 x1 x2 y0 y1 y2} : SyncRow.mk x0 x1 x2 = SyncRow.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact SyncRow.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure QuantisationRow where
 depth : Nat
 count : Nat
 spacing : Fraction
 uniform : Bool

theorem QuantisationRow.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : QuantisationRow.mk x0 x1 x2 x3 = QuantisationRow.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem QuantisationRow.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : QuantisationRow.mk x0 x1 x2 x3 = QuantisationRow.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact QuantisationRow.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def testThermo (ms : List Int := [2,3,4,5]) : List ThermoRow × Bool :=
 let rows := ms.map (fun m =>
  let expansion := expansionFactor m
  let branches := branchesPerFold m
  {m,expansion,branches,matched := decide (expansion=m ∧ branches=m) && thermoInverts m : ThermoRow})
 (rows,rows.all (fun row => row.matched))
def testSync (ms : List Int := [2,3,4,5,6]) : Except String (List SyncRow × Bool) := do
 let rows ← ms.mapM (fun m => do
  let framework ← syncThreshold m
  let matched ← syncMatchesFramework m
  return {m,framework,matched : SyncRow})
 return (rows,rows.all (fun row => row.matched))
def testQuantisation (ks : List Nat := [1,2,3,4,5]) : Except String (List QuantisationRow × Bool) := do
 let rows ← ks.mapM (fun depth => do
  let count := numLevels depth
  let uniform ← frameworkUniform depth
  return {depth,count,spacing := levelSpacing depth,uniform : QuantisationRow})
 return (rows,rows.all (fun row => row.uniform))

def testSpectrumForm (spacing : Fraction := fraction 1 1) (count : Nat := 8) : Bool :=
 (List.range count).all (fun n => equal (spectrumLevel n spacing) (oscillatorForm n spacing))
def testScaleStructure (units : List Fraction := [fraction 1 1,fraction 3 1,fraction 2 7,fraction 11 4]) (count : Nat := 6) : Except String Bool := do
 if count=0 then return true
 match units with
 | [] => .error "list index out of range"
 | first::_ =>
  if first.numerator=0 then throw "Fraction(0, 0)"
  let base := (List.range count).map (fun n => divide (spectrumLevel n first) (spectrumLevel 1 first))
  let consistent ← units.allM (fun unit => do
   if unit.numerator=0 then throw "Fraction(0, 0)"
   let column := (List.range count).map (fun n => divide (spectrumLevel n unit) (spectrumLevel 1 unit))
   return sameList column base)
  return consistent && sameList base ((List.range count).map (fun n => fraction (Int.ofNat (2*n+1)) 3))

def defaultPeriodPairs : List (Fraction × Fraction) :=
 (List.range 14).flatMap (fun a => (List.range 14).filterMap (fun b => if a=b then none else some (fraction 1 (Int.ofNat (a+2)),fraction 1 (Int.ofNat (b+2)))))
def testFundamentalPeriod (pairs : List (Fraction × Fraction) := defaultPeriodPairs) : Bool :=
 pairs.all (fun (a,b) =>
  match period a with
  | none => true
  | some pa => match period b with
   | none => true
   | some pb =>
    if pa=0 ∨ pb=0 then true else
    match combinedPeriod [a,b] with
    | none => false
    | some joint => decide (joint=pa*pb/Nat.gcd pa pb))

def testBeatWave (grid : Nat := 11) (ticks : Nat := 12) : Except String Bool :=
 (List.range grid).foldlM (fun ok a =>
  (List.range grid).foldlM (fun ok b => do
   let f1 := fraction 1 (Int.ofNat (a+2))
   let f2 := fraction 1 (Int.ofNat (b+2))
   if equal f1 f2 then return ok
   let beat ← beatFrequency f1 f2
   let step ← relativeAdvance (← waveRun f1 f2 ticks)
   match step with
   | none => return false
   | some step =>
    if equal step beat then return ok
    let reverse := castOut (← takePart one beat)
    return ok && equal step reverse) ok) true
end SFT.Applications.Discovery.PhysicsRootCallbacks
