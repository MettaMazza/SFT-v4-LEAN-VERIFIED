import SFT.MathematicsTranslation.FiniteLiteral
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumCodeWitnesses
open SFT.MathematicsTranslation.FiniteLiteral

def flip (x : String) := if x == "held" then "returned" else "held"
def combinations : Nat → List Nat → List (List Nat)
 | 0, _ => [[]]
 | _+1, [] => []
 | k+1, x::xs => ((combinations k xs).map (x :: ·)) ++ combinations (k+1) xs
def masks (width order : Nat) :=
 (List.range (order+1)).flatMap fun k => combinations k ((List.range width).map (·+1))
def recover (order : Nat) :=
 let source := List.replicate (2*order+1) "held"
 let rows := (masks source.length order).map fun mask =>
   let word := mask.foldl (fun (w : List String) place => w.modify (place-1) flip) source
   decide (word.count "held" > word.count "returned")
 rows.all id
def component (relations : List String) : Nat → Bool

 | 1 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "logical")),(← (do return Value.tuple [(← (do return Value.string "held")),(← (do return Value.string "held")),(← (do return Value.string "held"))]))])) (← (do return Value.integer (0)))); let b ← (do return Value.string "logical"); return Value.flag (same a b)) : Option Value).any truth)
 | 2 => (((do let a ← (do return Value.string "returned"); let b ← (do return Value.string "returned"); return Value.flag (same a b)) : Option Value).any truth)
 | 3 => masks 3 1 == [[],[1],[2],[3]]
 | 4 => (((do let a ← (do return Value.tuple [(← (do return Value.string "same")),(← (do return Value.string "distinct"))]); let b ← (do return Value.tuple [(← (do return Value.string "same")),(← (do return Value.string "same"))]); return Value.flag (!(same a b))) : Option Value).any truth)
 | 5 => (((do let a ← (do length (← (do return setOf [(← (do return Value.tuple [(← (do return Value.string "d1"))])),(← (do return Value.tuple [(← (do return Value.string "d2"))])),(← (do return Value.tuple [(← (do return Value.string "d3"))]))]))); let b ← (do return Value.integer (3)); return Value.flag (same a b)) : Option Value).any truth)
 | 6 => recover 1
 | 7 => recover 1
 | 8 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "bit")),(← (do return Value.string "phase")),(← (do return Value.string "joint"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "joint"); return Value.flag (same a b)) : Option Value).any truth)
 | 9 => (masks 3 1).length == 4 && recover 1
 | 10 => (masks 5 2).length == 16 && recover 2
 | 11 => (masks 7 3).length == 64 && recover 3
 | 12 => ((List.range 5).map (·+1)).all recover
 | 13 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "held")),(← (do return Value.string "held")),(← (do return Value.string "held"))])) (← (do return Value.integer (1)))); let b ← (do return Value.string "held"); return Value.flag (same a b)) : Option Value).any truth)
 | 14 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "loss")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "rate")),(← (do return Value.flag false))]))])) (← (do return Value.string "loss"))) : Option Value).any truth)
 | 15 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "source-phase")),(← (do return Value.string "fault-phase")),(← (do return Value.string "record"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "record"); return Value.flag (same a b)) : Option Value).any truth)
 | 16 => (((do let a ← (do length (← (do return setOf [(← (do return Value.string "label")),(← (do return Value.string "phase")),(← (do return Value.string "joint"))]))); let b ← (do return Value.integer (3)); return Value.flag (same a b)) : Option Value).any truth)
 | 17 => (((do let a ← (do return Value.tuple [(← (do return Value.string "same")),(← (do return Value.string "same"))]); let b ← (do return Value.tuple [(← (do return Value.string "same")),(← (do return Value.string "same"))]); return Value.flag (same a b)) : Option Value).any truth)
 | 18 => (((do let a ← (do return Value.tuple [(← (do return Value.string "bit-syndrome")),(← (do return Value.string "phase-syndrome"))]); let b ← (do return Value.tuple [(← (do return Value.string "phase-syndrome")),(← (do return Value.string "bit-syndrome"))]); return Value.flag (!(same a b))) : Option Value).any truth)
 | 19 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "logical")),(← (do return Value.string "gauge")),(← (do return Value.string "syndrome"))])) (← (do return Value.integer (0)))); let b ← (do return Value.string "logical"); return Value.flag (same a b)) : Option Value).any truth)
 | 20 => (((do let a ← (do length (← (do return setOf [(← (do return Value.tuple [(← (do return Value.string "a")),(← (do return Value.string "b"))])),(← (do return Value.tuple [(← (do return Value.string "b")),(← (do return Value.string "c"))])),(← (do return Value.tuple [(← (do return Value.string "c")),(← (do return Value.string "d"))]))]))); let b ← (do return Value.integer (3)); return Value.flag (same a b)) : Option Value).any truth)
 | 21 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "v")),(← (do return Value.integer (4)))])),(← (do return Value.tuple [(← (do return Value.string "e")),(← (do return Value.integer (4)))])),(← (do return Value.tuple [(← (do return Value.string "f")),(← (do return Value.integer (1)))]))])) (← (do return Value.string "f"))); let b ← (do return Value.integer (1)); return Value.flag (same a b)) : Option Value).any truth)
 | 22 => ((List.range 3).map fun _ => (List.range 3).map fun _ => "held").length == 3
 | 23 => (["held","held","held"].map flip) == ["returned","returned","returned"]
 | 24 => recover 1
 | 25 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "data")),(← (do return Value.string "syndrome")),(← (do return Value.string "fault-record"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "fault-record"); return Value.flag (same a b)) : Option Value).any truth)
 | 26 => ([(1,1),(2,2),(3,3)] : List (Nat × Nat)).all fun (f,t) => decide (f ≤ t)
 | 27 => (((do let a ← (do length (← (do return setOf [(← (do return Value.tuple [(← (do return Value.string "l1"))])),(← (do return Value.tuple [(← (do return Value.string "l1")),(← (do return Value.string "l2"))]))]))); let b ← (do return Value.integer (2)); return Value.flag (same a b)) : Option Value).any truth)
 | 28 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "fault-a")),(← (do return Value.string "fault-b")),(← (do return Value.string "shared-record"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "shared-record"); return Value.flag (same a b)) : Option Value).any truth)
 | 29 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "code")),(← (do return Value.string "outside")),(← (do return Value.string "located-loss"))])) (← (do return Value.integer (1)))); let b ← (do return Value.string "outside"); return Value.flag (same a b)) : Option Value).any truth)
 | 30 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.integer (3))),(← (do return Value.integer (1))),(← (do return Value.integer (2)))])) (← (do return Value.integer (0)))); let b ← (do return Value.integer (3)); return Value.flag (same a b)) : Option Value).any truth)
 | 31 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "physical-threshold")),(← (do return Value.flag false))]))])) (← (do return Value.string "formal"))) : Option Value).any truth)
 | 32 => relations.length == 32
 | _ => false
end SFT.MathematicsTranslation.QuantumCodeWitnesses
