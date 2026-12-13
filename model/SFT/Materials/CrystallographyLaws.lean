import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.CollectionOperations
import SFT.Host.ListIteration
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Host.Utf8Append
import Std
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.ListIteration
open SFT.Host.CollectionOperations
namespace SFT.Materials.CrystallographyLaws

def positive (x : Int) (name : String) : Except String Nat :=
 if x < 1 then throw (SFT.Host.Utf8Append.append name " must be a positive generated count") else pure x.toNat

def phases := ["phase-one","phase-two","phase-three","phase-four"]
def phase (n : Nat) := (lookup phases ((n-1)%4)).getD ""
def phaseLabel (step : Int) : Except String String := do pure (phase (← positive step "phase step"))
def held (n : Nat) : Option Nat := if n == 0 then none else some n
abbrev Path := String × Int
abbrev Axis := String × Option Nat
set_option genInjectivity false in
structure Diffraction where
 input : List Path
 totals : List Axis
 axes : List Axis
 intensity : Option Nat

theorem Diffraction.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Diffraction.mk x0 x1 x2 x3 = Diffraction.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Diffraction.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Diffraction.mk x0 x1 x2 x3 = Diffraction.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Diffraction.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def cancel (a b : String) (x y : Nat) : Axis :=
 if x == y then ("structural-absence",none)
 else if x > y then (a,some (x-y)) else (b,some (y-x))
def weight (paths : List Path) (label : String) : Nat :=
 paths.foldl (fun n p => if p.1 == label then n+p.2.toNat else n) 0
def diffraction (paths : List Path) : Except String Diffraction := do
 if paths.isEmpty then throw "diffraction requires a positive path carrier"
 for (label,w) in paths do
  unless phases.contains label do throw "unregistered phase label"
  let _ ← positive w "path weight"
 let count := weight paths
 let totals := phases.map fun k => (k,held (count k))
 let axes := [("phase-one","phase-three"),("phase-two","phase-four")].map fun (a,b) =>
  cancel a b (count a) (count b)
 let intensity := (axes.map fun a => let w := a.2.getD 0; w*w).sum
 pure ⟨paths,totals,axes,held intensity⟩

def structureFactor (scatterers : List (Int × Int)) (step : Int) :
    Except String (List (Int × Int) × Int × Diffraction) := do
 let k ← positive step "reciprocal step"
 let paths ← scatterers.mapM fun (w,x) => do
  let _ ← positive w "scatterer weight"
  let p ← positive x "scatterer position"
  pure (phase (p*k),w)
 pure (scatterers,step,← diffraction paths)

local instance pairOrder {α β : Type} [Ord α] [Ord β] : Ord (α × β) where
 compare a b := match compare a.1 b.1 with
  | .eq => compare a.2 b.2
  | .lt => .lt
  | .gt => .gt

local instance : Ord String := ⟨compareText⟩

def frequencies {α : Type} [BEq α] [Ord α] (xs : List α) : List (α × Rat) :=
 (SFT.MathematicsTranslation.FiniteSort.sort xs.eraseDups (fun a b => compare a b != .gt)).map fun x =>
  (x,(xs.count x : Rat) / (xs.length : Rat))
def distribution (xs : List String) : Except String (List (String × Rat)) := do
 if xs.isEmpty || xs.any String.isEmpty then throw "distribution requires positive held labels"
 pure (frequencies xs)
def lagPairs (word : List String) (lag : Int) : Except String (List ((String × String) × Rat)) := do
 let k ← positive lag "lag"
 if k >= word.length || word.any String.isEmpty then throw "lag must leave a positive observed pair carrier"
 pure (frequencies (word.zip (word.drop k)))
def diffuse (word : List String) : Except String (List (Nat × Nat)) := do
 if word.length < 2 then throw "diffuse support requires at least one pair"
 (List.range (word.length-1)).mapM fun i => do pure (i+1,(← lagPairs word (.ofNat (i+1))).length)

set_option genInjectivity false in
structure Stacking where
 word : List String
 faults : List Nat
 count : Option Nat
 support : List (Nat × Option Nat)

theorem Stacking.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Stacking.mk x0 x1 x2 x3 = Stacking.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Stacking.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Stacking.mk x0 x1 x2 x3 = Stacking.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Stacking.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def offset (x : String) : Nat := if x == "A" then 1 else if x == "B" then 2 else 3
def stacking (word : List String) : Except String Stacking := do
 if word.isEmpty || word.any (fun x => !["A","B","C"].contains x) then throw "stacking word requires A/B/C labels"
 let pairs := word.zip (word.drop 1)
 if pairs.any (fun p => p.1 == p.2) then throw "adjacent close-packed layers cannot occupy one label"
 let faults := pairs.zipIdx.filterMap fun ((a,b),i) =>
  if offset b == (offset a)%3+1 then none else some (i+1)
 let support ← [1,2,3,4].mapM fun k => do
  let paths := word.zipIdx.map fun (x,i) => (phase ((i+1+offset x)*k),(1:Int))
  pure (k,(← diffraction paths).intensity)
 pure ⟨word,faults,held faults.length,support⟩

abbrev Point := Int × Int × Int
def swap (p : Point) : Point := (p.2.1,p.1,p.2.2)
theorem swapTwice (p : Point) : swap (swap p) = p := rfl
def twinTransform (xs : List Int) : Except String Point := do
 let msg := "twin point requires three positive coordinates"
 if xs.length != 3 then throw msg
 let a := xs.headD 0
 let b := (xs.drop 1).headD 0
 let c := (xs.drop 2).headD 0
 for x in xs do
  let _ ← positive x "coordinate"
 pure (swap (a,b,c))
set_option genInjectivity false in
structure Domains where
 first : List Point
 second : List Point
 involution : Bool
 shared : List Point
 specific : List Point

theorem Domains.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Domains.mk x0 x1 x2 x3 x4 = Domains.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Domains.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Domains.mk x0 x1 x2 x3 x4 = Domains.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Domains.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def ordered (ps : List Point) := SFT.MathematicsTranslation.FiniteSort.sort ps.eraseDups (fun a b => compare a b != .gt)
def twin (points : List (List Int)) : Except String Domains := do
 if points.isEmpty then throw "twin domain requires a positive point carrier"
 let second ← points.mapM twinTransform
 let first := points.map fun xs => ((lookup xs (0)).getD 0,(lookup xs (1)).getD 0,(lookup xs (2)).getD 0)
 let shared := ordered (first.filter second.contains)
 let specific := ordered ((first ++ second).filter fun p => first.contains p != second.contains p)
 pure ⟨first,second,second.map swap == first,shared,specific⟩

def fibre (i : Nat) := (i,"modulation-successor",i)
set_option genInjectivity false in
structure Modulation where
 carrier : List (Nat × String × Nat)
 mainIndices : List (Nat × Option Nat)
 satelliteIndices : List (Nat × Nat)
 restored : Bool
 fresh : Bool

theorem Modulation.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Modulation.mk x0 x1 x2 x3 x4 = Modulation.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Modulation.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Modulation.mk x0 x1 x2 x3 x4 = Modulation.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Modulation.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def modulation (base : Int) : Except String Modulation := do
 let n ← positive base "base count"
 let indices := (List.range n).map Nat.succ
 let carrier := indices.map fibre
 pure ⟨carrier,indices.map (·,none),indices.map (fun i => (i,i)),false,!carrier.contains (fibre (n+1))⟩
end SFT.Materials.CrystallographyLaws

#print axioms SFT.Materials.CrystallographyLaws.positive
