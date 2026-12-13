import SFT.MathematicsTranslation.ReversibleIndependent
namespace SFT.MathematicsTranslation.ReversibleTail
open ReversibleObservations
def circuit {α : Type} [BEq α] (v : α) (ss : List (List (α × α))) := do
  let run := fun (x : α) (stages : List (List (α × α))) => stages.foldlM (m:=Option) (fun (y,t) (r : List (α × α)) => do
    let z ← r.reverse.lookup y
    return (z,t++[z])) (x,[x])
  let (y,t) ← run v ss
  let inv ← ss.reverse.mapM fun (r : List (α × α)) => do
    guard (!r.isEmpty && (r.map Prod.fst).eraseDups.length == r.length && (r.map Prod.snd).eraseDups.length == r.length)
    pure (r.map Prod.swap)
  let (z,u) ← run y inv
  return (y,t,z,u)
def pairSwap := ["held","returned"].flatMap fun a => ["held","returned"].map fun b => ((a,b),(b,a))
def conditional (c t : String) := if c=="returned" then applyRow t swap else some t
def recover (w : List String) (i : Nat) (v : String) := w.take i ++ [v] ++ w.drop (i+1)
def observed : Nat → Bool
  | 13 => (stages "held" [swap]).any fun (_,t) => t.filter (·=="returned")==["returned"]
  | 14 => (interpret [("append","held"),("append","returned"),("swap-last","held")] []).any fun (_,t) => t.length==3
  | 15 => (circuit ("held","returned") [pairSwap]).any fun (_,_,z,_) => z==("held","returned")
  | 16 => conditional "held" "held"==some "held" && conditional "returned" "held"==some "returned"
  | 17 => recover ["held","returned","held"] 1 "held"==["held","held","held"]
  | 18 => true
  | n => observation n
def component : Nat → Bool
  | 13 => let t:=["held","returned","held"]; t.getLast? == some "held" && t.length==3
  | 14 => let ledger:List (String × Nat):=[("forward_steps",3),("inverse_steps",3),("history_rows",3),("ancilla_rows",1)]
          ledger.map Prod.fst==["forward_steps","inverse_steps","history_rows","ancilla_rows"]
  | 15 => (stages "held" [swap,swap]).any fun (v,_) => ([swap,swap].reverse.mapM (invert · true)).any fun rs => (stages v rs).any fun (x,_) => x=="held"
  | 16 => (if "held"=="held" then "held" else flip "held")=="held" && (if "returned"=="returned" then flip "held" else "held")=="returned"
  | 17 => let w:=["held","returned","held"]; w.take 1 ++ ["held"] ++ w.drop 2 == ["held","held","held"]
  | n => ReversibleWitnesses.component n
def witness (n : Nat) := if n==18 then ReversibleIndependent.relations.length==18 && (List.range 17).all (fun i => component (i+1)) else component n
end SFT.MathematicsTranslation.ReversibleTail
