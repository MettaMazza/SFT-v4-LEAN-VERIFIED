import SFT.Host.CollectionOperations
import SFT.Host.ListIteration
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.CrystallographyLaws
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.ListIteration
open SFT.Host.CollectionOperations
namespace SFT.Materials.MicrostructureLaws
open CrystallographyLaws (positive held)
def part (n total : Nat) : Option Rat :=
 if n == 0 then none else some ((n : Rat) / (total : Rat))
set_option genInjectivity false in
structure Balance where
 siteCount : Nat
 sites : List Int
 defects : Option Nat
 hosts : Option Nat
 defectPart : Option Rat
 hostPart : Option Rat
 complete : Bool

theorem Balance.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Balance.mk x0 x1 x2 x3 x4 x5 x6 = Balance.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Balance.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Balance.mk x0 x1 x2 x3 x4 x5 x6 = Balance.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Balance.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def siteBalance (count : Int) (sites : List Int) : Except String Balance := do
 let n ← positive count "site count"
 let msg := "defect sites must be distinct members of the finite carrier"
 if sites.eraseDups.length != sites.length then throw msg
 let _ ← sites.mapM fun i => do
  if (← positive i "defect site") > n then throw msg
  pure ()
 let k := sites.length
 pure ⟨n,sites,held k,held (n-k),part k n,part (n-k) n,k+(n-k)==n⟩

theorem partition (n k : Nat) (h : k ≤ n) : k+(n-k)=n := by
  rw [Nat.add_comm]
  induction k generalizing n with
  | zero => rfl
  | succ b ih =>
    cases n with
    | zero => exact False.elim (Nat.not_succ_le_zero _ h)
    | succ a => rw [Nat.succ_sub_succ]; exact congrArg Nat.succ (ih a (Nat.le_of_succ_le_succ h))

set_option genInjectivity false in
structure Step where
 source : List Int
 target : List Int
 axis : String × Nat
 direction : String

theorem Step.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Step.mk x0 x1 x2 x3 = Step.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Step.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Step.mk x0 x1 x2 x3 = Step.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Step.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

set_option genInjectivity false in
structure Migration where
 initial : List Int
 terminal : List Int
 steps : List Step
 count : Nat
 retained : Bool

theorem Migration.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Migration.mk x0 x1 x2 x3 x4 = Migration.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Migration.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Migration.mk x0 x1 x2 x3 x4 = Migration.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Migration.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def migration (points : List (List Int)) : Except String Migration := do
 let msg := "migration requires at least one transition over positive lattice coordinates"
 if points.length < 2 then throw msg
 let _ ← points.mapM fun p => do
  if p.length != 3 then throw msg
  p.mapM (fun x => positive x "coordinate")
 let steps ← (points.zip (points.drop 1)).mapM fun (a,b) => do
  let changes := (a.zip b).zipIdx.filter (fun x => x.1.1 != x.1.2)
  if changes.length != 1 then throw "each migration transition must change exactly one lattice axis"
  let ((l,r),i) := changes.headD ((0,0),0)
  if (r-l).natAbs != 1 then throw "each migration transition must be one adjacent lattice step"
  pure (Step.mk a b ("axis",i+1) (if r > l then "forward" else "opposed"))
 pure ⟨points.headD [],points.getLast?.getD [],steps,steps.length,true⟩

set_option genInjectivity false in
structure Reaction where
 lines : List (String × Int)
 result : String × Option Nat
 conserved : Bool

