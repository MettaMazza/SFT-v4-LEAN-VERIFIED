import Std
def abs (x : Rat) := max x (-x)
def hit (x a b : Rat) := decide (a ≤ x ∧ x ≤ b)
def dec (x : Rat) := toString (x.num*1000000/x.den)
def main (args : List String) : IO Unit := do
 let lines ← IO.FS.lines args.head!
 unless lines.size == 32 do throw (IO.userError "expected 32 chronometers")
 let mut lower : Rat := 0
 let mut upper : Rat := 0
 let mut outside := 0
 for line in lines do
   let some [p,q,r,s,t,u] := (line.splitOn " ").mapM String.toNat? | throw (IO.userError "row")
   let z : Rat := (p:Rat)/q
   let obs : Rat := (r:Rat)/s
   let err : Rat := (t:Rat)/u
   let e := (11+5*(1+z)^3)/16
   let v := err^2+e*(42/100)^2
   let mut a : Rat := 0
   let mut b : Rat := 4
   for j in [:75] do
     let m := (a+b)/2
     if m^2 ≤ e then a := m else b := m
     if j == 4 then
       let l := a*6766/100
       let h := b*6766/100
       let far := max (abs (obs-l)) (abs (obs-h))
       let near := max 0 (max (l-obs) (obs-h))
       lower := lower+near^2/v
       upper := upper+far^2/v
   unless a^2 ≤ e && e ≤ b^2 do throw (IO.userError "bracket")
   let l := a*6766/100
   let h := b*6766/100
   let near := max 0 (max (l-obs) (obs-h))
   let far := max (abs (obs-l)) (abs (obs-h))
   IO.println s!"z={z} observed={obs} width={err} squared residual in [{near^2/v},{far^2/v}]"
   if (max 0 (max (l-obs) (obs-h)))^2 > v then outside := outside+1
   else unless (max (abs (obs-l)) (abs (obs-h)))^2 ≤ v do throw (IO.userError "ambiguous")
 IO.println s!"cosmic mean bounds, millionths truncated {dec (lower/32)} {dec (upper/32)}, individual squared residual above one {outside}/32"
 IO.println s!"APV {hit (25/106) (2331/10000) (2367/10000)}, NuTeV on-shell {hit (1930922298157999/8642477221479757) (2261/10000) (2293/10000)}"
 IO.println s!"helium quarter {hit (1/4) (489/2000) (2471/10000)}, isotope {hit (59/240) (489/2000) (2471/10000)}"
 let data : List (Rat × Rat × Rat × Rat × Rat) :=
   [(77526/100,23/100,1474/10,8/10,3/5),(13182/10,6/10,107,5,9/5),
    (16888/10,21/10,161,10,3),(1967,16,324,18,21/5),(2330,35,400,100,27/5)]
 for (m,s,w,u,x) in data do
   let h := (w-u)/2
   IO.println s!"Regge {x} resonance support {hit x (((m+s-h)/1000)^2) (((m-s+h)/1000)^2)} mass uncertainty only {hit x (((m-s)/1000)^2) (((m+s)/1000)^2)}"
