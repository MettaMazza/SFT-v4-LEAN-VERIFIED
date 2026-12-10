import SFT.Historical.Phase
namespace HistoricalDerivation
open HistoricalPhase SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

structure Orbit where
  start : Nat
  period : Nat
  states : List Part

def indexOf (v : Part) : List Part → Option Nat
 | [] => none
 | x::xs => if unison x v then some 0 else (indexOf v xs).map Nat.succ

def visit : Nat → Part → List Part → Option Orbit
 | 0,_,_ => none
 | n+1,x,seen =>
   let v := foldPart x
   match indexOf v seen with
   | some i => some ⟨i,seen.length-i,seen⟩
   | none => visit n v (seen ++ [v])

/-- Look for the first repeated state, excluding its duplicate from the trace. -/
def orbit (x : Part) (fuel : Nat := 1500000) := visit fuel x [x]

def summary (x : Part) (fuel : Nat) := (orbit x fuel).map fun o => (o.start,o.period,o.states.length)

-- The historical search can introduce a verified orbit as a hypothesis.
-- This separate relation states exactly what the hypothesis-free rules derive.
inductive Pure : Part → Prop where
 | unit : Pure one
 | fold : Pure a → Pure (foldPart a)
 | rotate : Pure a → Pure b → Pure (rotate a b)
 | take : Pure a → Pure b → takePart a b = .ok c → Pure c

theorem onlyOne (h : Pure x) : x=one := by
 induction h with
 | unit => rfl
 | fold _ ih => rw [ih]; rfl
 | rotate _ _ i j => rw [i,j]; rfl
 | take _ _ t i j => rw [i,j] at t; cases t

inductive Proof where
 | unit
 | hypothesis (x : Part)
 | fold (a : Proof)
 | take (a b : Proof)

def verify (fuel : Nat) : Proof → Option Part
 | .unit => some one
 | .hypothesis x => if (orbit x fuel).isSome then some x else none
 | .fold a => (verify fuel a).map foldPart
 | .take a b => do (takePart (← verify fuel a) (← verify fuel b)).toOption

theorem controls :
 summary R(13,80) 7=none ∧ summary R(13,80) 8=some (4,4,8) ∧
 summary R(1,4) 3=some (2,1,3) ∧ summary one 1=some (0,1,1) ∧
 verify 8 (.take .unit .unit)=none ∧
 verify 8 (.hypothesis R(13,80))=some R(13,80) ∧
 verify 7 (.hypothesis R(13,80))=none ∧
 verify 8 (.take (.hypothesis R(1,2)) (.fold (.hypothesis R(3,5))))=some R(3,10) := by
 repeat' first | constructor | rfl

-- Event names correspond to the Python AST visitor. The caller supplies parsed
-- node kinds. False is distinct from a numeric zero. Calls use the final name.
inductive Event where
 | zero | subtract | negate
 | call (name : String)
 | moduleName (root : String)
 | attribute (name : String)
 | assign (name : String)
 | other

def allowed (core : Bool) : Event → Bool
 | .zero => false
 | .subtract | .negate => core
 | .call n => !["sqrt","sin","cos","tan","log","exp","asin","acos","atan","sinh","cosh","tanh",
    "eval","exec","globals","locals","__import__","getattr","setattr","delattr"].contains n
 | .moduleName n => core || !["math","cmath","numpy","scipy","sys","os","importlib","builtins"].contains n
 | .attribute n => core || !["__dict__","__globals__","__code__","__func__","__self__","__module__"].contains n
 | .assign n => core || !["verify_value","verify_hypothesis_orbit","fold","take","cast_out","ONE","SmithianValue"].contains n
 | .other => true

def gate (basename : String) (events : List Event) (core := false) :=
 events.all (allowed (core || ["core.py","proof.py","test_sftoe.py"].contains basename))

theorem gateControls :
 gate "example.py" [.moduleName "fractions",.call "fold",.call "take",.other]=true ∧
 gate "example.py" [.subtract]=false ∧ gate "example.py" [.negate]=false ∧
 gate "example.py" [.assign "ONE"]=false ∧ gate "example.py" [.moduleName "math"]=false ∧
 gate "example.py" [.attribute "__dict__"]=false ∧
 gate "proof.py" [.subtract,.negate,.moduleName "math",.assign "ONE"]=true ∧
 gate "core.py" [.zero]=false ∧ gate "test_sftoe.py" [.call "eval"]=false := by
 repeat' first | constructor | rfl
end HistoricalDerivation
