import SFT.Historical.Bidirectional
namespace HistoricalRelations
open SFT.Foundation.ExactPartCarrier
abbrev Row := Array Int
abbrev Vec := Array Float

def asFloat (n : Int) : Float := if n<0 then -n.natAbs.toFloat else n.natAbs.toFloat

def nearest (v : Float) : Int :=
 let n := v.abs.floor.toUInt64.toNat
 let r := v.abs-n.toFloat
 let k := if r>0.5 || (r==0.5 && n%2==1) then n+1 else n
 if v<0 then -(Int.ofNat k) else Int.ofNat k

def dot (a b : Vec) := (a.zip b).foldl (fun s t => s+t.1*t.2) (0 : Float)

def gram (rows : Array Vec) : Array Vec × Array Vec := Id.run do
 let mut u : Array Vec := #[]
 let mut mu : Array Vec := #[]
 for v in rows do
   let mut w := v
   let mut coeff := #[]
   for t in u do
     let norm := dot t t
     let c := if norm>1e-12 then dot v t / norm else 0
     coeff := coeff.push c
     w := (w.zip t).map fun (x,y) => x-c*y
   u := u.push w
   mu := mu.push coeff
 return (u,mu)

-- Keep the original binary64 workspace separate from the integer basis.
-- A numerical candidate is always rechecked using exact cross products.
def reduceBasis (basis : Array Row) (limit := 100000) : Option (Array Row) := Id.run do
 let mut a := basis
 let mut b := a.map (fun row => row.map asFloat)
 let mut g := gram b
 let mut k := 1
 for _ in [:limit] do
   if k≥a.size then return some a
   for offset in [:k] do
     let j := k-1-offset
     let c := g.2[k]![j]!
     if c.abs>0.5 then
       let r := nearest c
       a := a.set! k ((a[k]!.zip a[j]!).map fun (x,y) => x-r*y)
       b := b.set! k ((b[k]!.zip b[j]!).map fun (x,y) => x-asFloat r*y)
       g := gram b
   let c := g.2[k]![k-1]!
   if dot g.1[k]! g.1[k]! ≥ (0.75-c*c)*dot g.1[k-1]! g.1[k-1]! then
     k := k+1
   else
     a := (a.set! k a[k-1]!).set! (k-1) a[k]!
     b := (b.set! k b[k-1]!).set! (k-1) b[k]!
     g := gram b
     k := max 1 (k-1)
 return none

def exactRelation (xs : Array Part) (cs : Row) (constant : Int) : Bool := Id.run do
 if xs.size != cs.size || cs.all (· == 0) then return false
 let mut n : Int := 0
 let mut d : Int := 1
 for (x,c) in xs.zip cs do
   n := n*x.denominator + d*c*x.numerator
   d := d*x.denominator
 return n == constant*d

def search (xs : Array Part) (multiplier : Int := 1000000000) : Option (Row × Int) := Id.run do
 for affine in [false,true] do
   let mut rows := #[]
   for i in [:xs.size] do
     let some x := xs[i]? | return none
     let v := nearest (asFloat multiplier*(x.numerator.toFloat/x.denominator.toFloat))
     let r := ((Array.replicate xs.size (0 : Int)).set! i 1).push v
     rows := rows.push (if affine then r.push 0 else r)
   if affine then rows := rows.push (((Array.replicate xs.size 0).push (-multiplier)).push 1)
   let some reduced := reduceBasis rows | return none
   for row in reduced do
     let cs := row.extract 0 xs.size
     let c := if affine then row.back! else 0
     if exactRelation xs cs c then return some (cs,c)
 return none
end HistoricalRelations
