import SFT.MathematicsTranslation.FormalComputationObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.FormalRewriteClosure
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation
-- The worklist runs until empty, including for rules that lengthen a word.
partial def explore (rules : List (Word × Word)) (pending seen ends : Language) : Option (Language × Language) :=
 match pending with
 | [] => some (ends,seen)
 | w::ws =>
   if seen.contains w then explore rules ws seen ends else
   let next := rewriteAll w rules
   explore rules (next++ws) (w::seen) (if next.isEmpty then w::ends else ends)

def normalForms (w : Word) (rules : List (Word × Word)) := explore rules [w] [] []

-- Finite returns of the unbounded worklist, keeping the exact order of both lists.
inductive Return (rules : List (Word × Word)) :
    Language → Language → Language → Option (Language × Language) → Prop where
 | done (s e) : Return rules [] s e (some (e,s))
 | skip (w ws s e r) (h : s.contains w = true) (tail : Return rules ws s e r) :
    Return rules (w::ws) s e r
 | visit (w ws s e r) (h : s.contains w = false)
    (tail : Return rules (rewriteAll w rules ++ ws) (w::s)
      (if (rewriteAll w rules).isEmpty then w::e else e) r) :
    Return rules (w::ws) s e r

private theorem searchCons (rs : List (Word × Word)) (k : Nat) (w : Word) (ws s e : Language) :
    search rs (k+1) (w::ws) s e = if s.contains w then search rs k ws s e else
      search rs k (rewriteAll w rs ++ ws) (w::s) (if (rewriteAll w rs).isEmpty then w::e else e) := rfl
 
theorem preservesTrace (rules : List (Word × Word)) (fuel : Nat) (pending seen ends : Language)
    (result : Language × Language) (h : search rules fuel pending seen ends = some result) :
    Return rules pending seen ends (some result) := by
 induction fuel generalizing pending seen ends with
 | zero =>
   cases pending with
   | nil => have e := Option.some.inj h; subst result; exact .done _ _
   | cons w ws => cases h
 | succ fuel ih =>
   cases pending with
   | nil => have e := Option.some.inj h; subst result; exact .done _ _
   | cons w ws =>
     rw [searchCons] at h
     cases mem : seen.contains w with
     | true => rw [mem] at h; exact .skip _ _ _ _ _ mem (ih _ _ _ h)
     | false => rw [mem] at h; exact .visit _ _ _ _ _ mem (ih _ _ _ h)

theorem finiteTrace (rules : List (Word × Word)) (p s e : Language) (r : Option (Language × Language))
    (h : Return rules p s e r) : ∃ fuel result, r = some result ∧ search rules fuel p s e = some result := by
 induction h with
 | done s e => exact ⟨0,_,rfl,rfl⟩
 | skip w ws s e r h _ ih =>
   obtain ⟨k,x,hr,hk⟩ := ih
   exact ⟨k+1,x,hr,by rw [searchCons,h]; exact hk⟩
 | visit w ws s e r h _ ih =>
   obtain ⟨k,x,hr,hk⟩ := ih
   exact ⟨k+1,x,hr,by rw [searchCons,h]; exact hk⟩

theorem deterministic (rules : List (Word × Word)) (p s e : Language) (r t : Option (Language × Language))
    (h : Return rules p s e r) (k : Return rules p s e t) : r = t := by
 induction h with
 | done => cases k; rfl
 | skip w ws s e r h _ ih =>
   cases k with
   | skip _ _ _ _ _ _ tail => exact ih tail
   | visit _ _ _ _ _ g _ => rw [h] at g; cases g
 | visit w ws s e r h _ ih =>
   cases k with
   | skip _ _ _ _ _ g _ => rw [h] at g; cases g
   | visit _ _ _ _ _ _ tail => exact ih tail

theorem completeSearch (w : Word) (rules : List (Word × Word)) (result : Language × Language)
    (h : normal w rules = some result) : Return rules [w] [] [] (some result) :=
  preservesTrace rules _ [w] [] [] result h

theorem frozenResult (w : Word) (rules : List (Word × Word)) (h : (normal w rules).isSome = true) :
    ∀ r, Return rules [w] [] [] r ↔ r = normal w rules := by
  have full : Return rules [w] [] [] (normal w rules) := by
    cases e : normal w rules with
    | none => rw [e] at h; cases h
    | some r => exact completeSearch w rules r e
  exact fun _ => ⟨fun k => deterministic _ _ _ _ _ _ k full,fun eq => eq.symm ▸ full⟩

theorem exchangeRule : ∀ r, Return [(["a","b"],["b","a"])] [["a","b","a","b"]] [] [] r ↔
 r = normal ["a","b","a","b"] [(["a","b"],["b","a"])] :=
  frozenResult _ _ (by decide +kernel)
theorem contractionRule : ∀ r, Return [(["a","a"],["a"])] [["a","a","a"]] [] [] r ↔
 r = normal ["a","a","a"] [(["a","a"],["a"])] :=
  frozenResult _ _ (by decide +kernel)
end SFT.MathematicsTranslation.FormalRewriteClosure
