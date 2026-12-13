import SFT.Host.ListIndex
import SFT.MathematicsTranslation.FiniteSort
import SFT.MathematicsTranslation.FiniteLiteral
set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.QuantumLearningWitnesses
open SFT.MathematicsTranslation.FiniteLiteral
abbrev Word := List String
def domain : List Word := [["held"],["returned"]]
def labels := ["held","returned"]
def support := labels.flatMap fun a => labels.map fun b => [a,b]
def hypotheses := support.map domain.zip
def identity : List (Word × String) := [((SFT.Host.ListIndex.get! domain 0),"held"),((SFT.Host.ListIndex.get! domain 1),"returned")]
def component (relations : List String) : Nat → Bool

 | 1 => (identity.map Prod.fst).eraseDups.length == 2
 | 2 => ((SFT.Host.ListIndex.get! domain 0).zipIdx.map fun (s,i) => (i+1,s)) == [(1,"held")]
 | 3 => support.length == support.eraseDups.length && support.eraseDups.length == 4
 | 4 => hypotheses.length == hypotheses.eraseDups.length && hypotheses.eraseDups.length == 4
 | 5 => (support.map fun w => w.zipIdx.map fun (s,i) => (i+1,s)).eraseDups.length == 4
 | 6 => (["held","returned"].zip ["held","held"]).countP (fun (a,b) => a == b) == 1
 | 7 => identity.reverse.lookup ["returned"] == some "returned"
 | 8 => ((support.map fun w => (w,w.count "held")).getLast?.map Prod.snd) == some 0
 | 9 => support.eraseDups == support
 | 10 => labels.all fun l => (support.filter fun w => w.head? == some l).length == 2
 | 11 => (FiniteSort.sort ([(1,2),(2,1)] : List (Nat × Nat)) (fun a b => decide (a.2 > b.2 ∨ (a.2 = b.2 ∧ a.1 ≤ b.1)))).head? == some (1,2)
 | 12 => (hypotheses.map fun h => identity.countP fun (s,t) => h.reverse.lookup s == some t).max? == some 2
 | 13 => (((do let a ← (do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "settings")),(← (do return Value.integer (4)))])),(← (do return Value.tuple [(← (do return Value.string "fitted")),(← (do return Value.flag false))]))])) (← (do return Value.string "settings"))); let b ← (do return Value.integer (4)); return Value.flag (same a b)) : Option Value).any truth)
 | 14 => (((do let a ← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "returned"))])),(← (do return Value.string "flip-first"))]); let b ← (do return Value.tuple [(← (do return Value.tuple [(← (do return Value.string "held"))])),(← (do return Value.string "flip-first"))]); return Value.flag (!(same a b))) : Option Value).any truth)
 | 15 => ([((1 : Nat),(SFT.Host.ListIndex.get! identity 0)), (2,(SFT.Host.ListIndex.get! identity 1))]).length == 2
 | 16 => identity.length == 2
 | 17 => (domain.mapM fun w => do return (w,← identity.reverse.lookup w)).any fun (rows : List (Word × String)) => rows.length == 2
 | 18 => (((do atKey (← (do return Value.mapping [(← (do return Value.tuple [(← (do return Value.string "sealed")),(← (do return Value.flag true))])),(← (do return Value.tuple [(← (do return Value.string "opened_after")),(← (do return Value.flag true))]))])) (← (do return Value.string "opened_after"))) : Option Value).any truth)
 | 19 => [true,true,true].all id
 | 20 => (((do let a ← (do length (← (do return Value.tuple [(← (do return Value.string "input")),(← (do return Value.string "feature")),(← (do return Value.string "hypothesis")),(← (do return Value.string "branch")),(← (do return Value.string "observation"))]))); let b ← (do return Value.integer (5)); return Value.flag (same a b)) : Option Value).any truth)
 | 21 => support.all fun w => w == (w.toArray.toList)
 | 22 => relations.length == 22
 | _ => false
end SFT.MathematicsTranslation.QuantumLearningWitnesses
