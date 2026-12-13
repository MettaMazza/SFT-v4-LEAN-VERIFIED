import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.CollectionOperations
import SFT.Host.ListIteration
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Materials.MicrostructureLaws
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.ListIteration
open SFT.Host.CollectionOperations
namespace SFT.Materials.PhaseLedgerLaws
open CrystallographyLaws (positive held)
open MicrostructureLaws (part)
abbrev Word := List (String × Int)
def unique (xs : List String) := xs.eraseDups.length == xs.length
set_option genInjectivity false in
structure Ledger where
 phases : Word
 total : Nat
 fractions : List (String × Rat)
 recomposes : Bool

theorem Ledger.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Ledger.mk x0 x1 x2 x3 = Ledger.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Ledger.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Ledger.mk x0 x1 x2 x3 = Ledger.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Ledger.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def ledger (xs : Word) : Except String Ledger := do
 if xs.isEmpty || xs.any (·.1.isEmpty) then throw "phase ledger requires held phase labels"
 if !unique (xs.map Prod.fst) then throw "each phase label must occur once in the complete ledger"
 let ns ← xs.mapM (fun x => positive x.2 "phase count")
 let n := ns.sum
 let fs := xs.map (fun x => (x.1,(x.2 : Rat)/(n : Rat)))
 pure ⟨xs,n,fs,(fs.map Prod.snd).sum == 1⟩

set_option genInjectivity false in
structure Partition where
 left : Int
 bulk : Int
 right : Int
 leftPart : Rat
 rightPart : Rat
 reconstructs : Bool
 recomposes : Bool

theorem Partition.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Partition.mk x0 x1 x2 x3 x4 x5 x6 = Partition.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Partition.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Partition.mk x0 x1 x2 x3 x4 x5 x6 = Partition.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Partition.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def tie (l x r : Int) : Except String Partition := do
 let _ ← positive l "left endpoint"
 let _ ← positive x "bulk coordinate"
 let _ ← positive r "right endpoint"
 if !(l < x && x < r) then throw "bulk coordinate must lie strictly within held coexistence endpoints"
 let span := ((r-l : Int) : Rat)
 let a := ((r-x : Int) : Rat)/span
 let b := ((x-l : Int) : Rat)/span
 pure ⟨l,x,r,a,b,(l : Rat)*a+(r : Rat)*b == (x : Rat),a+b == 1⟩

open SFT.Host.IntegerEquality (differenceCases balance subtractParts addParts times)
theorem spanSplit (l x r : Int) : (r-x)+(x-l) = r-l := by
 induction r using differenceCases with | h rp rn =>
  induction x using differenceCases with | h xp xn =>
   induction l using differenceCases with | h lp ln =>
    simp only [subtractParts,addParts]
    apply balance
    conv => lhs; simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm,Nat.mul_comm]
    conv => rhs; simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm,Nat.mul_comm]
theorem bulkNumerator (l x r : Int) : l*(r-x)+r*(x-l)=x*(r-l) := by
 induction r using differenceCases with | h rp rn =>
  induction x using differenceCases with | h xp xn =>
   induction l using differenceCases with | h lp ln =>
    simp only [subtractParts,addParts,times]
    apply balance
    simp only [Nat.mul_add,Nat.add_mul]
    conv => lhs; simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm,Nat.mul_comm]
    conv => rhs; simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm,Nat.mul_comm]

set_option genInjectivity false in
structure Handoff where
 phases : List (String × Word)
 columns : List (String × List Int)
 equal : Bool
 retained : Bool

