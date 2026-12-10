import Std.Data.HashSet
import SFT.Biology.SomaticGermlineOrbit
open SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

def oddCore (q : Nat) : Nat := Id.run do
 let mut d := q
 for _ in [:q] do
  if d%2=1 then break
  d := d/2
 return d

def trial (p q steps : Nat) : IO (Nat × Nat) := do
 if hp : 0<p then
  if hq : p≤q then
   let start := normalizePart p q hp hq
   let d := oddCore start.denominator
   let mut x := start
   let mut rank := p
   for k in [:steps] do
    x := foldPart x
    let r := (rank+rank)%q
    rank := if r=0 then q else r
    unless x.numerator*q = rank*x.denominator && oddCore x.denominator = d do
     throw (IO.userError s!"failure {p}/{q} at {k+1}")
   return (start.numerator,start.denominator)
 throw (IO.userError "invalid input")

def periodCheck (d : Nat) : IO Unit := do
 if h : 0<d then
  let start := normalizePart 1 d (by decide) h
  let mut x := start
  for k in [1:1001] do
   x := foldPart x
   let returned := x.numerator == 1 && x.denominator == d
   unless returned == (2^k % d == 1%d) do throw (IO.userError "order mismatch")
   if returned then
    IO.println s!"d={d} first return={k}"
    return
 throw (IO.userError "no return")

def main : IO Unit := do
 let mut seen : Std.HashSet (Nat × Nat) := {}
 let mut count := 0
 for q in [1:101] do
  for p in [1:q+1] do
   seen := seen.insert (← trial p q 30)
   count := count+1
 unless count == 5050 && seen.size == 3044 do throw (IO.userError "census mismatch")
 IO.println s!"{count} input pairs, {seen.size} reduced states, {count*30} transitions passed"
 for (p,q) in [(1,3),(1,5),(3,20),(13,80),(7,24),(1,7),(5,56),(1,15),(11,120),(1,2),(3,8),(1,1)] do
  discard (trial p q 50)
  IO.println s!"target {p}/{q} passed 50 steps"
 for (p,q) in [(1,1024),(1,1023),(1,4095),(512,1023)] do
  discard (trial p q 100)
  IO.println s!"deep {p}/{q} passed 100 steps"
 for d in [1,3,5,7,9,11,13,15,17,19,21,31] do periodCheck d
