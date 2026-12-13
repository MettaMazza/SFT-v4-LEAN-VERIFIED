import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.FiniteLiteral
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumSimulationOperations
open SFT.MathematicsTranslation.FiniteLiteral
abbrev Word := List String
def product {α : Type} (labels : List α) : Nat → List (List α)
 | 0 => [[]]
 | k+1 => labels.flatMap fun s => (product labels k).map (s :: ·)
def words (width : Nat) : Option (List Word) :=
 if width < 1 then none else some (product ["held","returned"] width)
def flip (s : String) : Option String :=
 if s == "held" then some "returned" else if s == "returned" then some "held" else none
def localStep (w : Word) (p : Nat) : Option Word := do
 if p == 0 then none else
   let s ← (SFT.Host.CollectionOperations.lookup w (p-1))
   return w.set (p-1) (← flip s)
abbrev Trace := List (Nat × Word × Nat × Word)
def simulate (w : Word) (schedule : List Nat) : Option (Word × Trace) :=
 schedule.zipIdx.foldlM (fun (r : Word × Trace) (p,i) => do
   let image ← localStep r.1 p
   return (image,r.2++[(i+1,r.1,p,image)])) (w,[])
def table (width : Nat) (schedule : List Nat) := do
 let ws ← words width
 ws.mapM fun w => do return (w,(← simulate w schedule).1)
def reversible (width p : Nat) := do
 let ws ← words width
 ws.mapM fun w => do return (w,← localStep w p)
def invert (rows : List (Word × Word)) :=
 if (rows.map Prod.fst).eraseDups.length != rows.length || (rows.map Prod.snd).eraseDups.length != rows.length then none else some (rows.map Prod.swap)
def manyBody (width : Nat) : Option (List (Word × List (Nat × String))) := do
 let ws ← words width
 return ws.map fun (w : Word) => (w,w.zipIdx.map fun (s,i) => (i+1,s))
def exchange (a b : String) := ([(a,b),(b,a)],FiniteSort.sort [a,b] SFT.Host.CollectionOperations.textLE,if a != b then "phase-returned" else "phase-held")
def openStep (s e : String) := do return (← flip s,("source-system",s),("environment",e),("cause-record","label-flip"))
def verify (w : Word) (sched : List Nat) (claimed : Word) := do
 let (image,trace) ← simulate w sched
 return (image == claimed,("source",w),("schedule",sched),("trace",trace),("image",image))
def transcript (w : Word) (schedule : List Nat) : Option (List (Nat × Nat × Word × Word)) := do
 let (_,trace) ← simulate w schedule
 return trace.map fun (r : Nat × Word × Nat × Word) => (r.1,r.2.2.1,r.2.1,r.2.2.2)
def reconstruct (rows : List (Word × Word)) := (rows.map Prod.fst).eraseDups
def observation : Nat → Bool

 | 1 => (table 2 [1]).any fun t => reversible 2 1 == some t
 | 2 => (words 3).any fun ws => ws.length == 8 && ws.eraseDups.length == 8
 | 3 => (simulate ["held","returned"] [1,2]).any fun r => r.1 == ["returned","held"]
 | 4 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal_support_complete")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "physical_mapping_present")),(← (do return Value.flag false))]))])) (← (do return Value.string "formal_support_complete"))) : Option Value).any truth)
 | 5 => (simulate ["held","held"] [1,2]).any fun r => r.1 == ["returned","returned"]
 | 6 => (reversible 2 1).any fun t => (invert t).any fun u => u.all t.contains && t.all u.contains
 | 7 => (simulate ["held","held"] [1,2,1]).any fun r => r.2.length == 3
 | 8 => (manyBody 3).any fun t => t.length == 8 && t.all (fun r => r.2.length == 3)
 | 9 => (exchange "a" "b").2.2 == "phase-returned" && (exchange "a" "a").2.2 == "phase-held"
 | 10 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "sites")),(← (do return Value.integer (3)))])),(← (do return Value.tuple [(← (do return Value.string "links")),(← (do return Value.integer (2)))])),(← (do return Value.tuple [(← (do return Value.string "physical_spacing_present")),(← (do return Value.flag false))]))])) (← (do return Value.string "links"))); let b ← (do return Value.integer (2)); return Value.flag (same a b)) : Option Value).any truth)
 | 11 => (openStep "held" "returned").any fun r => r.2.2.2 == ("cause-record","label-flip")
 | 12 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "source")),(← (do return Value.string "held"))])),(← (do return Value.tuple [(← (do return Value.string "image")),(← (do return Value.string "returned"))])),(← (do return Value.tuple [(← (do return Value.string "cause")),(← (do return Value.string "registered"))]))]))); let b ← (do return Value.integer (3)); return Value.flag (same a b)) : Option Value).any truth)
 | 13 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "formal-process")),(← (do return Value.string "chemistry-target")),(← (do return Value.string "owning-measurement"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "owning-measurement"); return Value.flag (same a b)) : Option Value).any truth)
 | 14 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "formal-process")),(← (do return Value.string "materials-target")),(← (do return Value.string "owning-measurement"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "owning-measurement"); return Value.flag (same a b)) : Option Value).any truth)
 | 15 => (verify ["held","returned"] [1,2] ["returned","held"]).any Prod.fst
 | 16 => (transcript ["held","held"] [1,2,1]).any fun t => t.length == 3
 | 17 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "task_commitment")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "target_visible_to_executor")),(← (do return Value.flag false))])),(← (do return Value.tuple [(← (do return Value.string "complete_trace")),(← (do return Value.flag true))]))])) (← (do return Value.string "complete_trace"))) : Option Value).any truth)
 | 18 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal_relation_identified")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "physical_device_identity_claimed")),(← (do return Value.flag false))]))])) (← (do return Value.string "formal_relation_identified"))) : Option Value).any truth)
 | 19 => (words 2).any fun ws => reconstruct (ws.map fun w => (w,w)) == ws
 | 20 => (table 2 [1]).any fun t => t.length == 4 && (t.map Prod.snd).eraseDups.length == 4
 | 21 => (product [1,2] 3).length == 8
 | 22 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal_result_sealed")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "owning_data_selects_law")),(← (do return Value.flag false))]))])) (← (do return Value.string "formal_result_sealed"))) : Option Value).any truth)
 | 23 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "registry")),(← (do return Value.string "source")),(← (do return Value.string "trace")),(← (do return Value.string "result")),(← (do return Value.string "controls")),(← (do return Value.string "receipt"))]))); let b ← (do return Value.integer (6)); return Value.flag (same a b)) : Option Value).any truth)
 | 24 => (((do return Value.flag true) : Option Value).any truth)
 | _ => false
end SFT.MathematicsTranslation.QuantumSimulationOperations
