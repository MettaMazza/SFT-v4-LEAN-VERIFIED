import SFT.Host.ListIndex
import SFT.MathematicsTranslation.FiniteLiteral
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumLimitWitnesses
open SFT.MathematicsTranslation.FiniteLiteral
def labels := ["held","returned"]
def words : Nat → List (List String)
 | 0 => [[]]
 | k+1 => labels.flatMap fun x => (words k).map (x :: ·)
def support := words 2
def flip := support.map fun w => (w,[(if (SFT.Host.ListIndex.get! w 0) == "held" then "returned" else "held"),(SFT.Host.ListIndex.get! w 1)])
def correlated := [["held","held"],["returned","returned"]]
def component (relations : List String) : Nat → Bool

 | 1 => (((do let a ← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "held")),(← (do return Value.string "returned"))]))]); let b ← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "held")),(← (do return Value.string "returned"))]))]); return Value.flag (same a b)) : Option Value).any truth)
 | 2 => (flip.map Prod.snd).eraseDups.length == 4
 | 3 => support.length == support.eraseDups.length && support.eraseDups.length == 4
 | 4 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "selected")),(← (do return Value.string "support")),(← (do return Value.string "closed")),(← (do return Value.string "phase"))]))); let b ← (do return Value.integer (4)); return Value.flag (same a b)) : Option Value).any truth)
 | 5 => ((flip.reverse.lookup ["held","held"]).bind (fun w => flip.reverse.lookup w)) == some ["held","held"]
 | 6 => ([(1,2),(2,4),(3,6)] : List (Nat × Nat)).all fun (d,r) => decide (r ≤ d*2)
 | 7 => (((do let v ← (do let a ← (do return Value.tuple [(← (do return Value.string "held"))]); let b ← (do return Value.tuple [(← (do return Value.string "held"))]); return Value.flag (same a b)); if truth v then (do let a ← (do return Value.string "phase-held"); let b ← (do return Value.string "phase-returned"); return Value.flag (!(same a b))) else some v) : Option Value).any truth)
 | 8 => let full := labels.flatMap fun a => labels.map fun b => [a,b]; !(correlated.all full.contains && full.all correlated.contains)
 | 9 => (((do let v ← (do let a ← (do length (← (do return setOf [(← (do return Value.string "phase-held")),(← (do return Value.string "phase-returned"))]))); let b ← (do return Value.integer (2)); return Value.flag (same a b)); if truth v then (do let a ← (do length (← (do return setOf [(← (do return Value.tuple [(← (do return Value.string "held"))]))]))); let b ← (do return Value.integer (1)); return Value.flag (same a b)) else some v) : Option Value).any truth)
 | 10 => (labels.filter (· != "held")).length == 1
 | 11 => (if "halts" == "halts" then "continues" else "halts") == "continues"
 | 12 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "embedded_classical_boundary")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "total_decider")),(← (do return Value.flag false))]))])) (← (do return Value.string "embedded_classical_boundary"))) : Option Value).any truth)
 | 13 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "finite_proof_system")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "total_self_truth")),(← (do return Value.flag false))]))])) (← (do return Value.string "finite_proof_system"))) : Option Value).any truth)
 | 14 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "finite_transition")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "oracle")),(← (do return Value.flag false))]))])) (← (do return Value.string "finite_transition"))) : Option Value).any truth)
 | 15 => [1,2,3,4].all fun w => (words w).length == 2^w
 | 16 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "bounded")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "unrestricted")),(← (do return Value.flag false))]))])) (← (do return Value.string "unrestricted"))); let b ← (do return Value.flag false); return Value.flag (same a b)) : Option Value).any truth)
 | 17 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "formal")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "device_timing")),(← (do return Value.flag false))]))])) (← (do return Value.string "formal"))) : Option Value).any truth)
 | 18 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "2t+1")),(← (do return Value.flag false))])) (← (do return Value.integer (0)))); let b ← (do return Value.string "2t+1"); return Value.flag (same a b)) : Option Value).any truth)
 | 19 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "energy")),(← (do return Value.string "timing")),(← (do return Value.string "geometry")),(← (do return Value.string "control")),(← (do return Value.string "temperature"))]))); let b ← (do return Value.integer (5)); return Value.flag (same a b)) : Option Value).any truth)
 | 20 => (((do let a ← (do atKey (← (do return Value.tuple [(← (do return Value.string "formal")),(← (do return Value.string "target")),(← (do return Value.string "measurement"))])) (← (do match (← (do return Value.integer (1))) with | Value.integer n => some (Value.integer (-n)) | _ => none))); let b ← (do return Value.string "measurement"); return Value.flag (same a b)) : Option Value).any truth)
 | 21 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "premise")),(← (do return Value.string "candidate")),(← (do return Value.string "control")),(← (do return Value.string "measurement")),(← (do return Value.string "adverse"))]))); let b ← (do return Value.integer (5)); return Value.flag (same a b)) : Option Value).any truth)
 | 22 => relations.length == 22
 | _ => false
end SFT.MathematicsTranslation.QuantumLimitWitnesses
