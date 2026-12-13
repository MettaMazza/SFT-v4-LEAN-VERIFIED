import SFT.Host.ListIteration
import SFT.Historical.Approximation
import SFT.Historical.Bidirectional
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Host.Binary64 (Scalar)
namespace HistoricalRelations
open SFT.Foundation.ExactPartCarrier
abbrev Row := Array Int
abbrev Vec := Array Scalar

def asFloat (n : Int) : Scalar := if n<0 then -(Scalar.ofNat n.natAbs) else (Scalar.ofNat n.natAbs)

def nearest (v : Scalar) : Int :=
 let n := HistoricalApproximation.unsigned v.abs false
 let r := v.abs-(Scalar.ofNat n)
 let k := if r>0.5 || (r==0.5 && n%2==1) then n+1 else n
 if v<0 then -(Int.ofNat k) else Int.ofNat k

def dot (a b : Vec) := (a.toList.zip b.toList).foldl (fun s t => s+t.1*t.2) (0 : Scalar)

def gram (rows : Array Vec) : Array Vec × Array Vec := Id.run do
 let mut u : Array Vec := #[]
 let mut mu : Array Vec := #[]
 for v in rows.toList do
   let mut w := v
   let mut coeff := #[]
   for t in u.toList do
     let norm := dot t t
     let c := if norm>1e-12 then dot v t / norm else 0
     coeff := coeff.push c
     w := ((w.toList.zip t.toList).map fun (x,y) => x-c*y).toArray
   u := u.push w
   mu := mu.push coeff
 return (u,mu)

-- Keep the original binary64 workspace separate from the integer basis.
-- A numerical candidate is always rechecked using exact cross products.
def reduceBasis (basis : Array Row) (limit := 100000) : Option (Array Row) := Id.run do
 let mut a := basis
 let mut b := (a.toList.map (fun row => (row.toList.map asFloat).toArray)).toArray
 let mut g := gram b
 let mut k := 1
 for _ in List.range (limit) do
   if k≥a.size then return some a
   for offset in List.range (k) do
     let j := k-1-offset
     let c := g.2[k]![j]!
     if c.abs>0.5 then
       let r := nearest c
       a := a.set! k (((a[k]!.toList.zip a[j]!.toList).map fun (x,y) => x-r*y).toArray)
       b := b.set! k (((b[k]!.toList.zip b[j]!.toList).map fun (x,y) => x-asFloat r*y).toArray)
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
 if xs.size != cs.size || cs.toList.all (fun z => decide (z = 0)) then return false
 let mut n : Int := 0
 let mut d : Int := 1
 for (x,c) in xs.toList.zip cs.toList do
   n := n*x.denominator + d*c*x.numerator
   d := d*x.denominator
 return decide (n = constant*d)

def search (xs : Array Part) (multiplier : Int := 1000000000) : Option (Row × Int) := Id.run do
 for affine in [false,true] do
   let mut rows := #[]
   for i in List.range (xs.size) do
     let some x := (xs.toList.drop i).head? | return none
     let v := nearest (asFloat multiplier*((Scalar.ofNat x.numerator)/(Scalar.ofNat x.denominator)))
     let r := ((Array.replicate xs.size (0 : Int)).set! i 1).push v
     rows := rows.push (if affine then r.push 0 else r)
   if affine then rows := rows.push (((Array.replicate xs.size 0).push (-multiplier)).push 1)
   let some reduced := reduceBasis rows | return none
   for row in reduced.toList do
     let cs := row.extract 0 xs.size
     let c := if affine then row.back! else 0
     if exactRelation xs cs c then return some (cs,c)
 return none
end HistoricalRelations
