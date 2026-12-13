import SFT.Host.RationalArithmetic
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.OptLedgerLaws
open MechanicalLedgerLaws (pos ratio)
def extinction (i t r a s : Int) (label : String) : Except String (Nat × Nat × Nat × Nat × Nat × String × Rat × Rat × Bool) := do
 let n ← pos i "incident"
 let x ← pos t "transmitted"
 let y ← pos r "reflected"
 let z ← pos a "absorbed"
 let w ← pos s "scattered"
 if x+y+z+w != n || label.isEmpty then throw "optical carrier does not close"
 pure (n,x,y,z,w,label,ratio z n,ratio (z+w) n,true)
def reflection (i r t h : Int) (g : String) : Except String (Nat × Nat × Nat × Nat × String × Rat × Rat × Bool) := do
 let n ← pos i "incident"
 let x ← pos r "reflected"
 let y ← pos t "transmitted"
 let z ← pos h "retained"
 if x+y+z != n || g.isEmpty then throw "reflection-transmission ledger invalid"
 pure (n,x,y,z,g,ratio x n,ratio y n,true)
def luminescence (a e h : Int) (x y : String) : Except String (Nat × Nat × Nat × String × String × Rat × Bool) := do
 let n ← pos a "absorbed"
 let b ← pos e "emitted"
 let c ← pos h "nonradiative"
 if b+c != n || x.isEmpty || y.isEmpty then throw "luminescence ledger invalid"
 pure (n,b,c,x,y,ratio b n,true)
def scatter (i e h u : Int) (m : String) : Except String (Nat × Nat × Nat × Nat × String × Rat × Bool × Bool) := do
 let n ← pos i "incident"
 let x ← pos e "elastic"
 let y ← pos h "inelastic"
 let z ← pos u "unscattered"
 if x+y+z != n || m.isEmpty then throw "scattering ledger invalid"
 pure (n,x,y,z,m,ratio (x+y) n,true,true)
def birefringence (a b : Int) (p q axis : String) : Except String (Nat × Nat × String × String × String × String × Nat × Rat) := do
 let x ← pos a "first response"
 let y ← pos b "second response"
 if x == y || p == q || [p,q,axis].any String.isEmpty then throw "distinct optical axes required"
 let o := if x > y then "first-above" else "second-above"
 pure (x,y,p,q,axis,o,(a-b).natAbs,ratio x y)
def mixing (xs : List Int) (o : Int) (r : String) (ps : List String) : Except String (List Nat × Nat × String × List String × Bool) := do
 let ns ← xs.mapM (fun x => pos x "input frequency")
 let n ← pos o "output frequency"
 if ns.length < 2 || ps.length != ns.length+1 || ps.any String.isEmpty then throw "mixing support incomplete"
 let valid ← if r == "sum" then pure (n == ns.sum)
  else if r == "positive-difference" then pure (match xs with
    | [] => false
    | a :: tail => match tail with
      | [] => false
      | b :: rest => rest.isEmpty && n == (a-b).natAbs && !(decide (a = b)))
  else if r == "harmonic" then pure (ns.eraseDups.length == 1 && n == ns.sum)
  else throw "mixing relation held"
 if !valid then throw "mixing relation does not close"
 pure (ns,n,r,ps,true)
def guideReads {α : Type} (i g l : Int) (core clad : String) (first second : Unit → Except String (List α)) : Except String (Nat × Nat × Nat × String × String × List α × Rat × Rat × Bool) := do
 let n ← pos i "incident"
 let x ← pos g "guided"
 let y ← pos l "lost"
 if x+y != n || core.isEmpty || clad.isEmpty then throw "waveguide ledger invalid"
 if (← first ()).length < 2 then throw "waveguide ledger invalid"
 let path ← second ()
 pure (n,x,y,core,clad,path,ratio x n,ratio y n,true)
def guide {α : Type} (i g l : Int) (core clad : String) (path : List α) : Except String (Nat × Nat × Nat × String × String × List α × Rat × Rat × Bool) :=
 guideReads i g l core clad (fun _ => .ok path) (fun _ => .ok path)
def gap (l u d : Int) (support defect : String) : Except String (Nat × Nat × Nat × Nat × String × String × Nat × Nat × Bool) := do
 let a ← pos l "lower"
 let b ← pos u "upper"
 let c ← pos d "defect mode"
 if b ≤ a || c ≤ a || b ≤ c || support.isEmpty || defect.isEmpty then throw "photonic gap boundary invalid"
 pure (a,b,b-a,c,support,defect,c-a,b-c,true)
def plasmon (t c d : Int) (label mode : String) : Except String (Nat × Nat × Nat × String × String × Rat × Bool) := do
 let n ← pos t "total"
 let x ← pos c "collective"
 let y ← pos d "dissipated"
 if x+y != n || label.isEmpty || mode.isEmpty then throw "plasmonic ledger invalid"
 pure (n,x,y,label,mode,ratio x n,true)
def exciton {α : Type} (g r h t : Int) (path : List α) : Except String (Nat × Nat × Nat × Nat × List α × Rat × Rat × Bool) := do
 let n ← pos g "generated"
 let x ← pos r "recombined"
 let y ← pos h "retained"
 let z ← pos t "transported"
 if x+y != n || z > n || path.length < 3 then throw "exciton history invalid"
 pure (n,x,y,z,path,ratio x n,ratio y n,true)
end SFT.Materials.OptLedgerLaws
