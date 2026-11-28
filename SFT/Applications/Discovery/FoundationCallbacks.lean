import SFT.Applications.Discovery.Reports
import SFT.Applications.Discovery.PythonRandom
namespace SFT.Applications.Discovery.FoundationCallbacks
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Explorer
open SFT.Applications.Discovery.Reports

def one : Fraction := fraction 1 1
def half : Fraction := fraction 1 2
def less (a b : Fraction) : Bool := decide (a.numerator*b.denominator<b.numerator*a.denominator)
def le (a b : Fraction) : Bool := decide (a.numerator*b.denominator≤b.numerator*a.denominator)
def takePart (a b : Fraction) : Except String Fraction := if less b a then .ok (subtract a b) else .error "AssertionError"
def fold (x : Fraction) : Fraction := castOut (add x x)
def antipodal (x : Fraction) : Fraction := castOut (add x half)
def separation (a b : Fraction) : Except String Fraction := do
 if equal a b then return one
 let (hi,lo) := if less b a then (a,b) else (b,a)
 let forward ← takePart hi lo
 let backward ← takePart one forward
 return if le forward backward then forward else backward

def unfold (r : Fraction) (k : Nat) : List Bool :=
 ((List.range k).foldl (fun (bits,cur) _ =>
  let d := add cur cur
  if less one d then (bits++[true],subtract d one)
  else if equal d one then (bits++[true],one)
  else (bits++[false],d)) (([],r) : List Bool × Fraction)).1
def reconstruct (bits : List Bool) : Option Fraction :=
 bits.zipIdx.foldl (fun total (bit,i) =>
  if bit then let c := fraction 1 (Int.ofNat (2^(i+1))); some (match total with | none => c | some t => add t c) else total) none

def evenLattice (size : Nat) : List Fraction := (List.range size).map (fun i => fraction (Int.ofNat (i+1)) (Int.ofNat size))
def foldedDistinct (size : Nat) : List Fraction := sortFractions ((evenLattice size).foldl (fun xs p => insert xs (fold p)) [])
def gaps (xs : List Fraction) : Except String (List Fraction) := (xs.zip (xs.drop 1)).mapM (fun (a,b) => takePart b a)
def sepFold (s : Fraction) : Except String Fraction := do
 let d := add s s
 let d ← if less one d then takePart d one else .ok d
 if less half d then takePart one d else .ok d

def sameList (a b : List Fraction) : Bool := decide (a.length=b.length) && (a.zip b).all (fun (x,y) => equal x y)
-- Original loops check the incremented cap only after the next fold.
def periodLoop (start : List Fraction) (cap : Nat) : Nat → List Fraction → Nat → Option Nat
 | 0,_,_ => none
 | fuel+1,current,count =>
  if sameList current start then some count else
   let next := current.map fold
   if count+1>cap then none else periodLoop start cap fuel next (count+1)
def combinedPeriod (parts : List Fraction) (cap : Nat := 1000000) : Option Nat := periodLoop parts cap (cap+2) (parts.map fold) 1
def period (p : Fraction) (cap : Nat := 100000) : Option Nat := combinedPeriod [p] cap

def orbit (p : Fraction) (count : Nat) : List Fraction :=
 ((List.range count).foldl (fun (xs,p) _ => (xs++[p],fold p)) (([],p) : List Fraction × Fraction)).1

def occupancy (points : List Fraction) (regions : Nat) : Except String (List Nat) := do
 if regions=0 then .error "integer modulo by zero" else
  let indices := points.map (fun p => (p.numerator*Int.ofNat regions).tdiv p.denominator % Int.ofNat regions)
  return (List.range regions).map (fun r => (indices.filter (fun i => decide (i=Int.ofNat r))).length)
def densityOccupancy (starts : List Fraction) (folds regions : Nat) : Except String (List Nat) :=
 occupancy ((List.range folds).foldl (fun pts _ => pts.map fold) starts) regions

