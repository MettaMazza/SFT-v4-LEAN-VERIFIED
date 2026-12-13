import SFT.Host.Text
import SFT.Historical.Gates

set_option backward.match.sparseCases false
namespace HistoricalGates
open HistoricalPhase SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

def run (x y : Part) : Expr → Option Part
 | .x => some x
 | .y => some y
 | .unit => some one
 | .fold a => (run x y a).map foldPart
 | .rotate a b => do return rotate (← run x y a) (← run x y b)
 | .take a b => do (takePart (← run x y a) (← run x y b)).toOption

theorem completeEval (h : Eval x y e p) : run x y e = some p := by
 induction h with
 | xval | yval | unit => rfl
 | fold _ i => rw [run,i]; rfl
 | rot _ _ i j => rw [run,i,j]; rfl
 | take _ _ t i j =>
   rw [run,i,j]
   change (takePart _ _).toOption = _
   rw [t]; rfl

theorem soundEval (e : Expr) (h : run x y e = some p) : Eval x y e p := by
 induction e generalizing p with
 | x => cases h; exact .xval
 | y => cases h; exact .yval
 | unit => cases h; exact .unit
 | fold a i =>
   rw [run] at h
   cases u : run x y a <;> rw [u] at h <;> cases h
   exact .fold (i u)
 | rotate a b i j =>
   rw [run] at h
   cases u : run x y a <;> rw [u] at h
   · cases h
   cases v : run x y b <;> rw [v] at h <;> cases h
   exact .rot (i u) (j v)
 | take a b i j =>
   rw [run] at h
   cases u : run x y a <;> rw [u] at h
   · cases h
   cases v : run x y b <;> rw [v] at h
   · cases h
   rename_i l r
   change (takePart l r).toOption = some p at h
   cases t : takePart l r <;> rw [t] at h <;> cases h
   exact .take (i u) (j v) t

open Expr
open HistoricalPhase hiding rotate
def candidates : List Expr :=
 let r := Expr.rotate Expr.x Expr.y
 let n := take unit
 let a := Expr.rotate (fold x) y
 let b := Expr.rotate (fold x) (fold y)
 let c := take (fold x) y
 let d := take (fold y) x
 let f := take x (fold y)
 [r,fold r,take x y,take y x,n r,fold (fold r),fold (n r),a,b,
  n (fold (fold r)),fold a,fold b,fold (fold (fold r)),
  Expr.rotate (fold (fold x)) (fold (fold y)),fold b,fold (fold b),c,d,f,fold c,fold d,fold f]

def cell : Option Part → Char
 | none => '-'
 | some p => if unison p lo then 'F' else if unison p hi then 'T'
             else if unison p one then '1' else '?'

def table (e : Expr) : String := String.ofList
 ([ (lo,lo),(lo,hi),(hi,lo),(hi,hi) ].map fun (a,b) => cell (run a b e))

def totals := ((candidates ++ [x,y,take unit x,take unit y]).map table ++
 ["FFFF","TTTT"]).filter (fun t => !(SFT.Host.Text.chars t).contains '-') |>.eraseDups

def score (expected actual : String) : Nat :=
 (((SFT.Host.Text.chars expected).zip (SFT.Host.Text.chars actual)).filter fun (a,b) => a == b).length

def tests : List (String × String × List Nat) :=
 [("AND","FFFT",List.range 22),("OR","FTTT",[0,1,5,9]),
  ("NAND","TTTF",[4,1,5]),("XOR","FTTF",[0,1,4,5])]

theorem negationByTake : table (take unit x) = "TTFF" ∧ table (take unit y) = "TFTF" :=
 ⟨rfl,rfl⟩
end HistoricalGates
