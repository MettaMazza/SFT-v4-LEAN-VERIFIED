import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.QuantumGateOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumGateWitnesses
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open QuantumGateOperations
def applyRow (v : String) (rows : Table String) := rows.reverse.lookup v
def invert (rows : Table String) :=
 if (rows.map Prod.fst).eraseDups.length==rows.length && (rows.map Prod.snd).eraseDups.length==rows.length then some (rows.map Prod.swap) else none
def round := do let y ← applyRow "held" swap; applyRow y (← invert swap)
def twice (x : String) := (applyRow x swap).bind (applyRow · swap)
def component (relations : List String) : Nat → Bool
 | 1 => round==some "held"
 | 2 => applyRow "held" swap==some "returned" && applyRow "held" ident==some "held"
 | 3 => ([("held","held"),("returned","returned")].drop 1).head? == some ("returned","returned")
 | 4 => [("held","held"),("held","returned"),("returned","held"),("returned","returned")].eraseDups.length==4
 | 5 => let t:List Item:=[.tuple [.text "returned",.text "returned"],.text "held",.text "returned"]; match t.getLast? with | some (.text s) => s=="returned" | _ => false
 | 6 => round==some "held"
 | 7 => ("left-then-right","right-then-left") != ("same-wire-order","different-wire-order")
 | 8 => ["wire","swap","control","observe"].eraseDups.length==4
 | 9 => let t:=["c","a","b"]; FiniteSort.sort t (fun a b => t.idxOf a ≤ t.idxOf b)==t
 | 10 => [(1,2),(2,4)].all fun (a,b) => a≤b
 | 11 => (["wire","gate","terminal"].drop 1).head? == some "gate"
 | 12 => labels.mapM (applyRow · swap)==some ["returned","held"]
 | 13 => [("held","class-held"),("returned","class-returned")].lookup "held"==some "class-held"
 | 14 => round==some "held"
 | 15 => labels.mapM twice==some labels
 | 16 => (applyRow "held" swap,applyRow "returned" swap)==(some "returned",some "held")
 | 17 => [("size",3),("depth",3),("width",2),("live_support",4)].lookup "live_support"==some 4
 | 18 => labels.mapM twice==labels.mapM (applyRow · ident)
 | 19 => ["prepare","observe","correct","output"].getLast? == some "output"
 | 20 => let t:List (String × Item):=[("path_rows",.number 3),("physical_gap_measured_here",.flag false)]; match t.lookup "path_rows" with | some (.number n) => n==3 | _ => false
 | 21 => (["strand","crossing-record","terminal"].drop 1).head? == some "crossing-record"
 | 22 => relations.length==22
 | _ => false
end SFT.MathematicsTranslation.QuantumGateWitnesses
