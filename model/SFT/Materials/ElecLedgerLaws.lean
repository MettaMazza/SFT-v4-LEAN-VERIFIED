import SFT.Host.RationalArithmetic
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.ElecLedgerLaws
open MechanicalLedgerLaws (pos ratio)
open CrystallographyLaws (held)
def conductivity (r l a : Int) : Except String (Rat × Rat × Bool) := do
 let x ← pos r "resistance"
 let y ← pos l "length"
 let z ← pos a "area"
 let p := ratio (x*z) y
 pure (p,1/p,p*(1/p) == 1)
def mobility (q e n : Int) : Except String (Nat × Nat × Nat × Rat × Bool) := do
 let x ← pos q "charge flow"
 let y ← pos e "field"
 let z ← pos n "concentration"
 pure (x,y,z,ratio x (z*y),true)
def hall (i f q t n : Int) (kind : String) : Except String (Rat × String × Bool) := do
 let a ← pos i "current"
 let b ← pos f "field"
 let c ← pos q "charge"
 let d ← pos t "thickness"
 let e ← pos n "density"
 if !["electron","hole"].contains kind then throw "carrier type held"
 pure (ratio (a*b) (c*d*e),kind,true)
def dielectric (s l c : Int) : Except String (Nat × Nat × Nat × Rat × Bool) := do
 let a ← pos s "stored"
 let b ← pos l "lost"
 let n ← pos c "cycles"
 pure (a,b,n,ratio b a,true)
def ionic (xs : List (String × Int)) : Except String (List (String × Nat) × Nat × List (String × Rat) × Bool) := do
 let ys ← xs.mapM fun (k,v) => do pure (k,← pos v "flow")
 if ys.isEmpty || (ys.map Prod.fst).eraseDups.length != ys.length then throw "distinct ionic species required"
 let n := (ys.map Prod.snd).sum
 let ps := ys.map (fun x => (x.1,ratio x.2 n))
 pure (ys,n,ps,(ps.map Prod.snd).sum == 1)
def mixed (i e : Int) : Except String (Nat × Nat × Rat × Rat × Bool) := do
 let a ← pos i "ionic"
 let b ← pos e "electronic"
 pure (a,b,ratio a (a+b),ratio b (a+b),true)
def barrier (i t r w : Int) : Except String (Nat × Nat × Nat × Nat × Rat × Bool) := do
 let a ← pos i "incident"
 let b ← pos t "transmitted"
 let c ← pos r "reflected"
 let d ← pos w "width"
 if b+c != a then throw "barrier carrier does not close"
 pure (a,b,c,d,ratio b a,true)
def alignment (x y : Int) (o label : String) : Except String ((Nat × Nat) × Option Nat × String × String) := do
 let a ← pos x "first level"
 let b ← pos y "second level"
 if !["first-above","second-above","aligned"].contains o || label.isEmpty then throw "held alignment required"
 if o == "aligned" && a != b then throw "aligned levels must coincide"
 if (o == "first-above" && a ≤ b) || (o == "second-above" && b ≤ a) then throw "orientation contradicts magnitudes"
 pure ((a,b),held (x-y).natAbs,o,label)
def confinement (b l : Int) (layer : String) : Except String (Nat × Nat × Nat × String × Bool) := do
 let x ← pos b "barrier"
 let y ← pos l "level"
 if y ≥ x || layer.isEmpty then throw "level not confined"
 pure (x,y,x-y,layer,true)
def traps (d o : Int) (label : String) : Except String (Nat × Nat × Option Nat × String × Bool) := do
 let x ← pos d "defects"
 let y ← pos o "occupied"
 if y > x || label != "absence" then throw "trap ledger invalid"
 pure (x,y,held (x-y),label,true)
def screening (n a d i : Int) (state : String) : Except String (Nat × (Nat × Nat × Nat) × String × Bool) := do
 let t ← pos n "total"
 let x ← pos a "accumulation"
 let y ← pos d "depletion"
 let z ← pos i "inversion"
 if x+y+z != t || !["accumulation","depletion","inversion"].contains state then throw "screening ledger invalid"
 pure (t,(x,y,z),state,true)
def insertion {α : Type} (h i r : Int) (path : List α) : Except String (Nat × Nat × Nat × Option Nat × List α × Bool) := do
 let x ← pos h "host sites"
 let y ← pos i "inserted"
 let z ← pos r "removed"
 if y > x || z > y || path.length < 2 then throw "insertion path incomplete"
 pure (x,y,z,held (y-z),path,true)
end SFT.Materials.ElecLedgerLaws
