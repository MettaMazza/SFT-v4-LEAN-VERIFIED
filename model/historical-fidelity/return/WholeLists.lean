import SFT.Historical.Temporal

open Temporal

-- Record the value before the update. A collision at index 49 still
-- invalidates the source comparison even though all samples are present.
def samples (q c₀ m₀ : Nat) (mode : String) : Array Nat × Option Nat := Id.run do
 let mut c := c₀
 let mut m := m₀
 let mut xs := #[]
 for i in [:50] do
  xs := xs.push m
  match evolve q c m mode with
  | none => return (xs,some i)
  | some y => m := y
  c := twice q c
 return (xs,none)

def countWindow (xs : Array Nat) := (xs.extract 25 50).toList.eraseDups.length

def main : IO Unit := do
 for d in [3,5,7,15,31] do
  for (p,b) in [(1,4),(3,8),(5,16),(7,64),(1,6),(3,10),(49,67)] do
   let q := Nat.lcm d b
   let c := q/d
   let m := p*(q/b)
   let (base,stop) := samples q c m "plain"
   unless stop.isNone && base.size == 50 do throw (IO.userError "plain trace")
   for mode in ["take","rotate"] do
    let (xs,collision) := samples q c m mode
    let verdict := match collision with
     | some i => s!"unset FAILED {i}"
     | none => s!"{xs != base} {countWindow xs} none"
    let first := (List.range xs.size).find? (fun i => xs[i]! != base[i]!)
    match first with
    | none => throw (IO.userError "no differing sample in this source case")
    | some i =>
      IO.println s!"{d} {p} {b} {mode} {countWindow base} {verdict} {i} {q} {base[i]!} {xs[i]!}"
