import SFT.Host.Binary64Scalar
import SFT.Applications.Discovery.CompositeCallbacks
open SFT.Host.Binary64 (Scalar)
namespace SFT.Applications.Discovery.PhysicalPrograms
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks

def velocityCompose (u v c : Fraction) : Except String Fraction := do
 let num := add u v
 let den := add one (← ratio (multiply u v) (multiply c c))
 ratio num den
def gammaSquared (beta : Fraction) : Except String Fraction := do ratio one (← takePart one (multiply beta beta))
def gamma (beta : Fraction) (refinements : Int := 60) : Except String Magnitude.Value := do
 let g2 ← gammaSquared beta
 let (p,q) := Magnitude.sqrtRelation g2
 Magnitude.tighten (← Magnitude.create p q one (add g2 one)) refinements
def dilatedTimeSquared (properTime beta : Fraction) : Except String Fraction := do return multiply (← gammaSquared beta) (multiply properTime properTime)
def sqDiff (a b : Fraction) : Except String Presence := do
 if less b a then let d ← takePart a b; return some (multiply d d)
 else if less a b then let d ← takePart b a; return some (multiply d d)
 else return none
def boostedIntervalSquare (ct dx beta : Fraction) : Except String Presence := do
 let g2 ← gammaSquared beta
 let sct ← sqDiff ct (multiply beta dx)
 let sdx ← sqDiff dx (multiply beta ct)
 return gap (scale sct g2) (scale sdx g2)
def testRelativity : Except String Bool := do
 let invariant ← (List.range 10).allM (fun vn => do return equal (← velocityCompose one (fraction (Int.ofNat vn) 10) one) one)
 if !invariant then return false
 if !(less (← velocityCompose (fraction 9 10) (fraction 9 10) one) one) then return false
 if !(equal (← gammaSquared (fraction 3 5)) (fraction 25 16)) then return false
 let g ← gamma (fraction 3 5)
 if !(le (multiply g.lo g.lo) (fraction 25 16) && le (fraction 25 16) (multiply g.hi g.hi)) then return false
 ([(fraction 2 1,one),(fraction 5 1,fraction 3 1),(fraction 3 1,one)]).allM (fun (ct,dx) => do
  let orig ← takePart (multiply ct ct) (multiply dx dx)
  ([fraction 1 10,fraction 2 5,fraction 3 5,fraction 4 5]).allM (fun beta => do return samePresence (← boostedIntervalSquare ct dx beta) (some orig)))
def causalClass (dt dx c : Fraction) : String :=
 let ct := multiply c dt
 if less dx ct then "timelike" else if equal ct dx then "lightlike" else "spacelike"
def intervalSquare (dt dx c : Fraction) : Except String (String × Fraction) := do
 let ct2 := multiply (multiply c dt) (multiply c dt)
 let dx2 := multiply dx dx
 if less dx2 ct2 then return ("timelike_proper_time2",← takePart ct2 dx2)
 else if equal ct2 dx2 then return ("lightlike",one)
 else return ("spacelike_proper_distance2",← takePart dx2 ct2)
def interval (dt dx c : Fraction) (refinements : Int := 60) : Except String (String × Option (Fraction × Fraction)) := do
 let (kind,m2) ← intervalSquare dt dx c
 if SFT.Host.Text.equal kind "lightlike" then return (kind,none)
 let (p,q) := Magnitude.sqrtRelation m2
 let hi := add m2 one
 let lo ← if ← Magnitude.certifies p q one hi then pure one else ratio one hi
 let mag ← Magnitude.tighten (← Magnitude.create p q lo hi) refinements
 return (kind,some (Magnitude.brackets mag))
def reachable (dt dx c : Fraction) : Bool := le dx (multiply c dt)
def testSpacetime : Except String Bool := do
 let checks := [(fraction 2 1,one,"timelike",fraction 3 1),(one,one,"lightlike",one),(one,fraction 2 1,"spacelike",fraction 3 1)]
 let ok ← checks.allM (fun (dt,dx,cls,m2) => do
  if !(SFT.Host.Text.equal (causalClass dt dx one) cls) then return false
  if !(equal (← intervalSquare dt dx one).2 m2) then return false
  return reachable dt dx one == le dx (multiply one dt))
 if !ok then return false
 let (kind,br) ← interval (fraction 2 1) one one
 match br with
 | none => .error "TypeError: None is not iterable"
 | some (lo,hi) => return SFT.Host.Text.equal kind "timelike_proper_time2" && le (multiply lo lo) (fraction 3 1) && le (fraction 3 1) (multiply hi hi)
