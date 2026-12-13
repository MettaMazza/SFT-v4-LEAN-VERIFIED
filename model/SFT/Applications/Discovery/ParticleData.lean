import SFT.Host.ListIteration
import SFT.Host.Utf8Read
/- Relevant particle v0.26.2 adapter operations. Original copyright (c) 2018-2026 Eduardo Rodrigues and Henry Schreiner; BSD-3-Clause license and bound sources in reference/applications/particle-v0.26.2. -/
import SFT.Applications.Discovery.USDEPhysics
import SFT.Applications.Discovery.Source
import Lean.Data.Json
open scoped SFT.Host.ListIteration
open SFT.Host.Binary64 (Scalar)
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.ParticleData
open SFT.Applications.Discovery
open SFT.Host.Text

def digit (id : Int) (place : Nat) : Nat := id.natAbs / 10^(place-1) % 10
def extra (id : Int) : Nat := id.natAbs / 10000000
def fundamental (id : Int) : Nat :=
 if extra id>0 then 0 else if id.natAbs≤100 then id.natAbs
 else if digit id 3=0 && digit id 4=0 then id.natAbs%10000 else 0
def nucleus (id : Int) : Bool :=
 decide (id.natAbs=2112 ∨ id.natAbs=2212) || (decide (digit id 10=1 ∧ digit id 9=0) && decide (id.natAbs/10%1000 ≥ id.natAbs/10000%1000))
def diquark (id : Int) : Bool :=
 decide (extra id=0 ∧ id.natAbs>100 ∧ ¬(0<fundamental id ∧ fundamental id≤100) ∧ digit id 1>0 ∧ digit id 2=0 ∧ digit id 3>0 ∧ digit id 4>0)
def baryon (id : Int) : Bool :=
 if id.natAbs≤100 then false else
 if id.natAbs=1000000010 || id.natAbs=1000010010 then true else
 decide (extra id=0 ∧ ¬(0<fundamental id ∧ fundamental id≤100)) &&
 (decide (id.natAbs=2110 ∨ id.natAbs=2210) || [1,2,3,4].all (fun p => decide (digit id p>0)))
def susy (id : Int) : Bool := decide (extra id=0 ∧ (digit id 7=1 ∨ digit id 7=2) ∧ digit id 6=0 ∧ fundamental id≠0)
def rhadron (id : Int) : Bool := decide (extra id=0 ∧ digit id 7=1 ∧ digit id 6=0) && !susy id && [1,2,3].all (fun p => decide (digit id p≠0))
def dyon (id : Int) : Bool := decide (extra id=0 ∧ digit id 7=4 ∧ digit id 6=1 ∧ (digit id 5=1 ∨ digit id 5=2) ∧ digit id 2≠0 ∧ digit id 1=0)
def pentaquark (id : Int) : Bool :=
 decide (extra id=0 ∧ digit id 7=9 ∧ digit id 6≠9 ∧ digit id 6≠0 ∧ digit id 1≠9) &&
 [1,2,3,4,5].all (fun p => decide (digit id p≠0)) && decide (digit id 3≤digit id 4 ∧ digit id 4≤digit id 5 ∧ digit id 5≤digit id 6)
def hasQuark (id : Int) (q : Nat) : Bool := Id.run do
 if nucleus id then
  if q=1 || q=2 then return true
  if q=3 && id≠2112 && id≠2212 then return decide (digit id 8>0)
 if dyon id || extra id>0 || fundamental id>0 then return false
 if rhadron id then
  let mut iz := 7
  for loc in [6,5,4,3,2] do
   if digit id loc=0 then iz := loc
   else if loc≠iz-1 && digit id loc=q then return true
  return false
 return ([2,3,4].any (fun p => decide (digit id p=q))) || (pentaquark id && (decide (digit id 5=q ∨ digit id 6=q)))

set_option genInjectivity false in
structure Row where
 id : Int
 mass : Option Scalar
 upper : Option Scalar
 lower : Option Scalar
 isospin : String
 anti : Int
 charge : Int
 pdgName : String

theorem Row.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Row.mk x0 x1 x2 x3 x4 x5 x6 x7 = Row.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Row.mk x0 x1 x2 x3 x4 x5 x6 x7 = Row.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Row.mk.inj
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


def chargeInName (r : Row) : Bool :=
 if r.anti=2 then true
 else if [23,25,111,130,310,311,-311].any (fun p => decide (r.id=p)) then true
 else if diquark r.id then false
 else if r.id.natAbs=2212 || r.id.natAbs=2112 || r.id.natAbs<19 then false
 else if r.charge=50 && !nucleus r.id then false
 else if r.anti=0 then
  if r.id<25 then false else
  if ["eta","h(","h'(","omega","phi","f","f'"].any (fun part => (Source.findAfter (chars part) (chars r.pdgName)).isSome) then false
  else !([3,4,5,6].any (hasQuark r.id))
 else if baryon r.id && digit r.id 3=1 && SFT.Host.Text.equal r.isospin "0" && hasQuark r.id 3 && !([4,5,6].any (hasQuark r.id)) then false
 else !nucleus r.id
