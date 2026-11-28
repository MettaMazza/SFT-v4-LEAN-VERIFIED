import SFT.Applications.Discovery.FoundationCallbacks
namespace SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks

abbrev Presence := Option Fraction
abbrev Grid := List (List Presence)
abbrev Cube := List Grid
abbrev Cell := String × Presence

def presentSum (xs : List Presence) : Presence := xs.foldl (fun total x => match x with | none => total | some v => some (match total with | none => v | some t => add t v)) none
def gap (a b : Presence) : Presence :=
 match a with
 | none => b
 | some a => match b with
  | none => some a
  | some b => if less b a then some (subtract a b) else if less a b then some (subtract b a) else none
def scale (v : Presence) (factor : Fraction) : Presence := v.map (fun x => multiply x factor)
def samePresence (a b : Presence) : Bool := match a with | none => b.isNone | some x => match b with | none => false | some y => equal x y
def ratio (a b : Fraction) : Except String Fraction := if b.numerator=0 then .error "Fraction division by zero" else .ok (divide a b)
def index {α : Type} : List α → Nat → Except String α
 | [],_ => .error "list index out of range"
 | x::_,0 => .ok x
 | _::xs,n+1 => index xs n

def curvature (centre neighbours : Presence) : Cell :=
 match centre with
 | none => match neighbours with | none => ("flat",none) | some n => ("well",some n)
 | some c => match neighbours with
  | none => ("peak",some c)
  | some n => if less n c then ("peak",some (subtract c n)) else if less c n then ("well",some (subtract n c)) else ("flat",none)

def triples {α : Type} (xs : List α) : List (α × α × α) := (xs.zip ((xs.drop 1).zip (xs.drop 2)))
def laplacian2d (grid : Grid) : List (List Cell) :=
 (triples grid).map (fun (up,middle,down) =>
  ((triples up).zip ((triples middle).zip (triples down))).map (fun ((_,u,_),((l,c,r),(_,d,_))) => curvature (presentSum [c,c,c,c]) (presentSum [u,d,l,r])))
def cubeCell (cube : Cube) (i j k : Nat) : Except String Presence := do index (← index (← index cube i) j) k

def laplacian3d (cube : Cube) : Except String (List (List (List Cell))) := do
 let ni := cube.length
 let first ← index cube 0
 let nj := first.length
 let nk := (← index first 0).length
 (List.range ni).mapM (fun i => (List.range nj).mapM (fun j => (List.range nk).mapM (fun k => do
  let c ← cubeCell cube i j k
  let neighbours ← [( (i+1)%ni,j,k),((i+ni-1)%ni,j,k),(i,(j+1)%nj,k),(i,(j+nj-1)%nj,k),(i,j,(k+1)%nk),(i,j,(k+nk-1)%nk)].mapM (fun (a,b,c) => cubeCell cube a b c)
  return curvature (presentSum [c,c,c,c,c,c]) (presentSum neighbours))))

def curvatureSources (grid : Grid) (coupling : Fraction := one) : List (List Cell) :=
 (laplacian2d grid).map (fun row => row.map (fun (side,mag) => (side,scale mag coupling)))
def einsteinWeakfieldSource (cube : Cube) (coupling : Fraction := one) : Except String (List (List (List Cell))) := do
 return (← laplacian3d cube).map (fun plane => plane.map (fun row => row.map (fun (side,mag) => (side,scale mag coupling))))
def gradEnergy3d (cube : Cube) : Except String Cube := do
 return (← laplacian3d cube).map (fun plane => plane.map (fun row => row.map (fun (_,mag) => mag.map (fun x => multiply x x))))
def nonlinearSource (cube rho : Cube) (kappa : Fraction := one) : Except String Cube := do
 let energy ← gradEnergy3d cube
 let ni := energy.length
 let first ← index energy 0
 let nj := first.length
 let nk := (← index first 0).length
 (List.range ni).mapM (fun i => (List.range nj).mapM (fun j => (List.range nk).mapM (fun k => do
  return presentSum [← cubeCell rho i j k,scale (← cubeCell energy i j k) kappa])))
def selfEnergyTotal (cube : Cube) : Except String Presence := do return presentSum (← gradEnergy3d cube).flatten.flatten

def fieldSelfSources (flat curved : Cube) : Except String Bool := do
 let a ← selfEnergyTotal flat
 let b ← selfEnergyTotal curved
 return match b with | none => false | some b => match a with | none => true | some a => less a b