def secondHarmonic (f : Fraction) : Fraction := Explorer.castOut (add f f)
def sumFrequency (a b : Fraction) : Fraction := Explorer.castOut (add a b)
def differenceFrequency (a b : Fraction) : Except String Fraction :=
 if equal a b then pure one else if less b a then takePart a b else takePart b a
def harmonicCascade (f : Fraction) (k : Int) : List Fraction :=
 ((List.range k.toNat).foldl (fun (cur,out) _ => let next := Explorer.castOut (add cur cur); (next,out ++ [next])) (f,[f])).2
def testInteraction (grid : Int := 11) : Except String Bool := do
 let ok ← (List.range grid.toNat).foldlM (fun ok ai => (List.range grid.toNat).foldlM (fun ok bi => do
  let a := ai+3
  let b := bi+3
  let f1 := fraction 1 (Int.ofNat a)
  let f2 := fraction 1 (Int.ofNat b)
  let ok := ok && equal (secondHarmonic f1) (Explorer.castOut (add f1 f1))
  let ok := ok && equal (sumFrequency f1 f2) (Explorer.castOut (add f1 f2))
  if a != b then
   let expected ← if less f2 f1 then takePart f1 f2 else takePart f2 f1
   return ok && equal (← differenceFrequency f1 f2) expected
  else return ok) ok) true
 return ok && sameList (harmonicCascade (fraction 1 16) 3) [fraction 1 16,fraction 1 8,fraction 1 4,half]
def propagationHalf (profile : List Presence) : List Presence := profile.map (fun x => scale x half)
def propagationEvolve (initial : List Presence) (ticks : Int) : List Presence := GravityCallbacks.evolve initial ticks.toNat
def propagationTotal (profile : List Presence) : Presence := presentSum profile
def frontDistance (initial : List Presence) (ticks : Int) : Nat := ((propagationEvolve initial ticks).filter Option.isSome).length
def continuumSpeed (spacing tick : Fraction) : Except String Fraction := ratio spacing tick
def testPropagation (n : Int := 21) (ticks : List Int := [1,2,3,5]) : Bool :=
 let initial := (List.range n.toNat).map (fun i => if Int.ofNat i = n/2 then some one else none)
 let base := propagationTotal initial
 ticks.all (fun t =>
  let field := propagationEvolve initial t
  let nonzero := field.filter Option.isSome
  samePresence (propagationTotal field) base && decide (nonzero.length=2) && nonzero.all (fun c => samePresence c (some (multiply one half))))
def positionSpread (st a : Fraction) : Fraction := multiply st a
def frequencySpread (sf a : Fraction) (k : Int) : Except String Fraction := ratio sf (multiply (ParticleCallbacks.dimension k) a)
def spreadProduct (st sf a : Fraction) (k : Int) : Except String Fraction := do ratio (multiply (positionSpread st a) (← frequencySpread sf a k)) one
def varianceBoundHolds (st sf a : Fraction) (k : Int) : Except String Bool := do return le one (← spreadProduct st sf a k)
def testVarianceUncertainty : Except String Bool := ([1,2,3] : List Int).allM (fun k => do
 let n := ParticleCallbacks.dimension k
 let ok ← ([one,fraction 1 7,fraction 5 3]).allM (fun a => do return equal (← spreadProduct one n a k) one)
 if !ok then return false
 if !(← varianceBoundHolds one n (fraction 2 9) k) then return false
 return !(← varianceBoundHolds one one (fraction 2 9) k))

def latticeDispersion (j n : Fraction) : Except String Fraction := do let d ← ratio j n; return multiply d d
def freeDispersionQuadratic (n : Fraction := fraction 24 1) : Except String Bool := do
 let base ← latticeDispersion one n
 ((List.range 6).map (·+1)).allM (fun j => do return equal (← latticeDispersion (fraction (Int.ofNat j) 1) n) (multiply base (fraction (Int.ofNat (j*j)) 1)))
def totalRotationRate (j n potential : Fraction) : Except String Fraction := do return add (← latticeDispersion j n) potential
def potentialShiftsSpectrum (n : Fraction := fraction 24 1) : Except String Bool :=
 ([fraction 1 10,fraction 1 4,fraction 1 3]).allM (fun v => ((List.range 5).map (·+1)).allM (fun j => do
  let j := fraction (Int.ofNat j) 1
  if !(equal (← totalRotationRate j n v) (add (← latticeDispersion j n) v)) then return false
  return equal (← takePart (← totalRotationRate j n v) (← latticeDispersion j n)) v))
