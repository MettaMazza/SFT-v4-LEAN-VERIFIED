import Std.Data.HashMap

-- Independent rational search. Freeze each layer and visit Fold, strict Take,
-- then Rotate. Ties retain one shortest tree in deterministic seed order.
namespace AccessPaths

def cast (x : Rat) := if x>1 then x-1 else x
def fold (x : Rat) := cast (x+x)
def key (x : Rat) := (x.num,x.den)
def showQ (x : Rat) := s!"{x.num}/{x.den}"

structure Tree where
 depth : Nat
 expr : String

structure Search where
 values : Array Rat := #[]
 proofs : Std.HashMap (Int × Nat) Tree := {}

def add (s : Search) (x : Rat) (depth : Nat) (expr : String) : Search :=
 if s.proofs.contains (key x) then s
 else ⟨s.values.push x,s.proofs.insert (key x) ⟨depth,expr⟩⟩

def search (seeds : List Rat) (limit : Nat) (rot : Bool) : IO Search := do
 let mut s : Search := {}
 for x in seeds do s := add s x 0 (showQ x)
 for depth in [1:limit+1] do
  let old := s
  for x in old.values do
   let some a := old.proofs[key x]? | throw (IO.userError "missing operand")
   s := add s (fold x) depth s!"Fold({a.expr})"
  for op in (if rot then ["Take","Rotate"] else ["Take"]) do
   for x in old.values do
    for y in old.values do
     if op=="Take" && x<=y then continue
     let z := if op=="Take" then x-y else cast (x+y)
     if s.proofs.contains (key z) then continue
     let some a := old.proofs[key x]? | throw (IO.userError "missing left operand")
     let some b := old.proofs[key y]? | throw (IO.userError "missing right operand")
     unless max a.depth b.depth + 1 == depth do throw (IO.userError "layer mismatch")
     s := add s z depth s!"{op}({a.expr},{b.expr})"
  if old.values.size == s.values.size then break
 return s

def scan (d p b limit : Nat) (rot : Bool) : IO Unit := do
 let c := 1 / (d : Rat)
 let m := (p : Rat) / (b : Rat)
 let s ← search [c,m,1] limit rot
 let base ← search [m,1] limit rot
 IO.println s!"grid {d} {p} {b} {rot} {limit} {s.values.size} {base.values.size}"
 let mut target := m
 for t in [1:21] do
  target := fold target
  let some a := s.proofs[key target]? | throw (IO.userError "missing target")
  let some u := base.proofs[key target]? | throw (IO.userError "missing control target")
  IO.println s!"future {t} {showQ target} {a.depth} {u.depth} {a.expr} {u.expr}"
 let mut layer := #[m]
 for k in [1:6] do
  let mut next : Array Rat := #[]
  for x in layer do
   for y in [x/2,(x+1)/2] do
    unless fold y == x do throw (IO.userError "wrong predecessor")
    next := next.push y
    if let some a := s.proofs[key y]? then
     IO.println s!"past {k} {showQ y} {a.depth} {a.expr}"
  layer := next
  unless layer.size == 2^k do throw (IO.userError "incomplete predecessor layer")
 IO.println "end"

end AccessPaths

def main : IO Unit := do
 for d in [3,5,7,15] do
  for (p,b) in [(3,8),(5,16),(1,6),(3,10)] do AccessPaths.scan d p b 6 false
 for d in [3,7,5,31] do
  for (p,b) in [(3,8),(1,6),(3,10)] do AccessPaths.scan d p b 6 true
 AccessPaths.scan 7 3 8 8 true
 AccessPaths.scan 7 3 31 8 true