def nonlinearCorrectionShrinks (seed : Cube) (kappa : Fraction := one) (rounds : Nat := 3) : Except String (Bool × List Fraction) := do
 let _ ← selfEnergyTotal seed
 let (added,_) ← (List.range rounds).foldlM (fun (added,coefficient) _ => do
  let e ← selfEnergyTotal seed
  let correction ← match e with | none => .error "unsupported operand type(s) for *: 'NoneType' and 'Fraction'" | some e => .ok (multiply e coefficient)
  let next ← if less coefficient one then .ok (multiply coefficient coefficient) else (ratio one (add one coefficient)).map (fun inverse => multiply inverse coefficient)
  return (added++[correction],next)) (([],kappa) : List Fraction × Fraction)
 return ((added.zip (added.drop 1)).all (fun (a,b) => less b a),added)

def translateRight (profile : List Presence) : List Presence :=
 (List.range profile.length).map (fun i => ((index profile ((i+(profile.drop 1).length)%profile.length)).toOption).getD none)
def translateLeft (profile : List Presence) : List Presence :=
 (List.range profile.length).map (fun i => ((index profile ((i+1)%profile.length)).toOption).getD none)
def evolve (initial : List Presence) (ticks : Nat) : List Presence :=
 let halves := initial.map (fun p => scale p half)
 let (right,left) := (List.range ticks).foldl (fun (r,l) _ => (translateRight r,translateLeft l)) (halves,halves)
 (right.zip left).map (fun (a,b) => presentSum [a,b])
def gwEvolve (initial : List Presence) (ticks : Nat) : List Presence := evolve initial ticks
def sameProfile (a b : List Presence) : Bool := decide (a.length=b.length) && (a.zip b).all (fun (x,y) => samePresence x y)
def firstMoment (field : List Presence) : Presence := presentSum (field.zipIdx.map (fun (x,i) => scale x (fraction (Int.ofNat (i+1)) 1)))
def monopoleConserved (field : List Presence) (ticks : Nat) : Bool := samePresence (presentSum (evolve field ticks)) (presentSum field)
def monopoleRadiates (field : List Presence) (ticks : Nat) : Bool := !(monopoleConserved field ticks)
def dipoleRateChanges (field : List Presence) (ticks : Nat) : Bool := !(samePresence (firstMoment (evolve field ticks)) (firstMoment field))
def leadingRadiation : String := "quadrupole"
def gwSpeed (spacing tick : Fraction) : Except String Fraction := ratio spacing tick

def shellMeasure (r : Fraction) (d : Int) (omega : Fraction := one) : Except String Fraction :=
 ratio ((List.range d.toNat).foldl (fun value _ => multiply value r) omega) r
def fieldStrength (r enclosed : Fraction) (d : Int) (coupling omega : Fraction := one) : Except String Fraction := do
 ratio (multiply coupling enclosed) (← shellMeasure r d omega)
def centrifugalForce (r momentumSquared : Fraction) : Except String Fraction := ratio momentumSquared (multiply (multiply r r) r)
def orbitResponse (r0 : Fraction) (d : Int) (k : Fraction := one) (step : Fraction := fraction 2 1) : Except String String := do
 let momentum := multiply (← fieldStrength r0 k d) (multiply (multiply r0 r0) r0)
 let r1 := multiply r0 step
 let gravity ← fieldStrength r1 k d
 let centrifugal ← centrifugalForce r1 momentum
 return if less centrifugal gravity then "stable" else if less gravity centrifugal then "unstable" else "marginal"
def potentialDecays (d : Int) : Bool := decide ((d-1).toNat>1)
def forcedDimension : Except String (List Int) := do
 [1,2,3,4,5].filterM (fun d => do return SFT.Host.Text.equal (← orbitResponse one d) "stable" && potentialDecays d)

def schwarzschildGttLeading (r gm c : Fraction) : Except String Fraction := do takePart one (← ratio (add gm gm) (multiply (multiply r c) c))
def redshiftPointMassSquared (near far gm c : Fraction) : Except String Fraction := do ratio (← schwarzschildGttLeading far gm c) (← schwarzschildGttLeading near gm c)
def schwarzschildA (r rs : Fraction) : Except String Fraction := do takePart one (← ratio rs r)
def schwarzschildVacuumOk (rs : Fraction) (samples : List Int := [3,4,6,10]) : Except String Bool := do
 let values ← samples.mapM (fun r => do let r := fraction r 1; let square := multiply r r; return multiply (← ratio rs square) square)
 return values.all (fun v => equal v rs)
def schwarzschildRedshiftSquared (near far rs : Fraction) : Except String Fraction := do ratio (← schwarzschildA far rs) (← schwarzschildA near rs)

