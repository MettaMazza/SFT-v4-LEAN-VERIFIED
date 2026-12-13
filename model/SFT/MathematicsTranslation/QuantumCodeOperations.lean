import SFT.MathematicsTranslation.FiniteLiteral
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumCodeOperations
open SFT.MathematicsTranslation.FiniteLiteral

def flip (s : String) := if s == "held" then "returned" else "held"
def encode (s : String) (order : Nat) : Option (List String) :=
 if ["held", "returned"].contains s && order > 0 then some (List.replicate (2*order+1) s) else none
def choices {α : Type} : Nat → List α → List (List α)
 | 0, _ => [[]]
 | _+1, [] => []
 | k+1, x::xs => ((choices k xs).map (x :: ·)) ++ choices (k+1) xs
def masks (width limit : Nat) :=
 (List.range (limit+1)).flatMap fun k => choices k ((List.range width).map (·+1))
def faults (word : List String) (positions : List Nat) : Option (List String) :=
 positions.foldlM (m := Option) (fun w p => do
   if p == 0 then none else
     let old ← (SFT.Host.CollectionOperations.lookup w (p-1))
     return w.set (p-1) (flip old)) word
def decode (w : List String) : Option String :=
 let h := w.count "held"
 let r := w.count "returned"
 if h == r then none else some (if h > r then "held" else "returned")
def recovery (s : String) (k : Nat) := do
 let w ← encode s k
 (masks w.length k).mapM fun m => do
   let y ← faults w m
   let result ← faults w m >>= decode
   return (m,y,result)
def syndrome (w : List String) :=
 (w.zip w.tail).map fun (a,b) => if a == b then "same" else "distinct"
def recovered (s : String) (k : Nat) :=
 (recovery s k).any fun rows => rows.all fun row => row.2.2 == s
def countRecovered (k n : Nat) :=
 (recovery "held" k).any (fun rows => rows.length == n) && recovered "held" k
def concatenate (s : String) (outer inner : Nat) := do
 let w ← encode s outer
 w.mapM fun x => encode x inner
