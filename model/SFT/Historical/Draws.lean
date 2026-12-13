import SFT.Host.ListIteration
import SFT.Historical.Market
import SFT.Historical.DrawData
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
namespace HistoricalDraws
open HistoricalMarket

def tickets : List (List Nat × Nat) :=
 [([13,28,42,45,49,52],37),([5,10,33,57,58,59],22),([14,20,40,51,55,59],29),
  ([1,2,28,38,48,53],29),([1,10,21,28,29,48],49)]
def actual := [8,10,26,30,35,42]
def prior := [7,10,20,55,57,59]
def hits (a b : List Nat) := a.filter b.contains
def dist (a b : Nat) := a-b+(b-a)
def near (a b : List Nat) := a.flatMap fun x => b.filterMap fun y =>
 if dist x y == 1 || dist x y == 2 then some (x,y) else none
def chooseN (n : Nat) : Nat → Nat
 | 0 => 1
 | k+1 => chooseN n k * (n-k) / (k+1)
def space := chooseN 59 6
def ways (k : Nat) := chooseN 6 k * chooseN 53 (6-k)

theorem outcomes :
 tickets.map (fun t => hits t.1 actual) = [[42],[10],[],[],[10]] ∧
 tickets.any (fun t => t.2 == 50) = false := ⟨rfl,rfl⟩
theorem baseline : ((List.range 7).map ways).sum = space := rfl
theorem expectation :
 ((List.range 7).map (fun k => k*ways k)).sum*59 = space*36 ∧ 3*59 < 5*36 := by
 exact ⟨rfl, by decide⟩

def rank (xs : List Nat) : Nat := Id.run do
 let mut prev := 0
 let mut k := 5
 let mut r := 0
 for b in xs do
   for j in List.range' (prev+1) ((b)-(prev+1)) do r := r+chooseN (59-j) k
   prev := b
   k := k-1
 return r

def unrank (r : Nat) : Option (List Nat) := Id.run do
 if r≥space then return none
 let mut left := r
 let mut out := []
 let mut k := 5
 for j in List.range' (1) ((60)-(1)) do
   let c := chooseN (59-j) k
   if left<c then
     out := j::out
     if k==0 then return some out.reverse
     k := k-1
   else left := left-c
 return none

def best (scores : List (Nat × Nat)) :=
 scores.foldl (fun a b => if b.2>a.2 then b else a) (0,0)
def depths (n : Nat) := (List.range n).map Nat.succ
def reverseBalls := best ((depths 200).map fun d =>
 (d,(hits (prior.map (advance 59 d)) actual).length))
def reverseRank :=
 (depths 200).foldl (fun a d =>
   let diff := dist (advance space d (rank prior+1)-1) (rank actual)
   if diff<a.2 then (d,diff) else a) (0,space)

abbrev Draw := List Nat
def adjacent (xs : List Draw) := xs.zip xs.tail
-- The matrix counts each of the 36 ordered pairs per transition exactly once.
def matrix (xs : List Draw) : Array Nat := Id.run do
 let mut counts := Array.replicate 3600 0
 for (a,b) in adjacent xs do
   for x in a do
     for y in b do counts := counts.modify (60*x+y) Nat.succ
 return counts

def sweep (counts : Array Nat) (q limit : Nat) (encode : Nat → Nat) (wrap : Bool) :
 List (Nat × Nat) := Id.run do
 let mut states := ((depths 59).map encode).toArray
 let mut scores := []
 for d in List.range' (1) ((limit+1)-(1)) do
   let mut score := 0
   for i in List.range (59) do
     let z := step q states[i]!
     states := states.set! i z
     let y := if wrap then residue 59 z else z
     if y≤59 then score := score+counts[60*(i+1)+y]!
   scores := (d,score)::scores
 return scores.reverse

def denominators (m : Array Nat) :=
 orderByScore (((List.range 442).map fun i =>
   let q := i+59
   (q,best (sweep m q 100 id true))).filter (fun t => t.2.2>0))
     (fun a b => a.2.2 ≥ b.2.2)