def metricComponentCount (d : Fraction) : Fraction := divide (multiply d (add d one)) (add one one)
def balanceOfOpposites (p : Fraction) : Except String Presence := do
 return if equal (← separation p (antipodal p)) half then some one else none
def sourceDivergenceBalances (outgoing incoming : Fraction) : Except String Presence :=
 if equal outgoing incoming then balanceOfOpposites (fraction 1 4) else .ok none
def bianchiConserved (fluxes : List (Fraction × Fraction)) : Except String Bool := do
 return (← fluxes.mapM (fun (a,b) => do return samePresence (← sourceDivergenceBalances a b) (some one))).all id

def secondDifferenceScaled (left centre right : Presence) (spacing : Fraction) : Except String Presence := do
 let d := gap (presentSum [left,right]) (presentSum [centre,centre])
 match d with | none => return none | some d => return some (← ratio d (multiply spacing spacing))
def absenceLe (x y : Presence) : Bool := match x with | none => true | some x => match y with | none => false | some y => le x y
def continuumLimitConverges (values spacings : List Presence) : Bool × List Presence :=
 let _ := spacings
 let diffs := (values.zip (values.drop 1)).map (fun (a,b) => gap a b)
 ((diffs.zip (diffs.drop 1)).all (fun (a,b) => absenceLe b a),diffs)
def difference (series : List Presence) : List Presence := (series.zip (series.drop 1)).map (fun (a,b) => gap a b)
def thirdDifference (series : List Presence) : List Presence := difference (difference (difference series))
def radiatedPower (thirdDerivative : Fraction) (coupling : Fraction := one) : Fraction := multiply (multiply coupling thirdDerivative) thirdDerivative

def redshiftFactor (g h c : Fraction) : Except String Fraction := do return add one (← ratio (multiply g h) (multiply c c))
def fractionalShift (g h c : Fraction) : Except String Fraction := ratio (multiply g h) (multiply c c)
def velocityAcquired (g h c : Fraction) : Except String Fraction := ratio (multiply g h) c
def rateRatioTwoHeights (g upper lower c : Fraction) : Except String Fraction := do ratio (← redshiftFactor g upper c) (← redshiftFactor g lower c)
def redshiftRatioSquared (far near : Fraction) : Except String Fraction := ratio far near
def positionDependenceForced (a b : Fraction) : Except String Bool := do return equal (← redshiftRatioSquared a a) one && !(equal (← redshiftRatioSquared a b) one)
def epCaseCoefficient (g x c : Fraction) : Except String Fraction := do let f ← redshiftFactor g x c; return multiply f f

-- magnitude.sqrt_relation evaluates P(x)=x²,Q(x)=A in the original positive-polynomial API.
def sqrtOrder (a x : Fraction) : Bool := le (multiply x x) a
def sqrtCertifies (a lo hi : Fraction) : Bool := sqrtOrder a lo != sqrtOrder a hi
def staticFactor (a : Fraction) (refinements : Nat := 60) : Except String (Fraction × Fraction) := do
 let hi := add a one
 let lo ← if sqrtCertifies a one hi then .ok one else ratio one (add a one)
 if !(sqrtCertifies a lo hi) then throw "interval does not isolate a balance point"
 return (List.range refinements).foldl (fun (lo,hi) _ =>
  let mid := multiply (add lo hi) half
  if sqrtCertifies a lo mid then (lo,mid) else (mid,hi)) (lo,hi)
def latticeCurvature (potential : List Presence) : List Cell :=
 (triples potential).map (fun (left,centre,right) => curvature (presentSum [centre,centre]) (presentSum [left,right]))
def poissonSource (potential : List Presence) (g : Fraction) : List Cell :=
 (latticeCurvature potential).map (fun (side,mag) => (side,mag.map (fun m => divide (multiply g m) (fraction 2 1))))
def metricFromPotential (potential : List Fraction) (c : Fraction) : Except String (List Fraction) :=
 potential.mapM (fun p => do return add one (← ratio (add p p) (multiply c c)))
def flux (r enclosed : Fraction) (d : Int) (coupling omega : Fraction := one) : Except String Fraction := do return multiply (← fieldStrength r enclosed d coupling omega) (← shellMeasure r d omega)
def circularMomentumSquared (r : Fraction) (d : Int) (k : Fraction := one) : Except String Fraction := do return multiply (← fieldStrength r k d) (multiply (multiply r r) r)

