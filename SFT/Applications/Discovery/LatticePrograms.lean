import SFT.Applications.Discovery.PhysicalPrograms
namespace SFT.Applications.Discovery.LatticePrograms
open SFT.Applications.Discovery
open SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery.GravityCallbacks

def signedIndex {α : Type} (xs : List α) (i : Int) : Except String α :=
 let j := if i < 0 then Int.ofNat xs.length+i else i
 if j < 0 then .error "list index out of range" else index xs j.toNat
def step (occ : List Presence) (g : Fraction) : Except String (List Presence) := do
 let n := occ.length
 let keep ← takePart one g
 let h := multiply g half
 let back := (occ.drop 1).length
 let right ← (List.range n).mapM (fun i => index occ ((i+1)%n))
 let left ← (List.range n).mapM (fun i => index occ ((i+back)%n))
 (List.range n).mapM (fun i => do return presentSum [scale (← index occ i) keep,scale (← index left i) h,scale (← index right i) h])
def total (occ : List Presence) : Presence := presentSum occ
def run (occ : List Presence) (g : Fraction) (ticks : Int) : Except String (List Presence) := (List.range ticks.toNat).foldlM (fun cur _ => step cur g) occ
def arrivalLoop (dst : Int) (g : Fraction) : Nat → Nat → List Presence → Except String (Option Nat)
 | 0,_,_ => pure none
 | fuel+1,t,occ => do
  let next ← step occ g
  if (← signedIndex next dst).isSome then return some t
  arrivalLoop dst g fuel (t+1) next
def firstArrival (n src dst : Int) (g : Fraction) (maxTicks : Option Int := none) : Except String (Option Nat) :=
 let limit := maxTicks.getD (2*n)
 let occ := (List.range n.toNat).map (fun i => if Int.ofNat i=src then some one else none)
 arrivalLoop dst g limit.toNat 1 occ
def testLattice (n : Int := 8) (g : Fraction := fraction 1 3) : Except String Bool := do
 let src := n/2
 let occ := (List.range n.toNat).map (fun i => if Int.ofNat i=src then some one else none)
 let conserved := samePresence (total occ) (total (← run occ g 20))
 let front ← (List.range (n/2-1).toNat).allM (fun i => do
  let d := i+1
  return (← firstArrival n src ((src+Int.ofNat d)%n) g) == some d)
 let flat := List.replicate n.toNat (some one)
 let stationary := sameProfile (← step flat g) flat
 return conserved && front && stationary
abbrev BoolGrid := List (List Bool)
abbrev BoolCube := List BoolGrid
def gridAt {α : Type} (grid : List (List α)) (i j : Nat) : Except String α := do index (← index grid i) j
def cubeAt {α : Type} (cube : List (List (List α))) (i j k : Nat) : Except String α := do index (← index (← index cube i) j) k
def spreadOnce (reached : BoolGrid) : Except String BoolGrid := do
 let n := reached.length
 let row ← index reached 0
 let m := row.length
 let backR := (reached.drop 1).length
 (List.range n).mapM (fun i => (List.range m).mapM (fun j => do
  let bi := (i+backR)%n
  let fi := (i+1)%n
  let backC := (row.drop 1).length
  let bj := (j+backC)%m
  let fj := (j+1)%m
  let old ← gridAt reached i j
  let b ← gridAt reached bi j
  if b then return true
  let f ← gridAt reached fi j
  if f then return true
  let l ← gridAt reached i bj
  if l then return true
  let r ← gridAt reached i fj
  return if r then true else old))
def causalReached (n ticks : Int) : Except String BoolGrid :=
 let c := n.toNat/2
 let reached := (List.range n.toNat).map (fun i => (List.range n.toNat).map (fun j => decide (i=c) && decide (j=c)))
 (List.range ticks.toNat).foldlM (fun cur _ => spreadOnce cur) reached
def shiftAxis {α : Type} (cube : List (List (List α))) (axis : String) (forward : Bool) : Except String (List (List (List α))) := do
 let ni := cube.length
 let plane ← index cube 0
 let nj := plane.length
 let row ← index plane 0
 let nk := row.length
 let bi := (cube.drop 1).length
 let bj := (plane.drop 1).length
 let bk := (row.drop 1).length
 let sh := fun idx n back => if forward then (idx+1)%n else (idx+back)%n
 (List.range ni).mapM (fun i => (List.range nj).mapM (fun j => (List.range nk).mapM (fun k => do
  if SFT.Host.Text.equal axis "i" then cubeAt cube (sh i ni bi) j k
  else if SFT.Host.Text.equal axis "j" then cubeAt cube i (sh j nj bj) k
  else cubeAt cube i j (sh k nk bk))))
