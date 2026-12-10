import SFT.Biology.SomaticGermlineOrbit
open SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

def checkCycle (p q : Nat) (million : Bool) : IO Unit := do
 if hp : 0<p then
  if hq : p≤q then
   let start := normalizePart p q hp hq
   let mut x := start
   let mut ranks : Array Nat := #[]
   let mut total := 0
   for _ in [:q] do
    unless x.denominator == q do throw (IO.userError "unexpected reduction")
    ranks := ranks.push x.numerator
    total := total + x.numerator
    x := foldPart x
    if x.numerator == p && x.denominator == q then break
   unless x.numerator == p && x.denominator == q do throw (IO.userError "no return")
   let n := if million then 1000000 else 5*ranks.size
   let mut sum := 0
   for i in [:n] do
    x := foldPart x
    unless x.denominator == q && x.numerator == ranks[(i+1)%ranks.size]! do
     throw (IO.userError s!"drift at {i+1}")
    sum := sum+x.numerator
    if (i+1)%ranks.size == 0 then
     unless sum == total do throw (IO.userError "cycle sum changed")
     sum := 0
   IO.println s!"{p}/{q} ranks={ranks} sum={total}/{q} mean={total}/{q*ranks.size} steps={n} drift=0"
   return
 throw (IO.userError "invalid start")

def dyadic (p depth : Nat) : IO Unit := do
 if hp : 0<p then
  if h : p≤2^depth then
   let mut x := normalizePart p (2^depth) hp h
   for _ in [:depth] do
    if x.denominator == 1 then throw (IO.userError "early ONE")
    x := foldPart x
   unless x.denominator == 1 && (foldPart x).denominator == 1 do throw (IO.userError "missing ONE")
   IO.println s!"{p}/{2^depth} first ONE at {depth}"
   return
 throw (IO.userError "invalid control")

def main : IO Unit := do
 for (p,k) in [(1,1),(1,2),(1,3),(1,4),(3,4),(5,5)] do dyadic p k
 for (p,q) in [(4,9),(1,13),(1,15),(5,11),(6,13),(7,15)] do checkCycle p q false
 for (p,q) in [(1,3),(2,5),(3,7),(1,11)] do checkCycle p q true