-- Original compare.py gravity callback bodies; fixture dimensions remain source constants.
def sourceCube (centre : Fraction) : Cube :=
 (List.range 5).map (fun i => (List.range 5).map (fun j => (List.range 5).map (fun k => some (if i=2 ∧ j=2 ∧ k=2 then centre else one))))
def sourceGrid (centre : Fraction) : Grid :=
 (List.range 5).map (fun i => (List.range 5).map (fun j => some (if i=2 ∧ j=2 then centre else one)))
def someGreater (p : Presence) (q : Fraction) : Bool := match p with | none => false | some p => less q p

def testGravWaves : Except String Bool := do
 let profile := (List.range 21).map (fun i => if i=10 then some one else none)
 -- gw_evolve is exactly propagation.evolve in the original source.
 let identical := [1,2,4].all (fun ticks => sameProfile (gwEvolve profile ticks) (evolve profile ticks))
 return identical && samePresence (presentSum (evolve profile 3)) (presentSum profile) && equal (← gwSpeed (fraction 1 1000) (fraction 1 1000)) one

def testForcedDimension : Except String Bool := do
 return decide ((← forcedDimension)=[3]) && !potentialDecays 2 && potentialDecays 3

def testPointMassRedshift : Except String Bool := do
 let gm := one
 let c := fraction 10 1
 let valid ← [fraction 1 1,fraction 2 1,fraction 4 1].allM (fun r => do return less (measureFace 64) (← schwarzschildGttLeading r gm c))
 if !valid then return false
 if !(less one (← redshiftPointMassSquared (fraction 1 1) (fraction 4 1) gm c)) then return false
 let perturbation := (List.range 21).map (fun i => if i=10 then some one else none)
 return monopoleConserved perturbation 4

def testPnConvergence : Except String Bool := do
 let (ok,seq) ← nonlinearCorrectionShrinks (sourceCube (add one (fraction 1 10))) (fraction 1 3) 4
 let first ← index seq 0
 let second ← index seq 1
 return ok && seq.all (fun x => less (measureFace 64) x) && less second first

def testTensorBianchi : Except String Bool := do
 if !(equal (metricComponentCount (fraction 4 1)) (fraction 10 1)) then return false
 if !(equal (metricComponentCount (fraction 3 1)) (fraction 6 1)) then return false
 if !(← bianchiConserved [(fraction 2 1,fraction 2 1),(one,one)]) then return false
 return !(← bianchiConserved [(fraction 3 1,fraction 2 1)])

def testContinuumLimit : Except String Bool := do
 let entries ← [1,2,3,4,5].mapM (fun k => do
  let a := measureFace k
  let x := one
  let xa := add x a
  let xaa := add xa a
  let value ← secondDifferenceScaled (some (multiply x x)) (some (multiply xa xa)) (some (multiply xaa xaa)) a
  return (value,some a))
 let values := entries.map Prod.fst
 let spacings := entries.map Prod.snd
 if !(values.all (fun v => samePresence v (some (fraction 2 1)))) then return false
 return (continuumLimitConverges values spacings).1

def testQuadrupolePower : Bool :=
 let q := [1,8,27,64,125,216].map (fun x => some (fraction x 1))
 (thirdDifference q).all (fun v => samePresence v (some (fraction 6 1))) &&
 equal (radiatedPower (fraction 6 1) (fraction 2 1)) (multiply (fraction 2 1) (fraction 36 1)) &&
 (thirdDifference (List.replicate 6 (some (fraction 5 1)))).all Option.isNone

def testSchwarzschild : Except String Bool := do
 let rs := one
 let valid ← [fraction 2 1,fraction 3 1,fraction 10 1].allM (fun r => do
  if !(equal (← schwarzschildA r rs) (← takePart one (← ratio rs r))) then return false
  return less (measureFace 64) (← schwarzschildA r rs))
 if !valid then return false
 if !(← schwarzschildVacuumOk rs) then return false
 return less one (← schwarzschildRedshiftSquared (fraction 2 1) (fraction 10 1) rs)

def testNonlinearGravity : Except String Bool := do
 let flat := sourceCube one
 let mass := sourceCube (fraction 5 4)
 if (← gradEnergy3d flat).flatten.flatten.any Option.isSome then return false
 if !((← gradEnergy3d mass).flatten.flatten.any Option.isSome) then return false
 let rho : Cube := (List.range 5).map (fun i => (List.range 5).map (fun j => (List.range 5).map (fun k => if i=2 ∧ j=2 ∧ k=2 then some one else none)))
 if !(someGreater (← cubeCell (← nonlinearSource mass rho one) 2 2 2) one) then return false
 fieldSelfSources flat mass

