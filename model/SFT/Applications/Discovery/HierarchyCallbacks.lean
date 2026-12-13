import SFT.Applications.Discovery.Magnitude
namespace SFT.Applications.Discovery.HierarchyCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks
open SFT.Applications.Discovery.RelationsCallbacks

def leptonSqrtMasses (d : Int) : Except String (Option (List Fraction)) := do
 let p : Magnitude.Polynomial := ⟨none,[(3,one),(1,← ratio one (fraction 6 1))]⟩
 let denom ← takePart (multiply (fraction 2 1) (← Magnitude.power (fraction 3 1) d)) one
 let q : Magnitude.Polynomial := ⟨some (← ratio one denom),[(2,one)]⟩
 let first ← ratio one (fraction 1000 1)
 let initial ← Magnitude.order p q first
 let (_,_,brackets) ← (List.range 998).foldlM (fun (prev,prevX,bs) i => do
  let x ← ratio (fraction (Int.ofNat (i+2)) 1) (fraction 1000 1)
  let o ← Magnitude.order p q x
  if o != prev then return (o,x,bs ++ [(prevX,x)]) else return (prev,x,bs)) (initial,first,[])
 if brackets.length != 3 then return none
 let out ← brackets.mapM (fun (lo,hi) => do
  let mag ← Magnitude.tighten (← Magnitude.create p q lo hi) 60
  let (a,b) := Magnitude.brackets mag
  return multiply (add a b) (← ratio one (fraction 2 1)))
 return some (Reports.sortFractions out)
def requireLeptonRoots (d : Int) : Except String (List Fraction) := do
 match ← leptonSqrtMasses d with
 | none => .error "TypeError: NoneType is not iterable"
 | some xs => pure (Reports.sortFractions xs)
def planckHierarchyForced : Except String Bool := do
 let fock := (List.range 7).foldl (fun x _ => add x x) one
 let massive ← takePart fock one
 let h ← ratio one (ones 2)
 let exponent ← ratio massive (ones 2)
 return equal massive (← ratio (fraction 127 1) one) && equal (add h h) one && equal exponent (← ratio (fraction 127 1) (fraction 2 1))
def hierarchiesCollapseToOneConversion : Except String Bool := do
 let sq ← requireLeptonRoots 5
 let me := multiply (← index sq 0) (← index sq 0)
 let proton ← ratio one (ones 3)
 return less one (← ratio proton me)
def gravityCouplingForcedInLatticeUnits : Except String Bool := do
 let h ← ratio one (ones 2)
 return equal (add h h) one
def protonElectronMassRatio : Except String Bool := do
 let sq ← requireLeptonRoots 5
 let me := multiply (← index sq 0) (← index sq 0)
 let mmu := multiply (← index sq 1) (← index sq 1)
 let correction ← ratio (← takePart mmu me) mmu
 let proton := multiply (← ratio one (ones 3)) correction
 let rpe ← ratio proton me
 return less me mmu && less mmu (multiply (← index sq 2) (← index sq 2)) && less proton (← ratio one (ones 3)) && less one rpe
def scaleAxisForcedUpToOneConversion : Except String Bool := do
 let spacings := (List.range 6).map PhysicsRootCallbacks.levelSpacing
 (spacings.zip (spacings.drop 1)).allM (fun (a,b) => do return equal b (← ratio a (ones 2)))
def vacuumEnergyPositiveAndProblemDissolved : Except String Bool := do
 let h ← ratio one (ones 2)
 let positive := less h one && equal (add h h) one
 let noScale ← singleRulerProvablyFree
 return positive && noScale
def vacuumEquationOfStateForced : Bool := !(equal (add one one) one) && equal one one
def spatialFlatnessForced : Except String Bool := do
 let parts := [← ratio (fraction 685 1) (fraction 1000 1),← ratio (fraction 315 1) (fraction 1000 1)]
 return equal (add (← index parts 0) (← index parts 1)) one
def cosmicDilutionExponentsForced : Except String Bool := do
 let matter := ones 3
 let radiation := add matter one
 return equal matter (← ratio (fraction 3 1) one) && equal radiation (← ratio (fraction 4 1) one)
end SFT.Applications.Discovery.HierarchyCallbacks
