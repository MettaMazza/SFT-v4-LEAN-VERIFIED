import SFT.Applications.Discovery.ChargeCallbacks
namespace SFT.Applications.Discovery.ParticleCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks

def dimension (k : Int) : Fraction := (List.range k.toNat).foldl (fun n _ => add n n) one
def pascalRow (k : Int) : List Fraction := (List.range k.toNat).foldl (fun row _ => [one] ++ (row.zip (row.drop 1)).map (fun (a,b) => add a b) ++ [one]) [one]
def multiplicity (k m : Int) : Except String Fraction :=
 let row := pascalRow k
 let pos := if m < 0 then Int.ofNat row.length + m else m
 if pos < 0 then .error "list index out of range" else index row pos.toNat

def occupationProduct : Nat → List (List Bool)
 | 0 => [[]]
 | k+1 => let tail := occupationProduct k; (tail.map (false :: ·)) ++ (tail.map (true :: ·))
def occupationStates (k : Int) : Except String (List (List Bool)) := if k < 0 then .error "repeat argument cannot be negative" else .ok (occupationProduct k.toNat)
def particleNumber (state : List Bool) : Nat := (state.filter id).length
def modeValuesBinary (k : Int) : Except String Bool := do
 let states ← occupationStates k
 let bits := states.flatten
 return bits.any id && bits.any (!·)
def mfoldFibre (m : Int) : List Int := (List.range m.toNat).map (fun i => Int.ofNat (i+1))
def chargeKinds (m : Int) : Nat := (mfoldFibre m).length
def internalStates (m : Fraction) (k : Int) : Fraction := (List.range k.toNat).foldl (fun n _ => multiply n m) one
-- Python floor division: the remainder has the divisor's sign, including negative divisors.
def neutralGroups (m count : Int) : Except String (Int × Int) :=
 if m = 0 then .error "integer division or modulo by zero" else
 let q := if m < 0 then (-count) / (-m) else count / m
 .ok (q,count-q*m)
def baryonNeutral (m : Int) : Except String Bool := do let (whole,rem) ← neutralGroups m m; return decide (whole=1 ∧ rem=0)
def mesonNeutral : Except String Bool := do
 let colour := fraction 2 3
 let anti ← ratio one colour
 return equal (multiply colour anti) one
def colourNeutralCombinations (m : Int) : Except String (Bool × Bool) := do return (← baryonNeutral m,← mesonNeutral)
def mediatorCount (m : Fraction) : Except String Fraction := takePart (multiply m m) one
def forcedMediators (m : Fraction) : Except String Int := do let n ← mediatorCount m; return n.numerator.tdiv n.denominator

def preimages (image : Fraction) : Fraction × Fraction := let lo := multiply image half; (lo,antipodal lo)
def foldImg (p : Fraction) : Fraction := fold p
def foldsToSame (image : Fraction) : Bool := let (lo,hi) := preimages image; equal (foldImg lo) image && equal (foldImg hi) image
def handedness (p : Fraction) : String := if less p half then "lower" else "upper"
def chiralityIsTwoValued (image : Fraction) : Bool :=
 let (lo,hi) := preimages image
 (less lo half && !(less hi half)) || (!(less lo half) && less hi half)
def singleHanded (image : Fraction) : Fraction := (preimages image).1

def forcedConstants : Except String (List (String × Fraction)) := do return [
 ("threshold_R7",half),("separation_R10",half),("branch_base",fraction 2 1),
 ("dim_k3",fraction 8 1),("binom_4_2",fraction 6 1),
 ("level_ratio_n1_k0",← ratio (fraction 3 1) one),
 ("level_ratio_n2_k1",← ratio (fraction 5 1) (fraction 3 1))]
-- This native list has Fraction elements by type, matching the source's isinstance test.
def allRational (values : List Fraction) : Bool := values.all (fun _ => true)
def closureSamples : Except String (List Fraction) := do
 let xs := (List.range 6).flatMap (fun ai => (List.range 7).filterMap (fun bi =>
  let a := ai+1; let b := bi+2
  if a<b then some (fraction (Int.ofNat a) (Int.ofNat b)) else none))
 xs.foldlM (fun out x => do
  let terms ← xs.foldlM (fun terms y => do
   let q ← ratio x y
   if less y x then return terms ++ [q,← takePart x y]
   return terms ++ [q]) [fold x]
  return out ++ terms) []
def contractionFactor (g m : Fraction) : Except String Fraction := do return multiply (← takePart one g) m
def synchronises (g m : Fraction) : Except String Bool := do return less (← contractionFactor g m) one
def criticalIsBoundary (m : Fraction) : Except String Bool := do return equal (← contractionFactor (← ChargeCallbacks.criticalCoupling m) m) one

def testConstants : Except String Bool := do return allRational ((← forcedConstants).map Prod.snd) && allRational (← closureSamples)
def testParticles (kmax : Int := 6) : Except String Bool :=
 (List.range kmax.toNat).allM (fun i => do
  let k := Int.ofNat (i+1)
  let states ← occupationStates k
  let dim := dimension k
  if !(decide (Int.ofNat states.length=dim.numerator.tdiv dim.denominator)) then return false
  if !(← modeValuesBinary k) then return false
  let row := pascalRow k
  let valid ← (List.range (i+2)).allM (fun m => do
   let count := (states.filter (fun st => decide (particleNumber st=m))).length
   let expected ← index row m
   return decide (Int.ofNat count=expected.numerator.tdiv expected.denominator))
  if !valid then return false
  let total := row.foldl (fun total x => total+x.numerator.tdiv x.denominator) 0
  return decide (total=dim.numerator.tdiv dim.denominator))
def testColourCharge : Except String Bool := do
 if !(decide (chargeKinds 2=2 ∧ chargeKinds 3=3)) then return false
 if !(equal (internalStates (fraction 3 1) 3) (fraction 27 1) && equal (internalStates (fraction 2 1) 3) (fraction 8 1)) then return false
 let (whole,rem) ← neutralGroups 3 6
 if !(decide (whole=2 ∧ rem=0)) then return false
 let (_,rem) ← neutralGroups 3 4
 return decide (rem ≠ 0)
def testChirality : Bool :=
 [half,fraction 2 5,fraction 4 5].all (fun image => foldsToSame image && chiralityIsTwoValued image) &&
 let (lo,hi) := preimages (fraction 2 5)
 SFT.Host.Text.equal (handedness lo) "lower" && SFT.Host.Text.equal (handedness hi) "upper" && equal (singleHanded (fraction 2 5)) lo
def testColourNeutral : Except String Bool := do let (b,m) ← colourNeutralCombinations 3; return b && m
def testMediatorCount : Except String Bool := do
 return decide ((← forcedMediators (fraction 3 1))=8 ∧ (← forcedMediators (fraction 2 1))=3 ∧ (← forcedMediators (fraction 4 1))=15)
def testCriticalCoupling : Except String Bool := do
 if !(equal (← ChargeCallbacks.criticalCoupling (fraction 2 1)) half) then return false
 if !(equal (← ChargeCallbacks.criticalCoupling (fraction 3 1)) (fraction 2 3)) then return false
 if !(equal (← ChargeCallbacks.criticalCoupling (fraction 4 1)) (fraction 3 4)) then return false
 if !(← criticalIsBoundary (fraction 2 1)) then return false
 if !(← criticalIsBoundary (fraction 3 1)) then return false
 if !(← synchronises (fraction 3 5) (fraction 2 1)) then return false
 return !(← synchronises (fraction 2 5) (fraction 2 1))
end SFT.Applications.Discovery.ParticleCallbacks
