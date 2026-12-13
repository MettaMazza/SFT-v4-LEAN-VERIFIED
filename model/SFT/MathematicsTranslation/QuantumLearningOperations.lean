import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.FiniteLiteral
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumLearningOperations
open SFT.MathematicsTranslation.FiniteLiteral
abbrev Word := List String
abbrev Hypothesis := List (Word × String)
def product : Nat → List Word
 | 0 => [[]]
 | n+1 => ["held","returned"].flatMap fun x => (product n).map (x :: ·)
def words (width : Nat) : Option (List Word) := if width < 1 then none else some (product width)
def hypotheses (domain : List Word) := (product domain.length).map domain.zip
def training : Hypothesis := [(["held"],"held"),(["returned"],"returned")]
def evaluate (h : Hypothesis) (s : Word) := h.reverse.lookup s
def exactScore (h examples : Hypothesis) : Option Nat := do
 let results ← examples.mapM fun (s,t) => do return (← evaluate h s) == t
 return results.count true
def selectUnique (hs : List Hypothesis) (examples : Hypothesis) := do
 let scores : List (Hypothesis × Nat) ← hs.mapM fun h => do return (h,← exactScore h examples)
 let best ← (scores.map Prod.snd).max?
 let [winner] := scores.filter (fun (p : Hypothesis × Nat) => p.2 == best) | none
 return (winner.1,scores)
def identityResult := do
 let domain ← words 1
 selectUnique (hypotheses domain) training
def feature (w : Word) := w.zipIdx.map fun (s,i) => (i+1,s)
def similarity (l r : Word) := (l.zip r).countP fun (a,b) => a == b
def cluster (support : List Word) :=
 ["held","returned"].map fun pivot => (pivot,support.filter fun w => w.head? == some pivot)
def transition (w : Word) (action : String) : Option Word :=
 if action == "retain" then some w else if action == "flip-first" then do
   let s ← w.head?
   return (if s == "held" then "returned" else "held") :: w.tail
 else none
def observation : Nat → Bool

 | 1 => training.length == 2 && (training.map Prod.fst).eraseDups.length == 2
 | 2 => (words 1).any fun ws => ((ws.map fun w => (w,feature w)).head?.map Prod.fst) == some ["held"]
 | 3 => (words 2).any fun ws => ws.length == 4 && (ws.map feature).eraseDups.length == 4
 | 4 => (words 1).any fun ws => let hs := hypotheses ws; hs.length == 4 && hs.eraseDups.length == 4
 | 5 => (words 2).any fun ws => (ws.map feature).eraseDups.length == ws.length
 | 6 => similarity ["held","returned"] ["held","held"] == 1
 | 7 => (identityResult.bind fun r => evaluate r.1 ["returned"]) == some "returned"
 | 8 => (words 2).any fun ws => ((ws.map fun w => (w,w.count "held")).getLast?.map Prod.snd) == some 0
 | 9 => (words 2).any fun ws => ws.eraseDups == ws
 | 10 => (words 2).any fun ws => (cluster ws).all (fun r => r.2.length == 2)
 | 11 => (FiniteSort.sort ([(1,2),(2,1)] : List (Nat × Nat)) (fun a b => decide (a.2 > b.2 ∨ (a.2 = b.2 ∧ a.1 ≤ b.1)))).head? == some (1,2)
 | 12 => identityResult.any fun r => (r.2.map Prod.snd).max? == some 2
 | 13 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "generated_setting_count")),(← (do return Value.integer (4)))])),(← (do return Value.tuple [(← (do return Value.string "target_fitted")),(← (do return Value.flag false))]))])) (← (do return Value.string "generated_setting_count"))); let b ← (do return Value.integer (4)); return Value.flag (same a b)) : Option Value).any truth)
 | 14 => transition ["held","returned"] "flip-first" == some ["returned","returned"]
 | 15 => ([((1 : Nat),(SFT.Host.CollectionOperations.lookup training (0))), (2,(SFT.Host.CollectionOperations.lookup training (1)))]).length == 2
 | 16 => training.length == 2 && identityResult.any (fun r => (words 1).any (fun ws => (selectUnique (hypotheses ws) training).any (fun s => s.1 == r.1)))
 | 17 => identityResult.any fun r => (words 1).any fun ws => (ws.mapM fun w => do return (w,← evaluate r.1 w)).any fun (rows : Hypothesis) => rows.length == 2
 | 18 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "training_rows")),(← (do return Value.integer (1)))])),(← (do return Value.tuple [(← (do return Value.string "held_out_rows")),(← (do return Value.integer (1)))])),(← (do return Value.tuple [(← (do return Value.string "target_opened_after_selection")),(← (do return Value.flag true))]))])) (← (do return Value.string "target_opened_after_selection"))) : Option Value).any truth)
 | 19 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "same_task")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "classical_ledger")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "quantum_ledger")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "physical_speedup_claimed")),(← (do return Value.flag false))]))])) (← (do return Value.string "same_task"))) : Option Value).any truth)
 | 20 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "input")),(← (do return Value.string "feature")),(← (do return Value.string "hypothesis")),(← (do return Value.string "branch")),(← (do return Value.string "observation"))]))); let b ← (do return Value.integer (5)); return Value.flag (same a b)) : Option Value).any truth)
 | 21 => (words 2).any fun ws => ws.all fun w => transition w "retain" == some w
 | 22 => (((do return Value.flag true) : Option Value).any truth)
 | _ => false
end SFT.MathematicsTranslation.QuantumLearningOperations
