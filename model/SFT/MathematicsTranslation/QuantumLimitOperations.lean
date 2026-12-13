import SFT.MathematicsTranslation.FiniteLiteral
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumLimitOperations
open SFT.MathematicsTranslation.FiniteLiteral
abbrev Word := List String
def product : Nat → List Word
 | 0 => [[]]
 | k+1 => ["held","returned"].flatMap fun a => (product k).map (a :: ·)
def words (width : Nat) : Option (List Word) := if width < 1 then none else some (product width)
set_option genInjectivity false in
structure State where
 word : Word
 support : List Word
 phase : String

theorem State.mk.inj {x0 x1 x2 y0 y1 y2} (h : State.mk x0 x1 x2 = State.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem State.mk.inj_iff {x0 x1 x2 y0 y1 y2} : State.mk x0 x1 x2 = State.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def embed (word : Word) := (State.mk word [word] "phase-held", word)
def classical := (embed ["held","returned"]).1
def flipFirst (w : Word) : Option Word := do
 let s ← w.head?
 return (if s == "held" then "returned" else "held") :: w.tail
def reversible (width : Nat) := do
 let ws ← words width
 let rows ← ws.mapM fun w => do return (w,← flipFirst w)
 if (rows.map Prod.snd).eraseDups.length != rows.length then none else some rows
def observe (ws : List Word) (phase : String) (selected : Word) :=
 if !ws.contains selected then none else some (selected,ws,phase,ws.filter (· != selected))
def factorable (support : List Word) : Option Bool := do
 let l ← support.mapM fun row => (SFT.Host.CollectionOperations.lookup row (0))
 let r ← support.mapM fun row => (SFT.Host.CollectionOperations.lookup row (1))
 let cross := l.eraseDups.flatMap fun x => r.eraseDups.map fun y => [x,y]
 return support.all cross.contains && cross.all support.contains
def phasePair := [State.mk ["held"] [["held"]] "phase-held",State.mk ["held"] [["held"]] "phase-returned"]
def negateAnswer (s : String) := if s == "halts" then "continues" else "halts"
def observation : Nat → Bool

 | 1 => classical.support == [classical.word] && classical.phase == "phase-held"
 | 2 => (reversible 2).any fun t => t.length == 4 && (t.map Prod.snd).eraseDups.length == 4
 | 3 => (words 2).any fun ws => ws.length == 4 && ws.eraseDups == ws
 | 4 => (words 1).any fun ws => (observe ws "phase-held" ["held"]).any fun r => r.1 == ["held"]
 | 5 => (reversible 2).any fun t => ((t.reverse.lookup ["held","held"]).bind (fun w => t.reverse.lookup w)) == some ["held","held"]
 | 6 => ([(1,2),(2,4),(3,6)] : List (Nat × Nat)).all fun (d,r) => decide (r ≤ d*2)
 | 7 => ((do let a ← (SFT.Host.CollectionOperations.lookup phasePair (0)); let b ← (SFT.Host.CollectionOperations.lookup phasePair (1)); return a.word == b.word && a.phase != b.phase) : Option Bool) == some true
 | 8 => factorable [["held","held"],["returned","returned"]] == some false && (words 2 >>= factorable) == some true
 | 9 => (phasePair.map State.phase).eraseDups.length == 2 && (phasePair.map State.word).eraseDups.length == 1
 | 10 => (words 1).any fun ws => (observe ws "phase-held" ["held"]).any fun r => r.2.2.2.length == 1
 | 11 => negateAnswer "halts" == "continues" && negateAnswer "continues" == "halts"
 | 12 => negateAnswer (negateAnswer "halts") == "halts"
 | 13 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "proof_system_finite")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "self_truth_total")),(← (do return Value.flag false))]))])) (← (do return Value.string "proof_system_finite"))) : Option Value).any truth)
 | 14 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "finite_transition_process")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "unregistered_oracle")),(← (do return Value.flag false))]))])) (← (do return Value.string "finite_transition_process"))) : Option Value).any truth)
 | 15 => [1,2,3,4].all fun w => (words w).any fun ws => ws.length == 2^w
 | 16 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "tested_depths")),(← (do return Value.tuple [(← (do return Value.integer (1))),(← (do return Value.integer (2))),(← (do return Value.integer (3)))]))])),(← (do return Value.tuple [(← (do return Value.string "unrestricted_claim")),(← (do return Value.flag false))]))])) (← (do return Value.string "unrestricted_claim"))); let b ← (do return Value.flag false); return Value.flag (same a b)) : Option Value).any truth)
 | 17 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal_resource_separation")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "device_timing_present")),(← (do return Value.flag false))]))])) (← (do return Value.string "formal_resource_separation"))) : Option Value).any truth)
 | 18 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal_width_law")),(← (do return Value.string "2t+1"))])),(← (do return Value.tuple [(← (do return Value.string "hardware_threshold_present")),(← (do return Value.flag false))]))])) (← (do return Value.string "formal_width_law"))); let b ← (do return Value.string "2t+1"); return Value.flag (same a b)) : Option Value).any truth)
 | 19 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "energy")),(← (do return Value.string "timing")),(← (do return Value.string "geometry")),(← (do return Value.string "control")),(← (do return Value.string "temperature"))]))); let b ← (do return Value.integer (5)); return Value.flag (same a b)) : Option Value).any truth)
 | 20 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "sealed-formal-law")),(← (do return Value.string "physical-target-identity")),(← (do return Value.string "blind-measurement"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "blind-measurement"); return Value.flag (same a b)) : Option Value).any truth)
 | 21 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "premise")),(← (do return Value.string "candidate")),(← (do return Value.string "control")),(← (do return Value.string "measurement")),(← (do return Value.string "adverse-row"))]))); let b ← (do return Value.integer (5)); return Value.flag (same a b)) : Option Value).any truth)
 | 22 => (((do return Value.flag true) : Option Value).any truth)
 | _ => false
end SFT.MathematicsTranslation.QuantumLimitOperations
