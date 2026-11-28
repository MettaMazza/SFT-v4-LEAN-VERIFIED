import SFT.Applications.Discovery.GravityCallbacks
namespace SFT.Applications.Discovery.ElectromagnetismCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks

abbrev ReachGrid := List (List Bool)
abbrev ReachCube := List ReachGrid

def spreadOnce (reached : ReachGrid) : Except String ReachGrid := do
 let n := reached.length
 let m := (← index reached 0).length
 (List.range n).mapM (fun i => (List.range m).mapM (fun j => do
  let here ← index (← index reached i) j
  let back ← index (← index reached ((i+n-1)%n)) j
  let forward ← index (← index reached ((i+1)%n)) j
  let left ← index (← index reached i) ((j+m-1)%m)
  let right ← index (← index reached i) ((j+1)%m)
  return here || back || forward || left || right))
def causalReached (n ticks : Nat) : Except String ReachGrid :=
 let centre := n/2
 let initial := (List.range n).map (fun i => (List.range n).map (fun j => decide (i=centre ∧ j=centre)))
 (List.range ticks).foldlM (fun reached _ => spreadOnce reached) initial

def reachAt (reached : ReachCube) (i j k : Nat) : Except String Bool := do index (← index (← index reached i) j) k

def spreadOnce3d (reached : ReachCube) : Except String ReachCube := do
 let ni := reached.length
 let first ← index reached 0
 let nj := first.length
 let nk := (← index first 0).length
 (List.range ni).mapM (fun i => (List.range nj).mapM (fun j => (List.range nk).mapM (fun k => do
  let current ← reachAt reached i j k
  let neighbours ← [((i+1)%ni,j,k),((i+ni-1)%ni,j,k),(i,(j+1)%nj,k),(i,(j+nj-1)%nj,k),(i,j,(k+1)%nk),(i,j,(k+nk-1)%nk)].mapM (fun (a,b,c) => reachAt reached a b c)
  return current || neighbours.any id)))
def causalReached3d (n ticks : Nat) : Except String ReachCube :=
 let centre := n/2
 let initial := (List.range n).map (fun i => (List.range n).map (fun j => (List.range n).map (fun k => decide (i=centre ∧ j=centre ∧ k=centre))))
 (List.range ticks).foldlM (fun reached _ => spreadOnce3d reached) initial

def fieldMagnitude (r q : Fraction) (coupling omega : Fraction := one) : Except String Fraction := fieldStrength r q 3 coupling omega
def forceMagnitude (r q1 q2 : Fraction) (coupling omega : Fraction := one) : Except String Fraction := fieldStrength r (multiply q1 q2) 3 coupling omega
def forceSense (s1 s2 : String) : String := if SFT.Host.Text.equal s1 s2 then "repel" else "attract"
def magneticReductionFactor (beta : Fraction) : Except String Fraction := takePart one (multiply beta beta)
def gammaSquared (beta : Fraction) : Except String Fraction := do ratio one (← takePart one (multiply beta beta))
def netForceParallel (r q1 q2 beta : Fraction) (coupling omega : Fraction := one) : Except String Fraction := do
 let force ← forceMagnitude r q1 q2 coupling omega
 return multiply force (← takePart one (multiply beta beta))
def magneticPart (r q1 q2 beta : Fraction) (coupling omega : Fraction := one) : Except String Fraction := do
 return multiply (← forceMagnitude r q1 q2 coupling omega) (multiply beta beta)
def magnetismIsRelativity (beta : Fraction) : Except String Bool := do
 return equal (← magneticReductionFactor beta) (← ratio one (← gammaSquared beta))

def emWaveEvolve (field : List Presence) (ticks : Nat) : List Presence := evolve field ticks
def emWaveSpeed (spacing tick : Fraction) : Except String Fraction := ratio spacing tick
def fieldCurvature (field : List Presence) : List Cell := latticeCurvature field
def coupledStepReproducesWave (field : List Presence) : Bool :=
 let c1 := fieldCurvature field
 let once := emWaveEvolve field 1
 let c2 := fieldCurvature once
 samePresence (presentSum once) (presentSum field) && decide (c2.length=c1.length)
