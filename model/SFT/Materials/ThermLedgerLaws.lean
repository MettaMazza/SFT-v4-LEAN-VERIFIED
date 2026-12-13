import SFT.Host.RationalArithmetic
import SFT.Host.NatFraction
import SFT.Host.Utf8Append
import Std
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.ThermLedgerLaws
def pos (n : Int) (label : String) : Except String Nat :=
 if n < 1 then throw (SFT.Host.Utf8Append.append label " must be a positive exact count") else pure n.toNat
def ratio (n d : Nat) : Rat := SFT.Host.NatFraction.ratio n d
def diffusivity (k d c : Int) : Except String (Nat × Nat × Nat × Nat × Rat × Bool) := do
 let a ← pos k "conductivity"
 let b ← pos d "density"
 let h ← pos c "specific heat"
 let v := b*h
 let q := ratio a v
 pure (a,b,h,v,q,q*(v : Rat) == (a : Rat))
def resistance (t f a : Int) (label : String) : Except String (String × Nat × Nat × Nat × Rat × Rat) := do
 if label.isEmpty then throw "held interface identity required"
 let x ← pos t "temperature drop"
 let y ← pos f "heat flow"
 let z ← pos a "area"
 pure (label,x,y,z,ratio (x*z) y,ratio y (x*z))
def meanPath (xs : List Int) (labels : List String) : Except String (List Nat × List String × Nat × Nat × Rat × Bool) := do
 let ns ← xs.mapM (fun n => pos n "path segment")
 if ns.isEmpty || ns.length != labels.length || labels.any String.isEmpty then throw "every path segment requires one held scattering label"
 pure (ns,labels,labels.length,ns.sum,ratio ns.sum labels.length,true)
def radiation (i r t a : Int) (band direction : String) : Except String (Nat × Nat × Nat × Nat × String × String × Rat × Rat × Rat × Bool) := do
 let n ← pos i "incident"
 let x ← pos r "reflected"
 let y ← pos t "transmitted"
 let z ← pos a "absorbed"
 if x+y+z != n || band.isEmpty || !["toward","away"].contains direction then throw "radiative carrier, spectral band and orientation must close exactly"
 pure (n,x,y,z,band,direction,ratio x n,ratio y n,ratio z n,true)
def coupled (s t r k : Int) : Except String (Nat × Nat × Nat × Nat × Rat × Bool) := do
 let a ← pos s "Seebeck carrier"
 let b ← pos t "temperature carrier"
 let c ← pos r "resistivity carrier"
 let d ← pos k "thermal conductivity carrier"
 pure (a,b,c,d,ratio (a*a*b) (c*d),true)
def storage (a b c : Int) (path : List String) : Except String (Nat × Nat × Nat × List String × Nat × Rat × Bool) := do
 let x ← pos a "pre-transition sensible carrier"
 let y ← pos b "latent carrier"
 let z ← pos c "post-transition sensible carrier"
 if path.length < 3 || path.any String.isEmpty || path.head? == path.getLast? then throw "complete phase-transition path required"
 pure (x,y,z,path,x+y+z,ratio y (x+y+z),true)
def shock (steps : List Int) (ds : List String) (cracks : List (Option Int)) (critical : Int) :
 Except String (List Nat × List String × List (Option Nat) × Nat × Option Nat × Bool × Bool) := do
 let ns ← steps.mapM (fun n => pos n "temperature step")
 let cs ← cracks.mapM fun x => match x with
  | none => pure none
  | some n => some <$> pos n "crack count"
 let k ← pos critical "critical step"
 if ns.isEmpty || ns.length != ds.length || ns.length != cs.length then throw "complete thermal-cycle custody required"
 if ds.any (fun d => !["heating","cooling"].contains d) then throw "temperature direction must remain a held label"
 let first := (cs.zipIdx.find? (fun p => p.1.isSome)).map (fun p => p.2+1)
 pure (ns,ds,cs,k,first,ns.any (fun n => decide (n ≥ k)),true)
end SFT.Materials.ThermLedgerLaws

#print axioms SFT.Materials.ThermLedgerLaws.pos

#print axioms SFT.Materials.ThermLedgerLaws.ratio
