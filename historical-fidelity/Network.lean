import Phase
open HistoricalPhase SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
local instance : Inhabited Part := ⟨one⟩
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)
def showP (x : Part) := s!"{x.numerator}/{x.denominator}"
def phasesOf (a b : Part) (n : Nat) : IO (List String) := do
 let mut x := a
 let mut y := b
 let mut values := []
 for _ in [:n] do
  values := showP (← IO.ofExcept (phase x y)) :: values
  x := foldPart x
  y := foldPart y
 return values.reverse

def bandwidthTest (a b : Nat) : IO Unit := do
 let mut results := []
 for i in [1:a] do
  if 2*i >= a then continue
  let signal ← IO.ofExcept (takePart R(1,2) (← IO.ofExcept (fromPair i a)))
  for j in [1:b+1] do
   match takePart (← IO.ofExcept (fromPair j b)) signal with
   | .ok x => results := showP x :: results; break
   | .error _ => continue
 IO.println s!"first admissible receiver {a},{b} inputs={results.length} distinct={results.eraseDups.length} outputs={results.reverse}"

def matrix (xs : Array Part) := xs.map fun x => xs.map fun y => Nat.gcd x.denominator y.denominator
def advanceN (x : Part) (n : Nat) := (List.range n).foldl (fun y _ => foldPart y) x

def main : IO Unit := do
 for (a,b) in [(3,7),(7,7),(3,3),(15,21),(21,35)] do bandwidthTest a b
 let v ← phasesOf R(1,7) R(1,31) 20
 unless v.eraseDups.length==15 do throw (IO.userError "phase census")
 IO.println s!"coprime phase sequence {v}"
 for (a,b) in [(R(1,3),R(2,3)),(R(1,7),R(2,7)),(R(1,15),R(1,21))] do
  IO.println s!"shared {showP a} {showP b} {← phasesOf a b 10}"
 let mut xs := #[R(1,7),R(1,5),R(1,11),R(1,13),R(1,17),R(1,19)]
 IO.println s!"initial phases {← phasesOf xs[0]! xs[1]! 15}"
 IO.println s!"initial matrix {matrix xs}"
 for (i,j) in [(0,1),(1,2),(1,3),(1,4),(5,4)] do
  let a := xs[i]!
  let b := xs[j]!
  xs := (xs.set! i (rotate a b)).set! j (rotate b a)
  IO.println s!"contact {i},{j} states={xs.map showP} matrix={matrix xs}"
  unless Nat.gcd xs[0]!.denominator xs[1]!.denominator == 35 do throw (IO.userError "lost 35")
  if (i,j)==(0,1) then
   let aligned ← phasesOf xs[0]! xs[1]! 20
   unless aligned.eraseDups==["1/1"] do throw (IO.userError "alignment")
   for n in [100,1000] do
    let u := advanceN xs[0]! n
    let v' := advanceN xs[1]! n
    unless Nat.gcd u.denominator v'.denominator==35 do throw (IO.userError "lifecycle")
    IO.println s!"after {n} steps {showP u} {showP v'}"
   IO.println s!"third party {← phasesOf xs[0]! xs[2]! 15}"
   let mut start := xs[0]!
   for _ in [:12] do
    IO.println s!"phase offset {showP start} {← phasesOf start xs[1]! 6}"
    start := foldPart start
  if (i,j)==(1,4) then IO.println s!"later phases {← phasesOf xs[0]! xs[1]! 12}"
 let a := advanceN xs[0]! 10000
 let b := advanceN xs[1]! 10000
 unless Nat.gcd a.denominator b.denominator == 35 do throw (IO.userError "stress")
 IO.println s!"after 10000 independent folds {showP a} {showP b} shared=35"