def nearest (p : Fraction) (others : List Fraction) : Except String (Option (Fraction × Fraction)) :=
 others.foldlM (fun best q => do
  if equal p q then return best
  let gap ← separation p q
  return match best with | none => some (q,gap) | some (_,old) => if less gap old then some (q,gap) else best) none

def aggregateStep (points : List Fraction) (g : Fraction) : Except String (List Fraction) := do
 let folded := points.map fold
 folded.mapM (fun p => do
  match ← nearest p folded with
  | none => return p
  | some (q,gap) =>
   let move := multiply g gap
   let ahead := castOut (add p gap)
   if equal ahead q then return castOut (add p move)
   else return castOut (add p (← takePart one move)))
def occupiedRegions (points : List Fraction) (regions : Nat) : Except String Nat := do
 return ((← occupancy points regions).filter (fun n => decide (n≠0))).length

def separationSequence (a b : Fraction) (steps : Nat) : Except String (List Fraction) := do
 let result ← (List.range steps).foldlM (fun (out,a,b) _ => do
  let gap ← separation a b
  return (out++[gap],fold a,fold b)) (([],a,b) : List Fraction × Fraction × Fraction)
 return result.1

def beatProfile (a b : Fraction) : Except String (Nat × List Fraction × Nat × Nat) := do
 match combinedPeriod [a,b] with
 | none => .error "'NoneType' object cannot be interpreted as an integer"
 | some length =>
  let seq ← separationSequence a b length
  let together := (seq.filter (fun s => le s (fraction 1 4))).length
  let opposed := (seq.filter (fun s => less (fraction 1 4) s)).length
  return (length,seq,together,opposed)
def periodicWithBeat (a b : Fraction) : Except String Bool := do
 match combinedPeriod [a,b] with
 | none => .error "'NoneType' object cannot be interpreted as an integer"
 | some length =>
  let first ← separationSequence a b length
  let twice ← separationSequence a b (length+length)
  return sameList (twice.take length) first && sameList (twice.drop length) first

def superpose (a b : List Nat) : List Nat := (a.zip b).map (fun (x,y) => x+y)
def totalPresence (values : List Nat) : Nat := values.foldl (·+·) 0

def countPositions (k : Nat) : Nat := 2^k
def measureFace (k : Nat) : Fraction := fraction 1 (Int.ofNat (2^k))
def kLeaves : Bool := (List.range 13).all (fun k => decide (countPositions k=2^k))
def kUnfold : Bool := match reconstruct (unfold (fraction 11 16) 4) with | none => false | some r => equal r (fraction 11 16)
def kMeasure : Bool := (List.range 20).all (fun k => equal (multiply (fraction (Int.ofNat (countPositions k)) 1) (measureFace k)) one)
def kMonad : Except String Bool := do
 let values ← [8,16,32,64].mapM (fun size => do
  let gs ← gaps (foldedDistinct size)
  return match gs with | [] => true | first::_ => gs.all (fun x => equal x first))
 return values.all id
def kRepel : Except String Bool := do
 let values ← [fraction 1 1000,fraction 1 100,fraction 1 10].mapM (fun s => do return equal (divide (← sepFold s) s) (fraction 2 1))
 return values.all id
def kViews : Bool :=
 let a := fraction 1 5; let b := fraction 2 5; let c := fraction 4 5
 equal (multiply (divide b a) (divide c b)) (divide c a)
def kThreshold : Except String Bool := do
 let values ← [2,3,4,5].mapM (fun m => do return equal (multiply (fraction m 1) (← takePart one (fraction 1 m))) (← takePart (fraction m 1) one))
 return values.all id
def closedPosition : Bool := le (fold (castOut (fraction 5 7))) one
def closedTuple : Bool := [2,5,8].all (fun p => le (fold (castOut (fraction p 9))) one)
def closedDepth : Bool := decide ((5 : Nat)+1>5)
def closedUnfold : Bool := ((unfold (castOut (fraction 3 8)) 5).drop 1).all (fun b => b || !b)
def kClosure : Bool := closedPosition && closedTuple && closedDepth && closedUnfold