def encodings : List (Nat × (Nat → Nat)) :=
 [(59,id),(59,fun b => 60-b),(60,id),(58,fun b => max (b-1) 1),
  (118,id),(118,fun b => 2*b-1),(118,id),(61,id),(53,residue 53),
  (67,id),(71,id),(83,id),(97,id),(127,id),(131,id)]

def positional (xs : List Draw) (d : Nat) :=
 ((adjacent xs).map fun (a,b) =>
   ((a.zip b).filter fun (x,y) => advance 59 d x == y).length).sum

def unordered (xs : List Draw) (d : Nat) :=
 ((adjacent xs).map fun (a,b) => (hits (a.map (advance 59 d)) b).length).sum

def sums (xs : List Draw) (d : Nat) :=
 ((adjacent xs).filter fun (a,b) => advance 354 d a.sum == b.sum).length

def composite (xs : List Draw) (d : Nat) : Option Nat := do
 let mut n := 0
 for (a,b) in adjacent xs do
   let r := advance space d (rank a+1)-1
   let predicted ← unrank r
   guard (rank predicted == r)
   n := n+(hits predicted b).length
 return n
end HistoricalDraws

namespace HistoricalDraws
open HistoricalMarket
def mock : List Draw := [prior,[4,17,18,20,23,56],[33,36,38,46,47,50],[4,5,6,7,11,33]]

def positive (xs : List Draw) (bound : Nat) :=
 let total := (xs.drop 1).length*6
 let counts := ((List.range (bound-1)).map fun i =>
   let q := i+2
   let score := ((adjacent xs).map fun (a,b) =>
     (a.filter fun x => b.any (fun y => residue q y == step q (residue q x))).length).sum
   (q,score))
 orderByScore (counts.filter (fun t => total>0 && 2*t.2≥total)) (fun a b => a.2≥b.2)

def intersect (qs : List Nat) (x : Nat) :=
 if qs.isEmpty then [] else (depths 59).filter fun y =>
   qs.all fun q => residue q y == step q (residue q x)

def channelBest (xs : List Draw) (qs : List Nat) : Nat × Nat × Nat := Id.run do
 let odd := qs.filter (fun q => q%2==1)
 let nonDyadic := qs.filter (fun q => q != 0 && q != 2^q.log2)
 let ds := if !odd.isEmpty then odd else if !nonDyadic.isEmpty then nonDyadic else qs
 let mut winner : Nat × Nat × Nat := (ds.headD 2,1,0)
 for q in ds do
   for d in List.range' (1) ((min q 100)-(1)) do
     let n := ((adjacent xs).map fun (a,b) =>
       (a.filter fun x => b.contains (advance q d (residue q x))).length).sum
     if n>winner.2.2 then winner := (q,d,n)
 return winner

def channel (q d x : Nat) := residue 59 (advance q d (residue q x))

-- The predictor reverses its newest-first input for scoring. The actual
-- June 6 draw is held out of both prediction runs.
def predict (xs : List Draw) (bonus : Nat) : Option (Nat × Nat × Draw × Nat) := do
 let last ← xs.head?
 let mut winner := (1,0)
 for d in List.range' (1) ((101)-(1)) do
   let n ← composite xs.reverse d
   if n>winner.2 then winner := (d,n)
 let balls ← unrank (advance space winner.1 (rank last+1)-1)
 return (winner.1,winner.2,balls,advance 59 winner.1 bonus)

def firstRepeat (q p limit : Nat) : Option (Nat × Nat) := Id.run do
 let mut seen : List (Nat × Nat) := []
 let mut x := p
 for i in List.range (limit+1) do
   if let some k := seen.lookup x then return some (k,i-k)
   seen := (x,i)::seen
   x := step q x
 return none
end HistoricalDraws

namespace HistoricalDraws
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
-- Validate the large composite orbit using reduced project Parts. This
-- index avoids a quadratic scan of the 36,540 distinct states.
def indexedOrbit (x : Part) (limit : Nat) : Option (Nat × Nat) := Id.run do
 let mut seen : List ((Nat × Nat) × Nat) := []
 let mut y := x
 for i in List.range (limit+1) do
   let key := (y.numerator,y.denominator)
   if let some k := seen.lookup key then return some (k,i-k)
   seen := (key,i)::seen
   y := foldPart y
 return none
end HistoricalDraws
