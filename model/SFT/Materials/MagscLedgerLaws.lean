import SFT.Host.RationalArithmetic
import SFT.Materials.MechanicalLedgerLaws
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.MagscLedgerLaws
open MechanicalLedgerLaws (pos ratio)
open CrystallographyLaws (held)
def susceptibility (m f : Int) (o : String) : Except String (Nat × Nat × String × Rat) := do
 let a ← pos m "moment"
 let b ← pos f "field"
 if !["parallel","opposed"].contains o then throw "orientation held"
 pure (a,b,o,ratio a b)
def glass {α : Type} (ts : List Int) (ss : List String) (history : List α) : Except String (List Nat × List String × Option Nat × List α) := do
 let xs ← ts.mapM (fun t => pos t "temperature")
 if xs.length != ss.length || xs.length < 2 || ss.any (fun s => !["mobile","frozen"].contains s) || history.isEmpty then throw "history incomplete"
 pure (xs,ss,(ss.zipIdx.find? (fun p => p.1 == "frozen")).map (fun p => p.2+1),history)
def walls (d w : Int) (path : List String) : Except String (Nat × Nat × List String × Bool) := do
 let a ← pos d "domains"
 let b ← pos w "walls"
 if b ≥ a || path.length < 2 || path.any (fun s => !["nucleated","grown","moved","disappeared"].contains s) then throw "domain path invalid"
 pure (a,b,path,true)
def loopResponse (xs : List (Int × Int × String)) : Except String (List (Nat × Nat × String) × Bool × Bool) := do
 let ys ← xs.mapM fun (f,m,d) => do
  if !["forward","reverse"].contains d then throw "direction held"
  pure (← pos f "field",← pos m "magnetization",d)
 if ys.length < 4 || (ys.map (·.2.2)).eraseDups.length != 2 then throw "loop incomplete"
 let pairs := ys.map (fun p => (p.1,p.2.1))
 pure (ys,pairs.head? == pairs.getLast?,true)
def anisotropy (e h : Int) (axis : String) : Except String (Nat × Nat × String × Nat) := do
 let a ← pos e "easy"
 let b ← pos h "hard"
 if b ≤ a || axis.isEmpty then throw "anisotropy invalid"
 pure (a,b,axis,b-a)
def magnetoresistance (b r f : Int) (d : String) : Except String (Nat × Nat × Nat × String × Option Nat × Rat) := do
 let x ← pos b "base"
 let y ← pos r "field response"
 let z ← pos f "field"
 if !["parallel","transverse","opposed"].contains d then throw "field direction held"
 pure (x,y,z,d,held (r-b).natAbs,ratio y x)
def relaxation (i r s : Int) (o : String) : Except String (Nat × Nat × Option Nat × Nat × String × Rat) := do
 let x ← pos i "initial"
 let y ← pos r "retained"
 let z ← pos s "steps"
 if y > x || !["parallel","opposed"].contains o then throw "spin ledger invalid"
 pure (x,y,held (x-y),z,o,ratio y x)
def critical (a b : Int) (path : List String) : Except String (Nat × Nat × List String × Nat) := do
 let x ← pos a "first field"
 let y ← pos b "second field"
 if y ≤ x || path != ["Meissner","mixed","normal"] then throw "critical field order invalid"
 pure (x,y,path,y-x)
def vortex (t p m : Int) (lattice : String) : Except String (Nat × Nat × Nat × String × Rat × Bool) := do
 let x ← pos t "total"
 let y ← pos p "pinned"
 let z ← pos m "mobile"
 if y+z != x || lattice.isEmpty then throw "vortex ledger invalid"
 pure (x,y,z,lattice,ratio y x,true)
def coherence (c p : Int) (kind : String) : Except String (Nat × Nat × String × Rat) := do
 let x ← pos c "coherence"
 let y ← pos p "penetration"
 if !["type-I","type-II"].contains kind then throw "kind held"
 pure (x,y,kind,ratio y x)
def flow (t p e c : Int) : Except String (Nat × Nat × Nat × Nat × Rat × Bool × Bool) := do
 let x ← pos t "total"
 let y ← pos p "persistent"
 let z ← pos e "excitations"
 let k ← pos c "critical"
 if y+z != x then throw "flow carrier does not close"
 pure (x,y,z,k,ratio y x,decide (y < k),true)
end SFT.Materials.MagscLedgerLaws