def causalReached3d (n ticks : Int) : Except String BoolCube := do
 let c := n.toNat/2
 let initial := (List.range n.toNat).map (fun i => (List.range n.toNat).map (fun j => (List.range n.toNat).map (fun k => decide (i=c) && decide (j=c) && decide (k=c))))
 (List.range ticks.toNat).foldlM (fun r _ => do
  let shifts ← (["i","j","k"]).flatMapM (fun axis => ([true,false]).mapM (fun f => shiftAxis r axis f))
  (List.range n.toNat).mapM (fun i => (List.range n.toNat).mapM (fun j => (List.range n.toNat).mapM (fun k => do
   if ← cubeAt r i j k then return true
   shifts.anyM (fun cube => cubeAt cube i j k))))) initial
def testLattice2d : Except String Bool := do
 let grid := (List.range 5).map (fun i => (List.range 5).map (fun j => if i=2 ∧ j=2 then some one else none))
 let lap := laplacian2d grid
 let center ← gridAt lap 1 1
 if !(SFT.Host.Text.equal center.1 "peak" && samePresence center.2 (some (fraction 4 1))) then return false
 let labels := lap.flatten.map Prod.fst
 let count := fun label => (labels.filter (fun s => SFT.Host.Text.equal s label)).length
 if count "peak" != 1 || count "well" != 4 || count "flat" != 4 then return false
 let counts ← ([1,2,3] : List Int).mapM (fun t => do return ((← causalReached 11 t).flatten.filter id).length)
 return counts == [5,13,25]
def testLattice3d : Except String Bool := do
 let cube := (List.range 5).map (fun i => (List.range 5).map (fun j => (List.range 5).map (fun k => if i=2 ∧ j=2 ∧ k=2 then some one else none)))
 let lap ← laplacian3d cube
 let center ← cubeAt lap 2 2 2
 if !(SFT.Host.Text.equal center.1 "peak" && samePresence center.2 (some (fraction 6 1))) then return false
 let counts ← ([1,2,3] : List Int).mapM (fun t => do return ((← causalReached3d 9 t).flatten.flatten.filter id).length)
 return counts == [7,25,63]

partial def hadamard (n : Nat) : List (List Int) :=
 if n=1 then [[1]] else
  let h := hadamard (n/2)
  h.map (fun row => row ++ row) ++ h.map (fun row => row ++ row.map (fun x => -x))
def binaryVectors : Nat → List (List Int)
 | 0 => [[]]
 | n+1 => let tail := binaryVectors n; tail.map (fun xs => 0::xs) ++ tail.map (fun xs => 1::xs)
def insertSupport (x : Nat × Nat) : List (Nat × Nat) → List (Nat × Nat)
 | [] => [x]
 | y::ys => if x=y then y::ys else if x.1<y.1 ∨ (x.1=y.1 ∧ x.2<y.2) then x::y::ys else y::insertSupport x ys
def walshUncertainty (k : Nat) : List (Nat × Nat) × (Nat × Nat) :=
 let n := 2^k
 let h := hadamard n
 let supports := (binaryVectors n).foldl (fun supports bits =>
  let st := bits.foldl (·+·) 0
  if st=0 then supports else
   let y := h.map (fun row => (row.zip bits).foldl (fun sum (a,b) => sum+a*b) 0)
   let sf := (y.filter (fun v => decide (v≠0))).length
   insertSupport (st.toNat,sf) supports) []
 (supports,(1,n))
def supportProduct (st sf : Fraction) : Fraction := multiply st sf
def satisfiesUncertainty (st sf : Fraction) (k : Int) : Bool := le (ParticleCallbacks.dimension k) (supportProduct st sf)
def measurementForcesFrequencySupport (k : Int) : Fraction := ParticleCallbacks.dimension k
def minUncertaintyProduct (k : Int) : Fraction := ParticleCallbacks.dimension k
def testUncertainty (k : Nat := 4) : Bool :=
 let n := ParticleCallbacks.dimension (Int.ofNat k)
 let (supports,single) := walshUncertainty k
 let ok := supports.all (fun (st,sf) => satisfiesUncertainty (fraction (Int.ofNat st) 1) (fraction (Int.ofNat sf) 1) (Int.ofNat k))
 let st := fraction (Int.ofNat single.1) 1
 let sf := fraction (Int.ofNat single.2) 1
 ok && equal st one && equal sf n && equal (supportProduct st sf) n && equal (measurementForcesFrequencySupport (Int.ofNat k)) n
end SFT.Applications.Discovery.LatticePrograms
