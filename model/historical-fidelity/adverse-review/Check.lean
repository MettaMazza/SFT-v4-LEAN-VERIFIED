import SFT.Physics.GrandLockObservationAnalysis
import Lean.Data.Json
import Std
open Lean SFT.Host.Canonical SFT.Physics.GrandLockObservationAnalysis
partial def cv : Json → Except String Value
 | .null => pure .null
 | .bool b => pure (.boolean b)
 | .str s => pure (.text s)
 | .num n => if n.exponent == 0 then pure (.integer n.mantissa) else throw "noninteger"
 | .arr a => return .array (← a.toList.mapM cv)
 | .obj o => return .object (← o.toList.mapM fun (k,v) => do return (k,← cv v))

def checkRecord (j : Json) : IO Unit := do
 let key := "unfavorable_or_scope_boundary_ids"
 let ids : List String ← IO.ofExcept (fromJson? (j.getObjValD key))
 let all : List String ← IO.ofExcept (fromJson? (j.getObjValD "physics_claim_ids"))
 let rows ← IO.ofExcept (j.getObjValD "empirical_claims").getArr?
 let others := (all.filter fun x => !ids.contains x).take 14
 let bad := rows.set! 0 (rows[0]!.setObjVal! "empirical_validation_hash" (.str "not-a-hash"))
 for (name,v) in [("original",j),("remove first",j.setObjVal! key (toJson ids.tail)),
     ("replace all fourteen",j.setObjVal! key (toJson others)),
     ("duplicate",j.setObjVal! key (toJson (ids.head!::ids.head!::ids.drop 2))),
     ("invalid nonempty hash",j.setObjVal! "empirical_claims" (.arr bad))] do
   let out ← IO.ofExcept (recordCertificate (← IO.ofExcept (cv v)))
   IO.println s!"{name} {render out}"

def inside (x lo hi : Rat) : Bool := decide (lo ≤ x ∧ x ≤ hi)
def polynomial (x : Rat) := x^3-x^2+x/6-1/485
def root (lo hi : Rat) : Rat × Rat := Id.run do
 let mut a := lo
 let mut b := hi
 for _ in [:80] do
   let m := (a+b)/2
   if (polynomial m > 0) == (polynomial a > 0) then a := m else b := m
 return (a,b)
def decimal (x : Rat) : String :=
 let n := x.num.natAbs*10^12/x.den
 let digits := toString (10^12+n%10^12)
 (if x<0 then "-" else "") ++ toString (n/10^12) ++ "." ++ (digits.drop 1).toString

def numbers : IO Unit := do
 let e := root (1/100) (2/100)
 let m := root (19/100) (20/100)
 for t in [e,m] do
   unless polynomial t.1 * polynomial t.2 < 0 do throw (IO.userError "root bracket")
 let lo := (1/e.2^2-1/m.1^2)/3
 let hi := (1/e.1^2-1/m.2^2)/3
 let c : Rat := 1836152673426/10^9
 let u : Rat := 32/10^9
 let retention : Rat := 258987397645821602970167752513799919847/259011767431927814399149292223642085725
 for (name,k) in [("original",1),("successor",retention)] do
   IO.println s!"proton {name} {decimal (lo*k)} to {decimal (hi*k)} contained={inside (lo*k) (c-u) (c+u) && inside (hi*k) (c-u) (c+u)} overlap={decide (lo*k≤c+u ∧ c-u≤hi*k)}"
 let s : Rat := 1930922298157999/8642477221479757
 IO.println s!"on-shell {decimal s} inside={inside s (22333/100000) (22351/100000)} complement={decimal (1-s)}"
 for (name,a,b) in [("compatible",803559,803825),("all",803830,804070)] do
   let l : Rat := ((a:Nat)/911900)^2
   let h : Rat := ((b:Nat)/911860)^2
   IO.println s!"W/Z {name} {decimal l} to {decimal h} inside={inside (1-s) l h}"
 let data : List (List (Nat × Nat)) := [[(43,53),(97,113),(298,338)],[(42,50),(101,115),(314,354)],[(47,55),(94,106),(281,311)],[(45,53),(97,109),(295,325)],[(46,54),(95,107),(287,317)]]
 let mut total : Rat := 0
 for row in data do
   let mut hits := #[]
   for ((a,b),x) in row.zip [50,100,300] do
     let z : Rat := (2*(x:Nat)-(a:Rat)-b)/((b:Rat)-a)
     hits := hits.push (inside z (-1) 1)
     total := total+z^2
   IO.println s!"manganite {hits}"
 IO.println s!"pooled {total/15}"
 unless total/15 == 5286961/10584000 do throw (IO.userError "pooled mismatch")

def main (args : List String) : IO Unit := do
 numbers
 checkRecord (← IO.ofExcept (Json.parse (← IO.FS.readFile args.head!)))