theorem Handoff.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Handoff.mk x0 x1 x2 x3 = Handoff.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Handoff.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Handoff.mk x0 x1 x2 x3 = Handoff.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Handoff.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def handoff (xs : List (String × Word)) : Except String Handoff := do
 if xs.length < 2 then throw "coexistence requires at least two held phases"
 for (name,w) in xs do
  if name.isEmpty || w.isEmpty || !unique (w.map Prod.fst) then throw "each phase requires one complete component handoff word"
  for (_,v) in w do
   let _ ← positive v "handoff token"
 let keys := (xs.headD ("",[])).2.map Prod.fst
 if xs.any (fun x => x.2.map Prod.fst != keys) then throw "coexisting phases must retain the same ordered component identities"
 let cols := keys.zipIdx.map fun (k,i) => (k,xs.map (fun x => ((lookup x.2 (i)).getD ("",0)).2))
 pure ⟨xs,cols,cols.all (fun c => c.2.eraseDups.length == 1),true⟩

set_option genInjectivity false in
structure Retention where
 path : List String
 label : String
 observations : List String
 count : Nat
 escape : String
 history : Bool

theorem Retention.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Retention.mk x0 x1 x2 x3 x4 x5 = Retention.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Retention.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Retention.mk x0 x1 x2 x3 x4 x5 = Retention.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Retention.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def retention (xs : List String) (step : Int) : Except String Retention := do
 if xs.length < 2 || xs.any String.isEmpty then throw "metastable retention requires a complete positive observation path"
 let n ← positive step "escape transition"
 if n ≥ xs.length then throw "escape transition must occur within the declared path"
 let ys := xs.take n
 pure ⟨xs,xs.headD "",ys,ys.length,(lookup xs (n)).getD "",true⟩

set_option genInjectivity false in
structure Instability where
 left : Nat
 centre : Nat
 right : Nat
 orientation : String
 departure : Option Nat
 signedOrFloating : Bool

theorem Instability.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Instability.mk x0 x1 x2 x3 x4 x5 = Instability.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Instability.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Instability.mk x0 x1 x2 x3 x4 x5 = Instability.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Instability.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def spinodal (l c r : Int) : Except String Instability := do
 let a ← positive l "local energy count"
 let b ← positive c "local energy count"
 let d ← positive r "local energy count"
 let x := b+b
 let y := a+d
 if x > y then return ⟨a,b,d,"separation-amplifying",some (x-y),false⟩
 if x < y then return ⟨a,b,d,"mixing-restoring",some (y-x),false⟩
 pure ⟨a,b,d,"boundary-equality",none,false⟩

abbrev Atom := String × List Int × String × Int
set_option genInjectivity false in
structure Shape where
 atoms : List Atom
 bijection : Bool
 diffusion : Bool
 cooperative : Bool

theorem Shape.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Shape.mk x0 x1 x2 x3 = Shape.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Shape.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Shape.mk x0 x1 x2 x3 = Shape.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Shape.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def displace (xs : List Atom) : Except String Shape := do
 if xs.isEmpty || !unique (xs.map Prod.fst) then throw "displacive transformation requires distinct held atoms"
 for (_,p,d,n) in xs do
  if p.length != 3 then throw "positions use positive generated coordinates"
  let _ ← p.mapM (fun x => positive x "position coordinate")
  if !["x-forward","x-opposed","y-forward","y-opposed","z-forward","z-opposed"].contains d then throw "displacement direction must be held rather than signed"
  let _ ← positive n "displacement magnitude"
 pure ⟨xs,true,false,true⟩

abbrev Edges := List (List String)
def normalize (es : Edges) : Edges :=
 SFT.MathematicsTranslation.FiniteSort.sort (es.map (fun e => SFT.MathematicsTranslation.FiniteSort.sort e textLE)).eraseDups labelsLE
set_option genInjectivity false in
structure Reconstruction where
 atoms : List String
 initial : Edges
 finalEdges : Edges
 broken : Edges
 formed : Edges
 conserved : Bool
 changed : Bool

