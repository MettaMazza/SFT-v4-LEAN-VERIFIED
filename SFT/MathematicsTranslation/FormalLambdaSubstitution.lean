import SFT.MathematicsTranslation.FormalComputationReconstruction

namespace SFT.MathematicsTranslation.FormalLambdaSubstitution

inductive Term where
  | var (name : String)
  | app (left right : Term)
  | abs (binder : String) (body : Term)
  deriving DecidableEq, Repr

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
  induction t <;> simp_all [rename, depth]

def subst (name : String) (replacement : Term) (t : Term) : Option Term :=
  match t with
  | .var x => some (if x == name then replacement else t)
  | .app l r => return .app (← subst name replacement l) (← subst name replacement r)
  | .abs b body => do
    if b == name then return t
    if (free replacement).contains b then
      let used := free body ++ free replacement ++ [name]
      let fresh ← ["u","v","w","z"].find? (fun x => !used.contains x)
      return .abs fresh (← subst name replacement (rename b fresh body))
    return .abs b (← subst name replacement body)
termination_by depth t
decreasing_by all_goals simp [depth, depth_rename] <;> omega

def observation := subst "x" (.var "y") (.abs "y" (.var "x")) == some (.abs "u" (.var "y"))

def independent :=
  let used := ["x"] ++ ["y"]
  (["u","v","w"].find? fun x => !used.contains x) == some "u" && ["y"].contains "y"

end SFT.MathematicsTranslation.FormalLambdaSubstitution