def kReciprocal : Bool := [(2,1),(3,5),(7,4),(1,9),(11,13),(101,100)].all (fun (a,b) => let r := fraction a b; equal (multiply (divide one r) r) one)
def kAntipode : Except String Bool := do
 let values ← [(1,8),(1,3),(5,9),(7,16),(2,7),(13,31)].mapM (fun (a,b) => do let p := fraction a b; return equal (← separation p (antipodal p)) half)
 return values.all id
def kFoldFiber : Bool :=
 let ps := [(1,3),(1,4),(2,5),(7,16),(5,9),(11,13),(1,8),(3,7)].map (fun (a,b) => fraction a b)
 ps.all (fun p => equal (fold p) (fold (antipodal p))) && ps.all (fun p => equal (antipodal (antipodal p)) p)

def eLcm : Bool := [(3,5),(7,5),(7,9),(11,5)].all (fun (a,b) =>
 let x := fraction 1 a; let y := fraction 1 b
 match period x with
 | none => false
 | some p => match period y with
  | none => false
  | some q => match combinedPeriod [x,y] with
   | none => false
   | some joint => decide (joint=p*q/Nat.gcd p q))
def eDyadicCollapse : Except String Bool := do
 let occ ← densityOccupancy (evenLattice 256) 20 8
 return decide (occ.headD 0=256) && !((occ.drop 1).any (fun n => decide (n≠0)))
def eOddSpread : Except String Bool := do
 return (← densityOccupancy (evenLattice 255) 12 8).all (fun n => decide (n≠0))
def eThresholdClustering : Except String Bool := do
 let base := (List.range 20).map (fun i => fraction (Int.ofNat (i+1)) 21)
 let pts ← (List.range 15).foldlM (fun pts _ => aggregateStep pts half) base
 return decide ((← occupiedRegions pts 12)=1)
def eModulationPeriodic : Except String Bool := do
 return (← [(7,5),(9,5),(11,7)].mapM (fun (a,b) => periodicWithBeat (fraction 1 a) (fraction 1 b))).all id
def eModulationProfile : Except String Bool := do
 let (_,_,together,opposed) ← beatProfile (fraction 1 7) (fraction 1 5)
 return decide (together≠0 ∧ opposed≠0)

-- CPython getrandbits(k) and rejection sampling, restricted here to the source's k=5.
partial def randBelow20 (g : PythonRandom.Generator) : IO (Nat × PythonRandom.Generator) := do
 let (word,g) := PythonRandom.nextWord g
 let r := word/134217728
 if r<20 then return (r,g) else randBelow20 g

def conservationTrials : Nat → PythonRandom.Generator → IO (Except String Bool)
 | 0,_ => pure (.ok true)
 | remaining+1,generator => do
  let (a,g) ← randBelow20 generator
  let (b,g) ← randBelow20 g
  let (c,g) ← randBelow20 g
  let (d,g) ← randBelow20 g
  let x := fraction (Int.ofNat (a+1)) (Int.ofNat (b+21))
  let y := fraction (Int.ofNat (c+1)) (Int.ofNat (d+21))
  match occupancy (orbit x 15) 8 with
  | .error e => return .error e
  | .ok first => match occupancy (orbit y 15) 8 with
   | .error e => return .error e
   | .ok second =>
    if totalPresence (superpose first second) != totalPresence first+totalPresence second then return .ok false
    conservationTrials remaining g

def eConservation : IO (Except String Bool) := conservationTrials 120 (PythonRandom.seed 1)

def eInterferenceContrast : Except String Bool := do
 let a ← occupancy (orbit (fraction 1 7) 24) 12
 let b ← occupancy (orbit (fraction 1 5) 24) 12
 let s := superpose a b
 match s with
 | [] => .error "max() arg is an empty sequence"
 | first::rest => return decide (rest.foldl max first > rest.foldl min first)
end SFT.Applications.Discovery.FoundationCallbacks
