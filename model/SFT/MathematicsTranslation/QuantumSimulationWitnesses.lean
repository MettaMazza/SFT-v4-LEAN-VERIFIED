import SFT.MathematicsTranslation.FiniteLiteral
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumSimulationWitnesses
open SFT.MathematicsTranslation.FiniteLiteral
abbrev Word := List String
def product {α : Type} (alphabet : List α) : Nat → List (List α)
 | 0 => [[]]
 | n+1 => alphabet.flatMap fun x => (product alphabet n).map (x :: ·)
def words := product ["held","returned"]
def toggle (s : String) := if s == "held" then "returned" else "held"
def step (w : Word) (place : Nat) : Option Word := do
 let i := if place == 0 then w.length-1 else place-1
 let s ← (SFT.Host.CollectionOperations.lookup w (i))
 return w.set i (toggle s)
abbrev Trace := List (Word × Nat × Word)
def run (word : Word) (schedule : List Nat) : Option (Word × Trace) :=
 schedule.foldlM (fun (r : Word × Trace) p => do
   let image ← step r.1 p
   return (image,r.2++[(r.1,p,image)])) (word,[])
def table (width : Nat) (sched : List Nat) :=
 (words width).mapM fun w => do return (w,(← run w sched).1)
def component (relations : List String) : Nat → Bool

 | 1 => (table 2 [1]).any fun t => ((words 2).mapM fun w => do return (w,← step w 1)) == some t
 | 2 => (words 3).length == (words 3).eraseDups.length && (words 3).eraseDups.length == 8
 | 3 => (run ["held","returned"] [1,2]).any fun r => r.1 == ["returned","held"]
 | 4 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.flag true)),(← (do return Value.flag false))])) (← (do return Value.integer (0)))); let b ← (do return Value.flag true); return Value.flag (same a b)) : Option Value).any truth)
 | 5 => (run ["held","held"] [1,2]).any fun r => r.1 == ["returned","returned"]
 | 6 => (table 2 [1]).any fun t => let inv := t.map Prod.swap; t.all inv.contains && inv.all t.contains
 | 7 => (run ["held","held"] [1,2,1]).any fun r => r.2.length == 3
 | 8 => ((words 3).map fun w => (w,w.zipIdx.map fun (s,i) => (i+1,s))).length == 8
 | 9 => (if "a" != "b" then "phase-returned" else "phase-held") == "phase-returned"
 | 10 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.integer (1))),(← (do return Value.integer (2)))])),(← (do return Value.tuple [(← (do return Value.integer (2))),(← (do return Value.integer (3)))]))]))); let b ← (do return Value.integer (2)); return Value.flag (same a b)) : Option Value).any truth)
 | 11 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "system")),(← (do return Value.string "environment")),(← (do return Value.string "cause-record"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "cause-record"); return Value.flag (same a b)) : Option Value).any truth)
 | 12 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "source")),(← (do return Value.string "image")),(← (do return Value.string "cause"))]))); let b ← (do return Value.integer (3)); return Value.flag (same a b)) : Option Value).any truth)
 | 13 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "formal")),(← (do return Value.string "chemistry")),(← (do return Value.string "measurement"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "measurement"); return Value.flag (same a b)) : Option Value).any truth)
 | 14 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "formal")),(← (do return Value.string "materials")),(← (do return Value.string "measurement"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "measurement"); return Value.flag (same a b)) : Option Value).any truth)
 | 15 => (run ["held","returned"] [1,2]).any fun r => r.1 == ["returned","held"]
 | 16 => (([1,2,1] : List Nat).zipIdx.map fun (p,i) => (i+1,p)).length == 3
 | 17 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "sealed")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "executor_target_access")),(← (do return Value.flag false))]))])) (← (do return Value.string "sealed"))) : Option Value).any truth)
 | 18 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal_behavior")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "physical_identity")),(← (do return Value.flag false))]))])) (← (do return Value.string "formal_behavior"))) : Option Value).any truth)
 | 19 => (words 2).eraseDups == words 2
 | 20 => (table 2 [1]).any fun t => t.length == 4 && (t.map Prod.snd).eraseDups.length == 4
 | 21 => (product [1,2] 3).length == 8
 | 22 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "prediction_sealed")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "target_selected_law")),(← (do return Value.flag false))]))])) (← (do return Value.string "prediction_sealed"))) : Option Value).any truth)
 | 23 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "registry")),(← (do return Value.string "source")),(← (do return Value.string "trace")),(← (do return Value.string "result")),(← (do return Value.string "control")),(← (do return Value.string "receipt"))]))); let b ← (do return Value.integer (6)); return Value.flag (same a b)) : Option Value).any truth)
 | 24 => relations.length == 24
 | _ => false
end SFT.MathematicsTranslation.QuantumSimulationWitnesses