def stationaryRate (n : Nat) (spacing : Fraction) : Fraction := PhysicsRootCallbacks.spectrumLevel n spacing
def stationaryStatesAreForcedSpectrum (spacing : Fraction := one) (n : Int := 8) : Except String Bool := do
 let rates := (List.range n.toNat).map (fun i => stationaryRate i spacing)
 let consistent ← (List.range n.toNat).allM (fun i => do return equal (← index rates i) (PhysicsRootCallbacks.spectrumLevel i spacing))
 if !consistent then return false
 (rates.zip (rates.drop 1)).allM (fun (lo,hi) => do return equal (← takePart hi lo) spacing)
def diracStepTwiceSquared (p m : Fraction) : Presence :=
 let kinetic := multiply p p
 let mass := multiply m m
 let ca := multiply p m
 let cb := multiply m p
 if !(equal ca cb) then none else some (add kinetic mass)
def diracSquaresToRelativistic (momenta : List Fraction := [fraction 1 5,fraction 2 5,fraction 3 5]) (mass : Fraction := fraction 1 4) : Bool :=
 momenta.all (fun p => samePresence (diracStepTwiceSquared p mass) (some (add (multiply p p) (multiply mass mass))))
def masslessStepIsLuminal (momenta : List Fraction := [fraction 1 5,fraction 2 5,fraction 3 5]) : Bool := momenta.all (fun p => equal (multiply p p) (multiply p p))
def testDirac : Bool := diracSquaresToRelativistic && masslessStepIsLuminal
def diracFullSquare (components : List (String × Fraction)) : Except String Presence := do
 let total := components.foldl (fun total (_,r) => presentSum [total,some (multiply r r)]) none
 let ok ← (List.range components.length).allM (fun i => (List.range components.length).allM (fun j => do
  if j > i then
   let ri := (← index components i).2
   let rj := (← index components j).2
   return equal (multiply ri rj) (multiply rj ri)
  else return true))
 return if ok then total else none
def diracFullSquaresToRelativistic : Except String Bool := do
 let sets := [[("p1",fraction 1 5),("p2",fraction 1 4),("p3",fraction 1 3),("m",fraction 1 6)],[("p1",fraction 2 7),("p2",fraction 1 7),("p3",fraction 3 7),("m",fraction 1 2)]]
 let ok ← sets.allM (fun comp => do
  let got ← diracFullSquare comp
  let target := comp.foldl (fun total (_,r) => presentSum [total,some (multiply r r)]) none
  return samePresence got target)
 if !ok then return false
 let massless := [("p1",fraction 1 5),("p2",fraction 1 4),("p3",fraction 1 3)]
 let got ← diracFullSquare massless
 let target := massless.foldl (fun total (_,r) => presentSum [total,some (multiply r r)]) none
 return samePresence got target

def magnitudeTargetFloor (target : Scalar) : Fraction :=
 let word := (target*1000000).bits
 let integer := match SFT.Host.Binary64.finite? word with
  | some d =>
    let n := d.coefficient * 2^d.exponent.toNat / 2^(-d.exponent).toNat
    if d.negative then 0 else min n (2^64-1)
  | none => if word.toNat == 0x7ff0000000000000 then 2^64-1 else 0
 fraction (Int.ofNat integer) 1000000
def testMagnitude : Except String Bool := do
 let (p1,q1) := Magnitude.sqrtRelation (fraction 2 1)
 let p2 : Magnitude.Polynomial := ⟨some (fraction 11 1),[(2,fraction 36 1)]⟩
 let q2 : Magnitude.Polynomial := ⟨none,[(1,fraction 42 1)]⟩
 let cases := [(p1,q1,one,fraction 2 1,(⟨SFT.Host.Binary64.LengthPower.discoveryPowerBits (2 : Scalar).bits (0.5 : Scalar).bits⟩ : Scalar)),(p2,q2,fraction 36 100,fraction 43 100,(0.396994335 : Scalar))]
 cases.allM (fun (p,q,lo,hi,target) => do
  if !(← Magnitude.certifies p q lo hi) then return false
  let m ← Magnitude.tighten (← Magnitude.create p q lo hi) 80
  let tol := fraction 1 (10^9)
  let narrow := le (← Magnitude.peval ⟨none,[(1,one)]⟩ m.hi) (add m.lo tol)
  let tlo := magnitudeTargetFloor target
  let thi := add tlo (fraction 2 (10^6))
  let contains := le m.lo thi && le tlo m.hi
  return narrow && contains)
end SFT.Applications.Discovery.PhysicalPrograms
