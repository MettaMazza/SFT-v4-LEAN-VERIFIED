import SFT.Host.ListIteration
import SFT.Host.IntegerEquality
import SFT.Host.RationalArithmetic
import SFT.Host.NatFraction
import SFT.Host.Utf8Append
import SFT.Materials.MicrostructureLaws
open scoped SFT.Host.RationalArithmetic
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.ListIteration
namespace SFT.Materials.MechanicalLedgerLaws
open CrystallographyLaws (held)
open MicrostructureLaws (part)
def pos (x : Int) (name : String) : Except String Nat :=
 if x < 1 then throw (SFT.Host.Utf8Append.append name " must be positive") else pure x.toNat
def ratio (x y : Nat) : Rat := SFT.Host.NatFraction.ratio x y
abbrev Response := String × Nat × Nat × String × Rat
def oriented (xs : List (String × Int × Int × String)) : Except String (List Response × Bool) := do
 if xs.isEmpty then throw "response rows required"
 let ys ← xs.mapM fun (axis,l,e,d) => do
  if axis.isEmpty || !["forward","opposed"].contains d then throw "held axis and direction required"
  let a ← pos l "load"
  let b ← pos e "extension"
  pure (axis,a,b,d,ratio b a)
 pure (ys,(ys.map Prod.fst).eraseDups.length == ys.length)
def transverse (x y : Int) (d : String) : Except String (Nat × Nat × String × Rat) := do
 if !["contracted","expanded"].contains d then throw "held transverse direction required"
 let a ← pos x "longitudinal"
 let b ← pos y "transverse"
 pure (a,b,d,ratio b a)
def memory (xs : List Int) (r : Int) : Except String (List Nat × Nat × Option Nat × Bool) := do
 let ys ← xs.mapM (fun x => pos x "load path")
 let a ← pos r "recovered"
 let peak := ys.max?.getD 0
 if ys.length < 2 || a > peak then throw "complete memory path required"
 pure (ys,a,held (peak-a),true)
def permanent (x y : Int) : Except String (Nat × Nat × Option Nat × Option Rat) := do
 let a ← pos x "applied"
 let b ← pos y "recovered"
 if b > a then throw "recovery exceeds applied deformation"
 pure (a,b,held (a-b),part (a-b) a)
theorem recoveryBalance (a b : Nat) (h : b ≤ a) : b+(a-b)=a := by
  rw [Nat.add_comm]
  induction b generalizing a with
  | zero => rfl
  | succ b ih =>
    cases a with
    | zero => exact False.elim (Nat.not_succ_le_zero _ h)
    | succ a => rw [Nat.succ_sub_succ]; exact congrArg Nat.succ (ih a (Nat.le_of_succ_le_succ h))
abbrev States := List (Int × String)
def yieldPath (xs : States) : Except String (States × Option Nat × Option Int) := do
 if xs.length < 2 || xs.any (fun x => x.1 < 1 || !["recoverable","retained"].contains x.2) then throw "yield path invalid"
 let first := xs.zipIdx.find? (fun x => x.1.2 == "retained")
 pure (xs,first.map (fun x => x.2+1),first.map (fun x => x.1.1))
def hardening {α : Type} (x y : Int) (history : List α) : Except String (Nat × Nat × Nat × List α) := do
 let a ← pos x "first yield"
 let b ← pos y "later yield"
 if b ≤ a || history.isEmpty then throw "hardening requires higher later threshold and history"
 pure (a,b,b-a,history)
def fracture (x y : Int) : Except String (Nat × Nat × Rat) := do
 let a ← pos x "work"
 let b ← pos y "surface"
 pure (a,b,ratio a b)
def crack (xs : List Int) (critical : Int) : Except String (List Nat × List (Option Nat) × String) := do
 let ys ← xs.mapM (fun x => pos x "crack length")
 let c ← pos critical "critical"
 let pairs := ys.zip (ys.drop 1)
 if ys.length < 2 || pairs.any (fun p => decide (p.2 < p.1)) then throw "crack path must be nondecreasing"
 pure (ys,pairs.map (fun p => held (p.2-p.1)),if ys.getLast?.getD 0 ≥ c then "unstable-boundary" else "stable-below-boundary")
def fatigue (cycles start : Int) (xs : List Int) : Except String (Nat × Nat × List (Option Nat) × Nat) := do
 let n ← pos cycles "cycles"
 let i ← pos start "initiation"
 if i > n || xs.length != n then throw "fatigue record incomplete"
 if xs.any (fun x => decide (x < 0)) then throw "crack counts invalid"
 pure (n,i,xs.map (fun x => held x.toNat),n-i+1)
def creep (xs : List (Int × Int)) (t : Int) : Except String (List (Nat × Nat) × Nat × Nat) := do
 let r ← pos t "rupture time"
 let ys ← xs.mapM fun (a,b) => do pure (← pos a "time",← pos b "strain")
 if ys.isEmpty || (ys.zip (ys.drop 1)).any (fun p => decide (p.2.1 ≤ p.1.1)) || r < (ys.getLast?.getD (0,0)).1 then throw "creep custody incomplete"
 pure (ys,r,r-(ys.headD (0,0)).1)
def impact (x a b c : Int) : Except String (Nat × Nat × Nat × Nat × Bool) := do
 let n ← pos x "input"
 let i ← pos a "absorbed"
 let j ← pos b "rebounded"
 let k ← pos c "damage"
 if i+j+k != n then throw "impact carrier must close"
 pure (n,i,j,k,true)
def friction (t n c : Int) : Except String (Nat × Nat × Nat × Rat) := do
 let a ← pos t "tangential"
 let b ← pos n "normal"
 let k ← pos c "contacts"
 pure (a,b,k,ratio a b)
def film (xs : List String) : Except String (List String × Option Nat × Bool) := do
 if xs.length < 2 || xs.any (fun x => !["bare-contact","film-held","film-broken"].contains x) then throw "tribofilm states invalid"
 pure (xs,held (xs.count "film-held"),true)
def rheology (x y z : Int) : Except String (Nat × Nat × Rat × Nat × String) := do
 let a ← pos x "applied"
 let b ← pos y "flow"
 let c ← pos z "relaxation"
 pure (a,b,ratio a b,c,"flow-with-retained-relaxation")
end SFT.Materials.MechanicalLedgerLaws

#print axioms SFT.Materials.MechanicalLedgerLaws.pos

#print axioms SFT.Materials.MechanicalLedgerLaws.ratio
