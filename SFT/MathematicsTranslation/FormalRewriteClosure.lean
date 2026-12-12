import SFT.MathematicsTranslation.FormalComputationObservations
namespace SFT.MathematicsTranslation.FormalRewriteClosure
open FormalComputation
-- The worklist runs until empty, including for rules that lengthen a word.
def explore (rules : List (Word × Word)) (pending seen ends : Language) : Option (Language × Language) :=
 match pending with
 | [] => some (ends,seen)
 | w::ws =>
   if seen.contains w then explore rules ws seen ends else
   let next := rewriteAll w rules
   explore rules (next++ws) (w::seen) (if next.isEmpty then w::ends else ends)
partial_fixpoint
theorem preservesTrace (rules : List (Word × Word)) (fuel : Nat) (pending seen ends : Language)
    (result : Language × Language) (h : search rules fuel pending seen ends = some result) :
    explore rules pending seen ends = some result := by
 induction fuel generalizing pending seen ends with
 | zero =>
   cases pending with
   | nil => rw [explore]; exact h
   | cons w ws => simp [search] at h
 | succ fuel ih =>
   cases pending with
   | nil => rw [explore]; exact h
   | cons w ws =>
     rw [explore]
     simp only [search] at h
     by_cases mem : seen.contains w = true
     · simpa only [mem,if_true] using ih ws seen ends (by simpa only [mem,if_true] using h)
     · simp only [mem,if_false] at h ⊢
       exact ih _ _ _ h
def normalForms (w : Word) (rules : List (Word × Word)) := explore rules [w] [] []
theorem completeSearch (w : Word) (rules : List (Word × Word)) (result : Language × Language)
    (h : normal w rules = some result) : normalForms w rules = some result :=
  preservesTrace rules _ [w] [] [] result h
theorem frozenResult (w : Word) (rules : List (Word × Word)) (h : (normal w rules).isSome = true) :
    normalForms w rules = normal w rules := by
 cases e : normal w rules with
 | none => simp [e] at h
 | some r => exact completeSearch w rules r e
theorem exchangeRule :
 normalForms ["a","b","a","b"] [(["a","b"],["b","a"])] =
 normal ["a","b","a","b"] [(["a","b"],["b","a"])] :=
  frozenResult _ _ (by decide +kernel)
theorem contractionRule :
 normalForms ["a","a","a"] [(["a","a"],["a"])] =
 normal ["a","a","a"] [(["a","a"],["a"])] :=
  frozenResult _ _ (by decide +kernel)
end SFT.MathematicsTranslation.FormalRewriteClosure