def chargeText (c : Int) : String :=
 if c=6 then "++" else if c=4 then "+4/3" else if c=3 then "+" else if c=2 then "+2/3" else if c=1 then "+1/3" else if c=0 then "0" else if c=(-1) then "-1/3" else if c=(-2) then "-2/3" else if c=(-3) then "-" else if c=(-4) then "-4/3" else if c=(-6) then "--" else "None"
def name (r : Row) : String := join [r.pdgName,if r.anti=1 && r.id<0 then "~" else "",if chargeInName r then chargeText r.charge else ""]
def particle (r : Row) : USDEMatching.Particle := ⟨name r,r.mass,r.upper,r.lower⟩

def csvLoop : List Char → List Char → List String → Bool → List String
 | [], current,out,_ => out++[String.ofList current.reverse]
 | '"'::'"'::cs,current,out,true => csvLoop cs ('"'::current) out true
 | '"'::cs,current,out,quoted => csvLoop cs current out (!quoted)
 | ','::cs,current,out,false => csvLoop cs [] (out++[String.ofList current.reverse]) false
 | c::cs,current,out,quoted => csvLoop cs (c::current) out quoted
def csvRow (s : String) : List String := csvLoop ((chars s).reverse.dropWhile (fun c => c=='\n' || c=='\r') |>.reverse) [] [] false
def csvRows (s : String) : List (List String) :=
 (Source.lines s).filterMap (fun line => if Carry.hasPrefixChars ['#'] (chars line) || (chars line).all Char.isWhitespace then none else some (csvRow line))
def field (xs : List String) (i : Nat) : String := (xs.drop i).headD ""
def integer (s : String) : Except String Int := match Scalar.signedInteger? s with | some n => .ok n | none => .error (append "invalid integer: " s)
def massValue (s : String) : Except String (Option Scalar) := do
 let value ← Scalar.parseDecimal s
 return if value<0 then none else some value
def row (xs : List String) : Except String Row := do
 let id ← integer (field xs 0)
 let mass ← massValue (field xs 1)
 let upper ← massValue (field xs 2)
 let lower ← massValue (field xs 3)
 let anti ← integer (field xs 11)
 let charge ← integer (field xs 12)
 return ⟨id,mass,upper,lower,field xs 7,anti,charge,field xs 15⟩
def setRow (rows : List Row) (r : Row) : List Row :=
 if rows.any (fun p => decide (p.id=r.id)) then rows.map (fun p => if p.id=r.id then r else p) else rows++[r]
def before (a b : Row) : Bool := decide (a.id.natAbs<b.id.natAbs ∨ (a.id.natAbs=b.id.natAbs ∧ a.id>b.id))
def loadTable (text : String) (previous : List Row := []) : List Row :=
 let rows := ((csvRows text).drop 1).foldl (fun rows fields => match row fields with | .error _ => rows | .ok r => setRow rows r) previous
 USDESweep.stableSort rows before
def loadTables (particles nuclei : String) : List Row := loadTable nuclei (loadTable particles)
def evtgenMap (text : String) : List (String × Int) :=
 ((csvRows text).drop 1).filterMap (fun fields => match integer (field fields 0) with | .error _ => none | .ok id => some (field fields 1,id))
def fromEvtgen (rows : List Row) (mapping : List (String × Int)) (label : String) : Except String (Option Scalar) :=
 match mapping.reverse.find? (fun p => SFT.Host.Text.equal p.1 label) with
 | none => .error (join ["Matching PDGID-str for input ",label," not found !"])
 | some (_,id) => match rows.find? (fun r => decide (r.id=id)) with
  | none => .error (append "Could not find PDGID " (Display.number id))
  | some r => .ok r.mass
def queryNames : List String := ["e-","mu-","tau-","u","c","t","d","s","b","W+","Z0"]
set_option genInjectivity false in
structure Loaded where
 rows : List Row
 queries : USDEPhysics.ParticleQueries
 database : USDEMatching.Database

theorem Loaded.mk.inj {x0 x1 x2 y0 y1 y2} (h : Loaded.mk x0 x1 x2 = Loaded.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Loaded.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Loaded.mk x0 x1 x2 = Loaded.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Loaded.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def fromTexts (particles nuclei names : String) : Loaded :=
 let rows := loadTables particles nuclei
 let mapping := evtgenMap names
 {rows,queries := ⟨true,queryNames.map (fun n => (n,fromEvtgen rows mapping n))⟩,database := USDEMatching.harvestPhysicalDatabase (rows.map particle)}
def load (directory : System.FilePath) : IO Loaded := do
 let particles ← SFT.Host.Utf8Read.readFile (SFT.Host.Utf8Read.pathJoin directory "particle2025.csv")
 let nuclei ← SFT.Host.Utf8Read.readFile (SFT.Host.Utf8Read.pathJoin directory "nuclei2022.csv")
 let names ← SFT.Host.Utf8Read.readFile (SFT.Host.Utf8Read.pathJoin directory "pdgid_to_evtgenname.csv")
 return fromTexts particles nuclei names
end SFT.Applications.Discovery.ParticleData
