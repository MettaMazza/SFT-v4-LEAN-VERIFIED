import SFT.Applications.Discovery.QuarkCallbacks
namespace SFT.Applications.Discovery.CompositeCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def continuumLimitX3 (kmax : Int) : Except String (List Fraction × List Fraction) :=
 (List.range kmax.toNat).foldlM (fun (vals,sps) i => do
  let a ← ratio one (fraction (2^(i+1)) 1)
  let x := one
  let left := multiply (multiply x x) x
  let centre := multiply (multiply (add x a) (add x a)) (add x a)
  let z := add (add x a) a
  let right := multiply (multiply z z) z
  let value ← secondDifferenceScaled (some left) (some centre) (some right) a
  match value with
  | none => .error "TypeError: absence is not a ratio"
  | some v => return (vals ++ [v],sps ++ [a])) ([],[])
def continuumLimitExhibited : Except String Bool := do
 let (vals,_) ← continuumLimitX3 11
 let gaps ← vals.mapM (fun v => takePart v (fraction 6 1))
 let shrinking := RelationsCallbacks.decreasing gaps
 let last ← index gaps (gaps.length-1)
 return shrinking && less last (← ratio one (fraction 100 1))
partial def standingNumerators (denom k : Fraction) (modes : List Fraction) : Except String (List Fraction) := do
 if less k denom then standingNumerators denom (add k one) (modes ++ [← ratio k denom]) else pure modes
def sourceModes (denom : Fraction) : Except String (List Fraction) := standingNumerators denom one []
def closureLoop (denom : Int) : Nat → Fraction → List Fraction → Bool → Bool
 | 0,_,_,ok => ok
 | fuel+1,v,visited,ok =>
  let next := fold v
  if equal next one then ok
  else if Explorer.contains visited next then ok
  else closureLoop denom fuel next (visited ++ [next]) (if next.denominator = denom then ok else false)
def allClosure (modes : List Fraction) (denom : Int) (limit : Nat) : Bool :=
 modes.foldl (fun ok m => closureLoop denom limit m [] ok) true
def sourceOrbitLoop (start : Fraction) : Nat → Fraction → List Fraction → List Fraction
 | 0,_,orbit => orbit
 | fuel+1,v,orbit =>
  let next := fold v
  if equal next one || equal next start then orbit else sourceOrbitLoop start fuel next (orbit ++ [next])
def sourceOrbit (start : Fraction) (limit : Nat) : List Fraction := sourceOrbitLoop start limit start [start]
partial def orbitConfinedLoop (limit steps v : Fraction) (visited : List Fraction) : Bool :=
 if less steps limit then
  let next := fold v
  if equal next one || Explorer.contains visited next then true
  else orbitConfinedLoop limit (add steps one) next (visited ++ [next])
 else true
def orbitConfined (x denom : Fraction) : Bool := orbitConfinedLoop (multiply denom denom) one x []
def compositeSector8Confining : Except String Bool := do
 let two := ones 2
 let eight := multiply (multiply two two) two
 let seven ← takePart eight one
 let modes ← sourceModes seven
 let t1 := true
 let t2 := allClosure modes seven.numerator 50
 let t4 := modes.all (fun m => decide (m.denominator=seven.numerator))
 let _orbitA ← ratio one seven
 let start ← ratio (ones 3) seven
 let orbit := sourceOrbit start 10
 let three := decide (orbit.length = (ones 3).numerator.toNat)
 let correct := Explorer.contains orbit (← ratio (ones 5) seven) && Explorer.contains orbit (← ratio (ones 6) seven)
 return t1 && t2 && t4 && three && correct
def complementPairs (denom : Fraction) : Except String (List (Fraction × Fraction)) := do
 let kinds ← sourceModes denom
 kinds.foldlM (fun pairs kind => do
  let anti ← takePart one kind
  return if less kind anti then pairs ++ [(kind,anti)] else pairs) []
def compositeSector12Confining : Except String Bool := do
 let two := ones 2
 let three := ones 3
 let twelve := multiply (multiply two two) three
 let eleven ← takePart twelve one
 let modes ← sourceModes eleven
 let ten := decide (modes.length = (ones 10).numerator.toNat)
 let t12 := allClosure modes eleven.numerator 120
 let t4 := modes.all (fun m => decide (m.denominator=eleven.numerator))
 let pairs ← complementPairs eleven
 return ten && t12 && t4 && decide (pairs.length=(ones 5).numerator.toNat)
def twoOrbitChecks (modes : List Fraction) (denom : Fraction) (limit size : Nat) : Except String (Bool × Bool) := do
 let a := sourceOrbit (← ratio one denom) limit
 let start := modes.find? (fun m => !(Explorer.contains a m))
 let b := match start with | none => [] | some x => sourceOrbit x limit
 let sizes := decide (a.length=size) && decide (b.length=size)
 let covered := modes.all (fun m => Explorer.contains a m || Explorer.contains b m)
 return (sizes,covered)
def compositeSector18Confining : Except String Bool := do
 let two := ones 2
 let three := ones 3
 let eighteen := multiply (multiply two three) three
 let denom ← takePart eighteen one
 let modes ← sourceModes denom
 let memberCount := decide (modes.length=16)
 let t12 := allClosure modes denom.numerator 300
 let t4 := modes.all (fun m => decide (m.denominator=denom.numerator))
 let (sizes,covered) ← twoOrbitChecks modes denom 20 8
 return memberCount && t12 && t4 && sizes && covered
def compositeSector24Confining : Except String Bool := do
 let two := ones 2
 let three := ones 3
 let eight := multiply (multiply two two) two
 let twentyfour := multiply eight three
 let denom ← takePart twentyfour one
 let modes ← sourceModes denom
 let memberCount := decide (modes.length=22)
 let t12 := allClosure modes denom.numerator 530
 let t4 := modes.all (fun m => decide (m.denominator=denom.numerator))
 let (sizes,covered) ← twoOrbitChecks modes denom 30 11
 return memberCount && t12 && t4 && sizes && covered
def compositeSector30Confining : Except String Bool := do
 let two := ones 2
 let three := ones 3
 let five := add (add three one) one
 let thirty := multiply (multiply two three) five
 let denom ← takePart thirty one
 let modes ← sourceModes denom
 let memberCount := decide (modes.length=28)
 let t12 := allClosure modes denom.numerator 850
 let t4 := modes.all (fun m => decide (m.denominator=denom.numerator))
 let pairs ← complementPairs denom
 let seven := ones 7
 let fourteen := add seven seven
 return memberCount && t12 && t4 && decide (pairs.length=fourteen.numerator.toNat)
end SFT.Applications.Discovery.CompositeCallbacks
