import Std
def inside (x l h : Rat) : Bool := decide (l ≤ x ∧ x ≤ h)
def main (args : List String) : IO Unit := do
 let rows ← IO.FS.lines args.head!
 unless rows.size == 32 do throw (IO.userError "chronometer count")
 for matter in ([1/3,5/16] : List Rat) do
   let mut one := 0
   let mut two := 0
   for row in rows do
     let some [a,b,c,d,e,f] := (row.splitOn " ").mapM String.toNat? | throw (IO.userError "row")
     let z := (a:Rat)/b
     let y := (c:Rat)/d
     let u := (e:Rat)/f
     let e2 := (1-matter)+matter*(1+z)^3
     let overlaps := fun (n : Rat) => decide ((max 0 (y-n*u))^2 ≤ (6808/100)^2*e2 && (6724/100)^2*e2 ≤ (y+n*u)^2)
     if overlaps 1 then one := one+1
     if overlaps 2 then two := two+1
   IO.println s!"matter {matter}, fixed H0 interval, H(z) interval overlaps at one width {one}/32 and two widths {two}/32, Planck share {inside matter (3055/10000) (3167/10000)}"
 let onset : Rat := 22/5
 for (name,l,h) in [("old one width",170,190),("old two widths",160,200),("new quoted interval",155,176)] do
   IO.println s!"onset {name} {inside onset (((l:Nat)/100 : Rat)^3) (((h:Nat)/100 : Rat)^3)}"
 let bounds : List (Rat × Rat) := [(70219/100,84833/100),(6339/5,6843/5),(8077/5,8811/5),(1830,2104),(2215,2445)]
 for i in [:5] do
   let (l,h) := bounds[i]!
   let test := fun x => inside x ((l/1000)^2) ((h/1000)^2)
   let n : Rat := i
   IO.println s!"spin {i+1} V2 ground index zero {test (59/100+11*n/10)} V3 physical spin {test ((6*(n+1)-3)/5)}"
 let p : Rat := 1836325448812518/10^12
 let c : Rat := 1836152673426/10^9
 IO.println s!"M32 fractional deviation in millionths, truncated {((p-c)*1000000/c).floor}, within one quoted uncertainty {inside p (c-32/10^9) (c+32/10^9)}"