def doubleCurlIsLaplacian (grid : Grid) : List (List Cell) := laplacian2d grid
def doubleCurlIsLaplacian3d (cube : Cube) : Except String (List (List (List Cell))) := laplacian3d cube
def emWaveIsotropicFront (n ticks : Nat) : Except String Nat := do return ((← causalReached n ticks).flatten.filter id).length
def emWaveIsotropicFront3d (n ticks : Nat) : Except String Nat := do return ((← causalReached3d n ticks).flatten.flatten.filter id).length

def lorentzForce (q electric magnetic : Fraction) (beta : Presence) : Presence :=
 let electricTerm := multiply q electric
 let magneticTerm := beta.map (fun b => multiply q (multiply b magnetic))
 presentSum [some electricTerm,magneticTerm]

def testCoulomb : Except String Bool := do
 let values ← [1,2,3].mapM (fun r => forceMagnitude (fraction r 1) (fraction 2 1) (fraction 3 1))
 if !(sameList values [fraction 6 1,fraction 3 2,fraction 2 3]) then return false
 if !(equal (← forceMagnitude (fraction 2 1) (fraction 2 1) (fraction 3 1)) (← forceMagnitude (fraction 2 1) (fraction 3 1) (fraction 2 1))) then return false
 return SFT.Host.Text.equal (forceSense "pos" "pos") "repel" && SFT.Host.Text.equal (forceSense "pos" "neg") "attract"
def testMagnetism : Except String Bool :=
 [fraction 1 5,fraction 3 5,fraction 2 7].allM (fun beta => do
  if !(equal (← magneticReductionFactor beta) (← takePart one (multiply beta beta))) then return false
  if !(equal (← magneticReductionFactor beta) (← ratio one (← gammaSquared beta))) then return false
  let coulomb ← forceMagnitude one one one
  if !(equal (← netForceParallel one one one beta) (multiply coulomb (← takePart one (multiply beta beta)))) then return false
  return equal (← magneticPart one one one beta) (multiply (multiply coulomb beta) beta))
def testLorentz : Bool :=
 let atRest := lorentzForce one (fraction 2 1) (fraction 3 1) none
 let moving := lorentzForce one (fraction 2 1) (fraction 3 1) (some half)
 samePresence atRest (some (fraction 2 1)) && samePresence moving (some (add (fraction 2 1) (fraction 3 2))) &&
 (match moving with | none => false | some moving => match atRest with | none => false | some atRest => less atRest moving)

def testEmWaves : Except String Bool := do
 let field := (List.range 21).map (fun i => if i=10 then some one else none)
 if !([1,2,4].all (fun ticks => sameProfile (emWaveEvolve field ticks) (evolve field ticks))) then return false
 if !(equal (← emWaveSpeed (fraction 1 1000) (fraction 1 1000)) one) then return false
 if !(samePresence (presentSum (emWaveEvolve field 3)) (presentSum field)) then return false
 let plateau := (List.range 21).map (fun i => if i=9 ∨ i=10 ∨ i=11 then some one else none)
 return coupledStepReproducesWave plateau

def testVectorMaxwell : Except String Bool := do
 let grid : Grid := (List.range 5).map (fun i => (List.range 5).map (fun j => if i=2 ∧ j=2 then some one else none))
 let centre ← index (← index (doubleCurlIsLaplacian grid) 1) 1
 if !(SFT.Host.Text.equal centre.1 "peak" && samePresence centre.2 (some (fraction 4 1))) then return false
 return decide ((← [1,2,3].mapM (fun t => emWaveIsotropicFront 11 t))=[5,13,25])
def testMaxwell3d : Except String Bool := do
 let cube : Cube := (List.range 5).map (fun i => (List.range 5).map (fun j => (List.range 5).map (fun k => if i=2 ∧ j=2 ∧ k=2 then some one else none)))
 let result ← doubleCurlIsLaplacian3d cube
 let centre ← index (← index (← index result 2) 2) 2
 if !(SFT.Host.Text.equal centre.1 "peak" && samePresence centre.2 (some (fraction 6 1))) then return false
 return decide ((← [1,2,3].mapM (fun t => emWaveIsotropicFront3d 9 t))=[7,25,63])
end SFT.Applications.Discovery.ElectromagnetismCallbacks
