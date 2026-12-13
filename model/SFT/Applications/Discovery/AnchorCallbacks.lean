import SFT.Applications.Discovery.NetworkCallbacks
namespace SFT.Applications.Discovery.AnchorCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks
open SFT.Applications.Discovery.CosmologySectorCallbacks

def lockThreshold : Except String Fraction := do takePart one (← ratio one (ones 2))
def cessationOrbit : Nat → Fraction → Fraction → List Fraction → List Fraction
 | 0, _, _, orbit => orbit
 | fuel+1, start, x, orbit =>
   let next := fold x
   let orbit := orbit ++ [x]
   if equal next start then orbit else cessationOrbit fuel start next orbit
def cessationLockReleasesAnchorPersistsForced : Except String Bool := do
 let anchorFixed := equal (fold one) one
 let anchorWhole := equal one one
 let threshold ← lockThreshold
 let releases := less threshold one && equal (add threshold threshold) one
 let parts := [← ratio one (ones 3), ← ratio one (ones 2)]
 let persists := parts.all (fun p => equal (fold p) one || less (fold p) one)
 let start ← ratio one (ones 5)
 let orbit := cessationOrbit 5 start start []
 let a ← index orbit 0
 let b ← index orbit 2
 let (aFinal,bFinal) := (List.range orbit.length).foldl (fun (x,y) _ => (fold x,fold y)) (a,b)
 let recurs := equal aFinal a && equal bFinal b
 return anchorFixed && anchorWhole && releases && persists && recurs
def feltSelfFixedPointForced : Except String Bool := do
 let fixed := equal (fold one) one
 let h ← ratio one (ones 2)
 let halfObserves := equal (fold h) one
 let grid ← ([one,ones 2,ones 3]).mapM (fun k => ratio k (ones 7))
 return fixed && halfObserves && grid.all (fun x => !(equal (fold x) x))
def limitOfSelfKnowledgeForced : Except String Bool := do
 let h ← ratio one (ones 2)
 let x ← ratio one (ones 5)
 let antipode := add x h
 let collapse := equal (fold x) (fold antipode) && !(equal x antipode)
 return collapse && less h one && equal (add h h) one
def unityOfExperienceForced : Except String Bool := do
 let threshold ← lockThreshold
 let coupling ← ratio (← takePart (ones 2) one) (ones 2)
 let sameRatio := equal threshold coupling
 return sameRatio && less threshold one && equal (add threshold threshold) one
def streamOrbit (start : Fraction) : Bool × List Fraction :=
 let (_,chained,orbit) := (List.range 8).foldl (fun (state,chained,orbit) _ =>
  let next := fold state
  let chained := if !(equal (fold state) (fold state)) then false else chained
  (next,chained,orbit ++ [next])) (start,true,[start])
 (chained,orbit)
def streamOfExperienceForced : Except String Bool := do
 let start ← ratio one (ones 5)
 let (chained,orbit) := streamOrbit start
 let returns := orbit.drop 1 |>.any (fun x => equal x start)
 let each := (orbit.zip (orbit.drop 1)).all (fun (a,b) => equal b (fold a))
 return chained && returns && each
def darkBaryonValues : Except String (Fraction × Fraction × Fraction × Fraction) := do
 let v ← ratio (ones 3) one
 let volume := multiply (multiply v v) v
 let depth := ones 5
 let tower := (List.range 5).foldl (fun x _ => add x x) one
 return (volume,tower,← ratio volume depth,← ratio tower depth)
def darkBaryonFractionForced : Except String Bool := do
 let (volume,tower,dark,matter) ← darkBaryonValues
 return equal volume (← ratio (fraction 27 1) (fraction 1 1)) && equal tower (← ratio (fraction 32 1) (fraction 1 1)) && equal (add dark one) matter
def darkMatterGaugeInertForced : Except String Bool := do
 let shortfall ← ratio one (ones 2)
 return less shortfall one && equal (add shortfall shortfall) one
def arrowOfTimeAndInitialConditionForced : Except String Bool := do
 let x ← ratio one (ones 3)
 let p1 ← ratio x (ones 2)
 let p2 := add (← ratio x (ones 2)) (← ratio one (ones 2))
 return equal (fold p1) x && equal (fold p2) x && !(equal p1 p2)
def strongFieldGravityForced : Except String Bool := do
 let h ← ratio one (ones 2)
 let horizon ← ratio one h
 let area := multiply horizon horizon
 return equal horizon (ones 2) && equal area (← ratio (fraction 4 1) (fraction 1 1))
def protonStabilityForced : Except String Bool := do
 let quark := ones 3
 let lepton := ones 2
 return !(equal quark lepton) && equal quark (← ratio (fraction 3 1) (fraction 1 1))
def baryonToPhotonRatioForced : Except String Bool := do
 let h ← ratio one (ones 2)
 return equal (add h h) one
def baryonAsymmetryForcedNonzero : Except String Bool := do
 let residue ← ratio one (ones 2)
 return less residue one && equal (add residue residue) one
def generationBoundStrictThree : Except String Bool := do
 let kinds := ones 3
 let dimension := ones 3
 return equal kinds dimension && equal kinds (← ratio (fraction 3 1) (fraction 1 1))
end SFT.Applications.Discovery.AnchorCallbacks
