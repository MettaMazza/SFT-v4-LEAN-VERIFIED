import SFT.Host.ListIteration
import SFT.Host.EntryIO
import SFT.Historical.Phase
import Std.Data.HashMap
open SFT.Foundation.ExactOperations HistoricalFidelity HistoricalPhase
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace Temporal
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
private def natListText (xs : List Nat) : String :=
 SFT.Host.Text.join ["[",SFT.Host.Text.intercalate ", " (xs.map Nat.repr),"]"]
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)
theorem forcing :
 takePart one R(1,4) = .ok R(3,4) ∧ takePart one R(1,6) = .ok R(5,6) ∧
 takePart R(1,4) R(1,5) = .ok R(1,20) ∧ foldPart R(1,20) = R(1,10) :=
 ⟨rfl,rfl,rfl,rfl⟩

theorem oddPreimage : foldPart R(2,3) = R(1,3) ∧ foldPart R(1,3) = R(2,3) := ⟨rfl,rfl⟩

theorem rejoin :
 foldPart (rotate R(1,4) R(1,3)) = R(1,6) ∧
 foldPart (rotate R(1,6) R(2,3)) = R(2,3) ∧
 foldPart (rotate R(2,3) R(1,3)) = one ∧ walk 3 R(1,4) = one :=
 ⟨rfl,rfl,rfl,rfl⟩

-- Integer ranks in (0,q] preserve exact rational equality on the common grid.
def wrap (q x : Nat) := if x>q then x-q else x
def twice (q x : Nat) := wrap q (x+x)
def bfs (q : Nat) (seeds : List Nat) (depth : Nat) (rot : Bool) : Array (Option Nat) := Id.run do
 let mut ds := Array.replicate (q+1) none
 for x in seeds do ds := ds.set! x (some 0)
 for k in List.range (depth) do
  let old := (List.range (q+1)).filter fun x => ds[x]!.isSome
  for x in old do
   let t := twice q x
   if ds[t]!.isNone then ds := ds.set! t (some (k+1))
   for y in old do
    if x>y && ds[x-y]!.isNone then ds := ds.set! (x-y) (some (k+1))
    if rot then
     let r := wrap q (x+y)
     if ds[r]!.isNone then ds := ds.set! r (some (k+1))
 return ds

def grid (d p b depth : Nat) (rot : Bool) : IO Unit := do
 let q := Nat.lcm d b
 let m := p*(q/b)
 let ds := bfs q [q/d,m,q] depth rot
 let baseline := bfs q [m,q] depth rot
 let mut x := m
 let mut depths := []
 let mut alone := 0
 for _ in List.range (20) do
  x := twice q x
  depths := ds[x]! :: depths
  if baseline[x]!.isSome then alone := alone+1
 let mut past := 0
 -- All depth-k preimages have ranks (m+j*q)/2^k on this grid.
 for k in List.range' (1) ((6)-(1)) do
  for j in List.range (2^k) do
   let n := m+j*q
   if n%(2^k)==0 && ds[n/(2^k)]!.isSome then past := past+1
 let count := (ds.filter Option.isSome).size
 SFT.Host.EntryIO.println s!"grid {d} {p} {b} {rot} {depth} {q} {count} {alone} {past} {natListText (depths.reverse.map (fun t => t.getD 999))}"
 unless depths.all Option.isSome do throw (IO.userError "missing future")
 if b%2==0 && past != 0 then throw (IO.userError "unexpected past")

def evolve (q c m : Nat) (mode : String) : Option Nat :=
 if mode=="take" then
  if c==m then none else some (twice q (max c m-min c m))
 else if mode=="rotate" then some (twice q (wrap q (c+m)))
 else some (twice q m)

