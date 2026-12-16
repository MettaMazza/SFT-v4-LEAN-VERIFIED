import SFT.MathematicsTranslation.FormalComputationReconstruction

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.FormalLambdaSubstitution
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩

set_option genInjectivity false in
inductive Term where
  | var (name : String)
  | app (left right : Term)
  | abs (binder : String) (body : Term)
  deriving DecidableEq

theorem Term.var.inj {a0 b0 : String} (h : Term.var a0 = Term.var b0) : a0 = b0 := by cases h; exact rfl
theorem Term.var.inj_iff {a0 b0 : String} : Term.var a0 = Term.var b0 ↔ a0 = b0 := by
  refine ⟨Term.var.inj,?_⟩
  rintro h0
  cases h0
  rfl
theorem Term.app.inj {a0 b0 : Term} {a1 b1 : Term} (h : Term.app a0 a1 = Term.app b0 b1) : a0 = b0 ∧ a1 = b1 := by cases h; exact ⟨rfl,rfl⟩
theorem Term.app.inj_iff {a0 b0 : Term} {a1 b1 : Term} : Term.app a0 a1 = Term.app b0 b1 ↔ a0 = b0 ∧ a1 = b1 := by
  refine ⟨Term.app.inj,?_⟩
  rintro ⟨h0,h1⟩
  cases h0
  cases h1
  rfl
theorem Term.abs.inj {a0 b0 : String} {a1 b1 : Term} (h : Term.abs a0 a1 = Term.abs b0 b1) : a0 = b0 ∧ a1 = b1 := by cases h; exact ⟨rfl,rfl⟩
theorem Term.abs.inj_iff {a0 b0 : String} {a1 b1 : Term} : Term.abs a0 a1 = Term.abs b0 b1 ↔ a0 = b0 ∧ a1 = b1 := by
  refine ⟨Term.abs.inj,?_⟩
  rintro ⟨h0,h1⟩
  cases h0
  cases h1
  rfl
def free : Term → List String
  | .var x => [x]
  | .app l r => (free l ++ free r).eraseDups
  | .abs b body => (free body).filter (· != b)

def rename (old fresh : String) : Term → Term
  | .var x => .var (if x == old then fresh else x)
  | .app l r => .app (rename old fresh l) (rename old fresh r)
  | .abs b body => .abs (if b == old then fresh else b) (rename old fresh body)

def depth : Term → Nat
  | .var _ => 1
  | .app l r => 1 + max (depth l) (depth r)
  | .abs _ body => 1 + depth body

theorem depth_rename (old fresh : String) (t : Term) :
    depth (rename old fresh t) = depth t := by
  induction t with
  | var => rfl
  | app l r a b => rw [rename,depth,depth,a,b]
  | abs x b ih => rw [rename,depth,depth,ih]

private def substDepth (name : String) (replacement : Term) :
    (k : Nat) → (t : Term) → depth t ≤ k → Option Term
  | 0, t, h => by
    have pos : 0 < depth t := by
      cases t <;> rw [depth] <;> first | exact Nat.zero_lt_succ _ | exact Nat.lt_of_lt_of_le (Nat.zero_lt_succ 0) (Nat.le_add_right _ _)
    exact (Nat.not_lt_of_ge h pos).elim
  | _+1, .var x, _ => some (if x == name then replacement else .var x)
  | k+1, .app l r, h => do
    have bounds : depth l ≤ k ∧ depth r ≤ k := by
      rw [depth,Nat.one_add] at h
      have a := Nat.le_of_succ_le_succ h
      rw [Nat.max_def] at a
      split at a
      next e => exact ⟨Nat.le_trans e a,a⟩
      next e => exact ⟨a,Nat.le_trans (Nat.le_of_not_le e) a⟩
    return .app (← substDepth name replacement k l bounds.1) (← substDepth name replacement k r bounds.2)
  | k+1, .abs b body, h => do
    have a : depth body ≤ k := by rw [depth,Nat.one_add] at h; exact Nat.le_of_succ_le_succ h
    if b == name then return .abs b body
    if (free replacement).contains b then
      let used := free body ++ free replacement ++ [name]
      let fresh ← ["u","v","w","z"].find? (fun x => !used.contains x)
      return .abs fresh (← substDepth name replacement k (rename b fresh body) (by rw [depth_rename]; exact a))
    return .abs b (← substDepth name replacement k body a)
def subst (name : String) (replacement : Term) (t : Term) : Option Term :=
  substDepth name replacement (depth t) t (Nat.le_refl _)

def observation := subst "x" (.var "y") (.abs "y" (.var "x")) == some (.abs "u" (.var "y"))

def independent :=
  let used := ["x"] ++ ["y"]
  (["u","v","w"].find? fun x => !used.contains x) == some "u" && ["y"].contains "y"

end SFT.MathematicsTranslation.FormalLambdaSubstitution
