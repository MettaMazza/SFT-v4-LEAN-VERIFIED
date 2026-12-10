import SFT.Historical.Generated
open SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier HistoricalDerivation
inductive V where
 | num (n : Nat)
 | part (x : Part)

def decode (lines : List String) : Option (List (Nat × Nat)) := do
 let mut env : List (String × V) := []
 let mut stack : List V := []
 let mut out := []
 let mut active := false
 for line in lines do
   match line.splitOn " ",stack with
   | ["begin"],[] =>
     if active then return ← none
     active := true
     env := [("ONE",.part one)]
   | ["number",n],s => stack := .num (← n.toNat?) :: s
   | ["load",n],s => stack := (← env.lookup n) :: s
   | ["save",n],v::s =>
     env := (n,v)::env
     stack := s
   | ["add"],.num b::.num a::s => stack := .num (a+b)::s
   | ["mul"],.num b::.num a::s => stack := .num (a*b)::s
   | ["call","Fraction","2"],.num q::.num p::s =>
     if h : 0<p then
       if k : p≤q then stack := .part (normalizePart p q h k)::s
       else return ← none
     else return ← none
   | ["call","SmithianValue","1"],.part _::_ => pure ()
   | ["call","verify_value","1"],.part x::s =>
     if (orbit x).isNone then return ← none
     stack := s
   | ["call","fold","1"],.part x::s => stack := .part (foldPart x)::s
   | ["call","take","2"],.part y::.part x::s => stack := .part (← (takePart x y).toOption)::s
   | ["return"],[.part x] =>
     if !active then return ← none
     out := (x.numerator,x.denominator)::out
     stack := []
     active := false
   | _,_ => return ← none
 if active || !stack.isEmpty then return ← none
 return out.reverse

def main (args : List String) : IO Unit := do
 let [path] := args | throw (IO.userError "expected syntax file")
 let some xs := decode (← IO.FS.lines path).toList | throw (IO.userError "invalid generated syntax")
 unless xs == [(1,1),(1,2),(1,3),(2,3),(1,4),(3,10),(3,10),(13,80),(355,452),(11,14),
               (7,9),(18,23),(15,19),(1,20),(1,48),(10,11),(59,128),(17,30),(1,12),(1,42),(1,28),(1, 32), (1, 21), (1, 15), (3, 8), (1, 6), (3, 20), (5, 7), (1, 5), (2, 5), (4, 5), (1, 7), (3, 7), (1, 11), (1, 13), (3, 5), (1, 35), (63, 64), (94, 327), (31, 32), (55, 64), (111, 128), (11887779363, 281474976710656)] do
   throw (IO.userError "generated values differ")
 IO.println s!"{xs.length} generated results verified"