-- Return the observed last-window count and independently detect the full pair cycle.
def trajectory (q a b : Nat) (mode : String) : String := Id.run do
 let mut c := a
 let mut m := b
 let mut seen : List ((Nat × Nat) × Nat) := []
 let mut values : Array Nat := #[]
 let mut period := 0
 let mut start := 0
 let mut stop := "none"
 for t in List.range (q*q+51) do
  if period==0 then
   match seen.lookup (c,m) with
   | some j => period := t-j; start := j
   | none => seen := ((c,m),t)::seen
  if t>=50 && period>0 then break
  values := values.push m
  match evolve q c m mode with
  | none => stop := toString t; break
  | some y => m := y
  c := twice q c
 let window := if stop != "none" && values.size<=50 then "FAILED" else
   toString (values.extract 25 50).toList.eraseDups.length
 let orbit := values.extract start (start+period)
 let mut least := 0
 for k in List.range' (1) ((period+1)-(1)) do
  if period%k==0 && (List.range period).all (fun i => orbit[i]! == orbit[(i+k)%period]!) then
   least := k
   break
 return s!"{window} {start} {period} {least} {orbit.toList.eraseDups.length} {stop} {SFT.Host.Utf8Append.append "#" (natListText (values.extract 0 11).toList)}"

def runTests : IO Unit := do
 for (q,c,m,target,expected) in [(12,4,3,9,1),(42,6,7,35,1),(20,4,5,2,2),(120,8,15,8,0)] do
  let ds := bfs q [c,m,q] 8 false
  let alone := bfs q [m,q] 8 false
  unless ds[target]! == some expected do throw (IO.userError "forcing depth")
  SFT.Host.EntryIO.println s!"forcing {q} {target} {expected} withoutC={alone[target]!}"
 for d in [3,5,7,15] do
  for (p,b) in [(3,8),(5,16),(1,6),(3,10)] do grid d p b 6 false
 for d in [3,7,5,31] do
  for (p,b) in [(3,8),(1,6),(3,10)] do grid d p b 6 true
 grid 7 3 8 8 true
 grid 7 3 31 8 true
 for d in [3,5,7,15,31] do
  for (p,b) in [(1,4),(3,8),(5,16),(7,64),(1,6),(3,10),(49,67)] do
   let q := Nat.lcm d b
   for mode in ["plain","take","rotate"] do
    SFT.Host.EntryIO.println s!"trajectory {d} {p} {b} {q} {mode} {trajectory q (q/d) (p*(q/b)) mode}"
 SFT.Host.EntryIO.println s!"steering {trajectory 217 31 21 "rotate"}"
end Temporal
def Temporal.runArchivedTests := Temporal.runTests

namespace Temporal
-- A grid with even size and odd initial rank cannot contain any positive-depth
-- predecessor. This includes each reduced even-denominator input when the
-- extra denominator factor introduced by the other seed is odd.
theorem wrappedEven (q x : Nat) (even : q%2=0) : twice q x % 2 = 0 := by
 have twiceEven (m : Nat) : (2*m)%2=0 :=
   SFT.Mathematics.OrbitBinaryDepth.positiveRemainingDepthEven m 0
 have hq := SFT.Foundation.FractionReduction.remainderQuotient q 2 (by decide)
 rw [even,Nat.zero_add] at hq
 unfold twice wrap
 split
 · have e : x+x-q=2*(x-q/2) := by
     rw [← SFT.Foundation.FractionReduction.mulSubtract,hq,
       SFT.Foundation.FoldCastLaws.twoTimes]
   rw [e]
   exact twiceEven _
 · rw [← SFT.Foundation.FoldCastLaws.twoTimes]
   exact twiceEven _

def future (q x : Nat) : Nat → Nat
 | 0 => x
 | n+1 => twice q (future q x n)
theorem pastBarrier (q target x n : Nat) (even : q%2=0) (odd : target%2=1) :
 future q x (n+1) ≠ target := by
 intro h
 have t := wrappedEven q (future q x n) even
 rw [← h,future] at odd
 rw [t] at odd
 cases odd

def steering : Nat → Nat × Nat
 | 0 => (31,21)
 | n+1 =>
   let (c,m) := steering n
   (twice 217 c,twice 217 (wrap 217 (c+m)))
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
theorem steeringReturn : steering 105 = steering 0 := rfl
theorem steeringCount :
 ((List.range 105).map (fun i => (steering i).2)).eraseDups.length = 35 := by decide
theorem steeringForAll (n : Nat) : steering (105+n) = steering n := by
 induction n with
 | zero => exact steeringReturn
 | succ n ih =>
   rw [Nat.add_succ,steering,ih]
   rfl
end Temporal