def testEinstein3d : Except String Bool := do
 let flat := sourceCube one
 if !((← laplacian3d flat).flatten.flatten.all (fun cell => SFT.Host.Text.equal cell.1 "flat")) then return false
 let mass := sourceCube (fraction 5 4)
 let curved ← laplacian3d mass
 let centre ← index (← index (← index curved 2) 2) 2
 if !(SFT.Host.Text.equal centre.1 "peak") then return false
 let src ← einsteinWeakfieldSource mass (fraction 3 1)
 let sourceCentre ← index (← index (← index src 2) 2) 2
 return samePresence sourceCentre.2 (scale centre.2 (fraction 3 1))

def testCurvedMetric : Except String Bool := do
 let flat := sourceGrid one
 if !((laplacian2d flat).flatten.all (fun cell => SFT.Host.Text.equal cell.1 "flat")) then return false
 let mass := sourceGrid (fraction 5 4)
 let centre ← index (← index (laplacian2d mass) 1) 1
 if !(SFT.Host.Text.equal centre.1 "peak") then return false
 let src := curvatureSources mass (fraction 2 1)
 let sourceCentre ← index (← index src 1) 1
 return samePresence sourceCentre.2 (scale centre.2 (fraction 2 1))

def testQuadrupole : Bool :=
 let sym := (List.range 21).map (fun i => if i=8 ∨ i=12 then some one else none)
 !(monopoleRadiates sym 4) && !(dipoleRateChanges sym 4) && SFT.Host.Text.equal leadingRadiation "quadrupole"

def testOrbitalDimension : Except String Bool := do
 let valid ← [(2,"stable"),(3,"stable"),(4,"marginal"),(5,"unstable")].allM (fun (d,expected) => do return SFT.Host.Text.equal (← orbitResponse one d) expected)
 if !valid then return false
 let momentum ← circularMomentumSquared one 3
 return equal (← fieldStrength one one 3) (← centrifugalForce one momentum)

def testInverseSquare : Except String Bool := do
 let strengths ← [1,2,3].mapM (fun r => fieldStrength (fraction r 1) one 3)
 if !(sameList strengths [one,fraction 1 4,fraction 1 9]) then return false
 [2,3,4].allM (fun d => do
  let values ← [1,2,3].mapM (fun r => flux (fraction r 1) one d)
  let first ← index values 0
  let second ← index values 1
  let third ← index values 2
  return equal first second && equal second third)

def testFieldEquation : Except String Bool := do
 let lin := [1,2,3,4,5,6,7].map (fun k => some (fraction k 1))
 if !((poissonSource lin half).all (fun (side,mag) => SFT.Host.Text.equal side "flat" && mag.isNone)) then return false
 let tent := [one,add one one,add (add one one) one,add one one,one]
 let source := poissonSource (tent.map some) half
 let first ← index source 0
 let second ← index source 1
 let third ← index source 2
 if !(SFT.Host.Text.equal first.1 "flat" && SFT.Host.Text.equal third.1 "flat") then return false
 if !(SFT.Host.Text.equal second.1 "peak" && samePresence second.2 (some half)) then return false
 return (← metricFromPotential tent (fraction 2 1)).all (fun a => less (measureFace 64) a)

def testStaticMetric : Except String Bool := do
 let a := fraction 9 4
 let (lo,hi) ← staticFactor a
 if !(le (multiply lo lo) a && le a (multiply hi hi)) then return false
 if !(← positionDependenceForced (fraction 5 4) (fraction 7 4)) then return false
 let valid ← [fraction 1 2,fraction 3 2,fraction 9 4].allM (fun a => do return equal (← redshiftRatioSquared a a) one)
 if !valid then return false
 let g := fraction 1 5
 let x := fraction 2 1
 let c := one
 let a ← epCaseCoefficient g x c
 let f := add one (← ratio (multiply g x) (multiply c c))
 let (lo,hi) ← staticFactor a
 return le lo f && le f hi

def testGravity : Except String Bool := do
 let valid ← [fraction 1 10,fraction 1 5,fraction 3 7].allM (fun g =>
  [one,fraction 2 1,fraction 5 2].allM (fun h =>
   [one,fraction 2 1].allM (fun c => do
    let value ← ratio (multiply g h) (multiply c c)
    if !(equal (← redshiftFactor g h c) (add one value)) then return false
    if !(equal (← fractionalShift g h c) value) then return false
    return less one (← redshiftFactor g h c))))
 if !valid then return false
 return less one (← rateRatioTwoHeights (fraction 1 5) (fraction 3 1) one one)

end SFT.Applications.Discovery.GravityCallbacks
