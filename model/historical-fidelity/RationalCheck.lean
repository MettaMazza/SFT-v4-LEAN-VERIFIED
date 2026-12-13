import Std.Data.HashMap
-- An independent rational trajectory check. No common-grid encoding.
def castOne (x : Rat) := if x>1 then x-1 else x
def double (x : Rat) := castOne (x+x)
def key (c m : Rat) := (c.num,c.den,m.num,m.den)
def check (d p q : Nat) (take : Bool) : IO Unit := do
 let mut c : Rat := 1 / (d : Rat)
 let mut m : Rat := (p : Rat) / (q : Rat)
 let mut seen := ({} : Std.HashMap (Int × Nat × Int × Nat) Nat)
 let mut values : Array Rat := #[]
 let mode := if take then "take" else "rotate"
 let mut t := 0
 repeat
  if let some start := seen[key c m]? then
   let cycle := values.extract start t
   -- Test every possible positive shift, without relying on a divisor filter.
   for k in [1:cycle.size+1] do
    let mut matchesAll := true
    for i in [:cycle.size] do
     if cycle[i]! != cycle[(i+k)%cycle.size]! then
      matchesAll := false
      break
    if matchesAll then
     IO.println s!"{d} {p} {q} {mode} {start} {cycle.size} {k} none"
     return
   throw (IO.userError "no cyclic shift")
  seen := seen.insert (key c m) t
  values := values.push m
  if take && c==m then
   IO.println s!"{d} {p} {q} {mode} none none none {t}"
   return
  let intermediate := if take then (if c>m then c-m else m-c) else castOne (c+m)
  m := double intermediate
  c := double c
  t := t+1

def main : IO Unit := do
 for d in [3,5,7,15,31] do
  for (p,b) in [(1,4),(3,8),(5,16),(7,64),(1,6),(3,10),(49,67)] do
   check d p b true
   check d p b false
 check 7 3 31 false