theorem Reconstruction.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Reconstruction.mk x0 x1 x2 x3 x4 x5 x6 = Reconstruction.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Reconstruction.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Reconstruction.mk x0 x1 x2 x3 x4 x5 x6 = Reconstruction.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Reconstruction.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def reconstruct (xs : List String) (initial finalEdges : Edges) : Except String Reconstruction := do
 if xs.length < 2 || !unique xs then throw "reconstructive transformation requires distinct held atoms"
 let a := normalize initial
 let b := normalize finalEdges
 for e in a++b do
  if e.length != 2 || !unique e || !e.all xs.contains then throw "every bond must join two declared atoms"
 let lost := a.filter (fun e => !b.contains e)
 let gained := b.filter (fun e => !a.contains e)
 if lost.isEmpty || gained.isEmpty then throw "reconstructive change must break and form connectivity"
 pure ⟨xs,a,b,lost,gained,true,true⟩

set_option genInjectivity false in
structure OrderResult where
 reference : List String
 observed : List String
 matching : Option Nat
 reassigned : Option Nat
 matchingPart : Option Rat
 reassignedPart : Option Rat
 state : String
 conserved : Bool

theorem OrderResult.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : OrderResult.mk x0 x1 x2 x3 x4 x5 x6 x7 = OrderResult.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem OrderResult.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : OrderResult.mk x0 x1 x2 x3 x4 x5 x6 x7 = OrderResult.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact OrderResult.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def orderResult (a b : List String) : Except String OrderResult := do
 if a.length < 2 || a.length != b.length || (SFT.MathematicsTranslation.FiniteSort.sort a textLE) != (SFT.MathematicsTranslation.FiniteSort.sort b textLE) then throw "order comparison requires the same complete labelled carrier"
 let m := ((a.zip b).filter (fun x => x.1 == x.2)).length
 let n := a.length-m
 let state := if n == 0 then "ordered" else if m == 0 then "fully-reassigned" else "partially-disordered"
 pure ⟨a,b,held m,held n,part m a.length,part n a.length,state,true⟩

set_option genInjectivity false in
structure Arrest where
 relaxation : Nat
 observation : Nat
 status : String
 history : List String
 retained : Bool

theorem Arrest.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Arrest.mk x0 x1 x2 x3 x4 = Arrest.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Arrest.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Arrest.mk x0 x1 x2 x3 x4 = Arrest.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Arrest.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def arrest (r o : Int) (xs : List String) : Except String Arrest := do
 let a ← positive r "relaxation steps"
 let b ← positive o "observation steps"
 if xs.isEmpty || xs.any String.isEmpty then throw "kinetic arrest requires a retained state history"
 let s := if b < a then "kinetically-arrested-at-observation-boundary" else if b == a then "relaxation-boundary-equality" else "relaxation-observed"
 pure ⟨a,b,s,xs,true⟩

abbrev Record := Nat × Nat × Option Nat × Nat × Option Rat
set_option genInjectivity false in
structure PathResult where
 records : List Record
 complete : Bool
 labelled : Bool

theorem PathResult.mk.inj {x0 x1 x2 y0 y1 y2} (h : PathResult.mk x0 x1 x2 = PathResult.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem PathResult.mk.inj_iff {x0 x1 x2 y0 y1 y2} : PathResult.mk x0 x1 x2 = PathResult.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact PathResult.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def thermalPath (xs : List (Int × Int × Int × Int)) : Except String PathResult := do
 if xs.isEmpty then throw "transformation path requires at least one time-temperature record"
 let mut prev := 0
 let mut out : List Record := []
 for (t,k,x,n) in xs do
  let a ← positive t "time count"
  let b ← positive k "temperature count"
  let c ← positive n "carrier count"
  if a ≤ prev then throw "time records must be strictly ordered"
  if x < 0 || x > n then throw "transformed count must lie within the declared carrier"
  out := (a,b,held x.toNat,c,part x.toNat c)::out
  prev := a
 pure ⟨out.reverse,true,out.all (fun row => row.2.2.1.all (· ≥ 1))⟩
end SFT.Materials.PhaseLedgerLaws