theorem Reaction.mk.inj {x0 x1 x2 y0 y1 y2} (h : Reaction.mk x0 x1 x2 = Reaction.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Reaction.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Reaction.mk x0 x1 x2 = Reaction.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Reaction.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def reaction (lines : List (String × Int)) : Except String Reaction := do
 if lines.isEmpty || lines.any (fun x => x.1 != "forward" && x.1 != "opposed") then
  throw "dislocation lines require held orientations"
 let total := fun label => do
  let ws ← (lines.filter (fun x => x.1 == label)).mapM (fun x => positive x.2 "line magnitude")
  pure (ws.foldl Nat.add 0)
 let f ← total "forward"
 let o ← total "opposed"
 let result := CrystallographyLaws.cancel "forward" "opposed" f o
 pure ⟨lines,result,decide (f+o ≥ result.2.getD 1)⟩
set_option genInjectivity false in
structure Modes where
 glide : String × String
 climb : String × String × String × String
 crossSlip : String × String × String × String
 reconstruct : Bool

theorem Modes.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Modes.mk x0 x1 x2 x3 = Modes.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Modes.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Modes.mk x0 x1 x2 x3 = Modes.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Modes.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def modes (line plane alternate vacancy : String) : Except String Modes := do
 if [line,plane,alternate,vacancy].any String.isEmpty || plane == alternate then
  throw "dislocation mode labels must be nonempty and planes distinct"
 pure ⟨(line,plane),(line,plane,vacancy,"adjacent-parallel-plane"),
   (line,plane,alternate,"line-orientation-retained"),true⟩

set_option genInjectivity false in
structure Growth where
 initial : List Nat
 curvature : List Rat
 donor : Nat
 receiver : Nat
 finalAreas : List Nat
 conserved : Bool

theorem Growth.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Growth.mk x0 x1 x2 x3 x4 x5 = Growth.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Growth.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Growth.mk x0 x1 x2 x3 x4 x5 = Growth.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Growth.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def growth (grains : List (Int × Int)) : Except String Growth := do
 if grains.length < 2 then throw "grain growth requires at least two grains"
 let normalized ← grains.mapM fun (a,b) => do pure (← positive a "grain area",← positive b "boundary cells")
 let areas := normalized.map Prod.fst
 let ratios := normalized.map fun (a,b) => (b : Rat)/(a : Rat)
 let first := (ratios.headD 0,0)
 let donor := (ratios.zipIdx.foldl (fun best x => if x.1 > best.1 then x else best) first).2
 let receiver := (ratios.zipIdx.foldl (fun best x => if x.1 < best.1 then x else best) first).2
 if donor == receiver || (lookup areas (donor)) == some 1 then throw "declared carrier has no lawful one-cell curvature transfer"
 let after := areas.zipIdx.map fun (n,i) => if i == donor then n-1 else if i == receiver then n+1 else n
 pure ⟨areas,ratios,donor+1,receiver+1,after,after.foldl Nat.add 0 == areas.foldl Nat.add 0⟩

def relation : Option Rat → Option Rat → String
 | none,none => "structural-absence"
 | none,some _ => "boundary-only"
 | some _,none => "bulk-only"
 | some a,some b => if b == a then "equal" else if b > a then "boundary-enriched" else "boundary-depleted"
def insertLabel (x : String) : List String → List String
 | [] => [x]
 | y::ys => if textLE x y then x::y::ys else y::insertLabel x ys
set_option genInjectivity false in
structure Segregation where
 bulk : List String
 boundary : List String
 rows : List (String × Option Rat × Option Rat × String)
 retained : Bool

theorem Segregation.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Segregation.mk x0 x1 x2 x3 = Segregation.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Segregation.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Segregation.mk x0 x1 x2 x3 = Segregation.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Segregation.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def segregation (bulk boundary : List String) : Except String Segregation := do
 if bulk.isEmpty || boundary.isEmpty || (bulk++boundary).any String.isEmpty then
  throw "segregation requires complete bulk and boundary carriers"
 let labels := (bulk++boundary).eraseDups.foldr insertLabel []
 let rows := labels.map fun x =>
  let a := part (bulk.count x) bulk.length
  let b := part (boundary.count x) boundary.length
  (x,a,b,relation a b)
 pure ⟨bulk,boundary,rows,true⟩

def seek (a b : Nat) : Nat → Nat → Nat
 | 0,c => c
 | n+1,c => if c%b == 0 then c else seek a b n (c+a)
def leastCommonReturn (a b : Int) : Except String Nat := do
 let x ← positive a "matrix step"
 let y ← positive b "precipitate step"
 pure (seek x y (y-1) x)
set_option genInjectivity false in
structure Inclusion where
 matrix : Nat
 precipitate : Nat
 span : Nat
 common : Nat
 classification : String

theorem Inclusion.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Inclusion.mk x0 x1 x2 x3 x4 = Inclusion.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Inclusion.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Inclusion.mk x0 x1 x2 x3 x4 = Inclusion.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Inclusion.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def inclusion (a b span : Int) : Except String Inclusion := do
 let x ← positive a "matrix step"
 let y ← positive b "precipitate step"
 let n ← positive span "observed span"
 let c ← leastCommonReturn a b
 pure ⟨x,y,n,c,if x == y then "coherent" else if c ≤ n then "semicoherent-common-return-retained" else "incoherent-within-declared-span"⟩
set_option genInjectivity false in
structure Transfer where
 initial : List Nat
 finalSizes : List (Option Nat)
 donor : Nat
 receiver : Nat
 amount : Nat
 conserved : Bool
 surviving : Nat

theorem Transfer.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Transfer.mk x0 x1 x2 x3 x4 x5 x6 = Transfer.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Transfer.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Transfer.mk x0 x1 x2 x3 x4 x5 x6 = Transfer.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Transfer.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def coarsen (sizes : List Int) (donor receiver amount : Int) : Except String Transfer := do
 if sizes.length < 2 || donor == receiver then throw "coarsening requires distinct donor and receiver"
 let xs ← sizes.mapM (fun x => positive x "particle carrier")
 let i ← positive donor "donor index"
 let j ← positive receiver "receiver index"
 let n ← positive amount "transfer amount"
 if i > xs.length || j > xs.length || n > (lookup xs (i-1)).getD 0 then throw "coarsening transfer exceeds declared carrier"
 let after := xs.zipIdx.map fun (x,k) => held (if k+1 == i then x-n else if k+1 == j then x+n else x)
 let survivors := after.filterMap id
 pure ⟨xs,after,i,j,n,survivors.foldl Nat.add 0 == xs.foldl Nat.add 0,survivors.length⟩

theorem transferSum (a b n : Nat) (h : n ≤ a) : (a-n)+(b+n)=a+b := by
 rw [Nat.add_comm b n, ← Nat.add_assoc, Nat.add_comm (a-n) n, partition a n h]
set_option genInjectivity false in
structure Motion where
 path : List Int
 orientation : String
 distance : Option Nat
 velocity : Option Rat
 mobility : Option Rat
 retained : Option Bool

theorem Motion.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Motion.mk x0 x1 x2 x3 x4 x5 = Motion.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Motion.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Motion.mk x0 x1 x2 x3 x4 x5 = Motion.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Motion.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def motion (path : List Int) (drive : Int) : Except String Motion := do
 if path.length < 2 then throw "interface motion requires a positive path"
 let _ ← path.mapM (fun x => positive x "interface position")
 let k ← positive drive "driving count"
 let a := path.headD 0
 let b := path.getLast?.getD 0
 if a == b then return ⟨path,"structural-absence",none,none,none,none⟩
 let n := (b-a).natAbs
 pure ⟨path,if b>a then "forward" else "opposed",some n,part n (path.length-1),part n k,some true⟩

abbrev Feature := String × Int × Rat
set_option genInjectivity false in
structure Correspondence where
 features : List Feature
 count : Nat
 sites : Nat
 response : Rat
 retained : Bool

theorem Correspondence.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Correspondence.mk x0 x1 x2 x3 x4 = Correspondence.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Correspondence.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Correspondence.mk x0 x1 x2 x3 x4 = Correspondence.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Correspondence.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def multiscale (features : List Feature) : Except String Correspondence := do
 let msg := "multiscale correspondence requires exact positive feature records"
 if features.isEmpty then throw msg
 let _ ← features.mapM fun (label,n,x) => do
  if label.isEmpty then throw msg
  let _ ← positive n "feature count"
  if x ≤ 0 then throw msg
  pure ()
 let total := features.foldl (fun n x => n+x.2.1.toNat) 0
 let weighted := features.foldl (fun (v : Rat) x => v+x.2.2*(x.2.1 : Rat)) 0
 pure ⟨features,features.length,total,weighted/(total : Rat),true⟩
end SFT.Materials.MicrostructureLaws