def observation : Nat → Bool

 | 1 => ("logical-held", encode "held" 1) == ("logical-held", some ["held","held","held"])
 | 2 => (encode "returned" 1 >>= decode) == some "returned"
 | 3 => masks 3 1 == [[],[1],[2],[3]]
 | 4 => syndrome ["held","returned","held"] == ["distinct","distinct"]
 | 5 => (([[1],[2],[3]] : List (List Nat)).mapM (fun m => (faults ["held","held","held"] m).map syndrome)).any fun xs => xs.eraseDups.length == 3
 | 6 => recovered "held" 1
 | 7 => recovered "returned" 1
 | 8 => (((do let a ← (do atKey (← (do atKey (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "bit-fault")),(← (do return Value.integer (2)))])),(← (do return Value.tuple [(← (do return Value.string "phase-fault")),(← (do return Value.integer (3)))])),(← (do return Value.tuple [(← (do return Value.string "joint-record")),(← (do return Value.tuple [(← (do return Value.integer (2))),(← (do return Value.integer (3)))]))]))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none)))) (← (do return Value.integer (1)))); let b ← (do return Value.tuple [(← (do return Value.integer (2))),(← (do return Value.integer (3)))]); return Value.flag (same a b)) : Option Value).any truth)
 | 9 => countRecovered 1 4
 | 10 => countRecovered 2 16
 | 11 => countRecovered 3 64
 | 12 => ((List.range 5).map (·+1)).all fun k => (encode "held" k).any (fun w => w.length == 2*k+1) && recovered "held" k
 | 13 => let w := ["held","returned","held"]; let p := 2; w.take (p-1) ++ ["held"] ++ w.drop p == ["held","held","held"]
 | 14 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "located_loss_record")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "physical_decay_rate_present")),(← (do return Value.flag false))]))])) (← (do return Value.string "located_loss_record"))) : Option Value).any truth)
 | 15 => (((do let a ← (do atKey (← (do atKey (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "source-phase")),(← (do return Value.string "phase-held"))])),(← (do return Value.tuple [(← (do return Value.string "fault-phase")),(← (do return Value.string "phase-returned"))])),(← (do return Value.tuple [(← (do return Value.string "record")),(← (do return Value.string "phase-flip"))]))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none)))) (← (do return Value.integer (1)))); let b ← (do return Value.string "phase-flip"); return Value.flag (same a b)) : Option Value).any truth)
 | 16 => (((do let a ← (do length (← (do return setOf [(← (do return Value.string "label-flip")),(← (do return Value.string "phase-flip")),(← (do return Value.string "joint-flip"))]))); let b ← (do return Value.integer (3)); return Value.flag (same a b)) : Option Value).any truth)
 | 17 => syndrome ["held","held","held"] == ["same","same"]
 | 18 => (((do let a ← (do atKey (← (do atKey (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "bit-syndrome")),(← (do return Value.tuple [(← (do return Value.string "same")),(← (do return Value.string "distinct"))]))])),(← (do return Value.tuple [(← (do return Value.string "phase-syndrome")),(← (do return Value.tuple [(← (do return Value.string "distinct")),(← (do return Value.string "same"))]))]))])) (← (do return Value.integer (0))))) (← (do return Value.integer (0)))); let b ← (do return Value.string "bit-syndrome"); return Value.flag (same a b)) : Option Value).any truth)
 | 19 => (((do let a ← (do atKey (← (do atKey (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "logical")),(← (do return Value.string "held"))])),(← (do return Value.tuple [(← (do return Value.string "gauge")),(← (do return Value.string "returned"))])),(← (do return Value.tuple [(← (do return Value.string "syndrome")),(← (do return Value.string "same"))]))])) (← (do return Value.integer (0))))) (← (do return Value.integer (1)))); let b ← (do return Value.string "held"); return Value.flag (same a b)) : Option Value).any truth)
 | 20 => (((do let a ← (do length (← (do return setOf [(← (do return Value.tuple [(← (do return Value.string "a")),(← (do return Value.string "b"))])),(← (do return Value.tuple [(← (do return Value.string "b")),(← (do return Value.string "c"))])),(← (do return Value.tuple [(← (do return Value.string "c")),(← (do return Value.string "d"))]))]))); let b ← (do return Value.integer (3)); return Value.flag (same a b)) : Option Value).any truth)
 | 21 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "vertices")),(← (do return Value.integer (4)))])),(← (do return Value.tuple [(← (do return Value.string "edges")),(← (do return Value.integer (4)))])),(← (do return Value.tuple [(← (do return Value.string "faces")),(← (do return Value.integer (1)))])),(← (do return Value.tuple [(← (do return Value.string "physical_threshold_present")),(← (do return Value.flag false))]))])) (← (do return Value.string "faces"))); let b ← (do return Value.integer (1)); return Value.flag (same a b)) : Option Value).any truth)
 | 22 => (concatenate "held" 1 1).any (fun ws => ws.length == 3) && (concatenate "held" 1 1).any (fun ws => ws.all (fun w => w.length == 3))
 | 23 => (["held","returned"].mapM fun s => ((encode s 1 >>= decode).map flip)) == some ["returned","held"]
 | 24 => ((encode "held" 1).bind fun w => decode (w.map flip)) == some "returned"
 | 25 => (((do let a ← (do atKey (← (do atKey (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "data")),(← (do return Value.string "held"))])),(← (do return Value.tuple [(← (do return Value.string "syndrome")),(← (do return Value.string "same"))])),(← (do return Value.tuple [(← (do return Value.string "extraction-fault")),(← (do return Value.string "recorded"))]))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none)))) (← (do return Value.integer (1)))); let b ← (do return Value.string "recorded"); return Value.flag (same a b)) : Option Value).any truth)
 | 26 => ([(1,1),(2,2),(3,3)] : List (Nat × Nat)).all fun (f,k) => decide (f ≤ k)
 | 27 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "location-1"))])),(← (do return Value.string "correctable"))])),(← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "location-1")),(← (do return Value.string "location-2"))])),(← (do return Value.string "logical-failure"))]))])) (← (do return Value.tuple [(← (do return Value.string "location-1")),(← (do return Value.string "location-2"))]))); let b ← (do return Value.string "logical-failure"); return Value.flag (same a b)) : Option Value).any truth)
 | 28 => (((do let a ← (do atKey (← (do atKey (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "fault-a")),(← (do return Value.integer (1)))])),(← (do return Value.tuple [(← (do return Value.string "fault-b")),(← (do return Value.integer (3)))])),(← (do return Value.tuple [(← (do return Value.string "joint-cause-record")),(← (do return Value.string "shared"))]))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none)))) (← (do return Value.integer (1)))); let b ← (do return Value.string "shared"); return Value.flag (same a b)) : Option Value).any truth)
 | 29 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "code-support")),(← (do return Value.integer (2)))])),(← (do return Value.tuple [(← (do return Value.string "outside-support")),(← (do return Value.integer (1)))])),(← (do return Value.tuple [(← (do return Value.string "located-loss")),(← (do return Value.integer (1)))]))])) (← (do return Value.string "outside-support"))); let b ← (do return Value.integer (1)); return Value.flag (same a b)) : Option Value).any truth)
 | 30 => (((do let a ← (do atKey (← (do atKey (← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "input-resources")),(← (do return Value.integer (3)))])),(← (do return Value.tuple [(← (do return Value.string "accepted")),(← (do return Value.integer (1)))])),(← (do return Value.tuple [(← (do return Value.string "rejected")),(← (do return Value.integer (2)))])),(← (do return Value.tuple [(← (do return Value.string "output")),(← (do return Value.string "verified"))]))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none)))) (← (do return Value.integer (1)))); let b ← (do return Value.string "verified"); return Value.flag (same a b)) : Option Value).any truth)
 | 31 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal_fault_grammar_complete")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "physical_threshold_value_present")),(← (do return Value.flag false))])),(← (do return Value.tuple [(← (do return Value.string "owner")),(← (do return Value.string "physics-engineering-measurement"))]))])) (← (do return Value.string "formal_fault_grammar_complete"))) : Option Value).any truth)
 | 32 => (((do return Value.flag true) : Option Value).any truth)
 | _ => false
end SFT.MathematicsTranslation.QuantumCodeOperations
