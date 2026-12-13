import SFT.Historical.Phase
namespace HistoricalDerivation
open HistoricalPhase SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

set_option genInjectivity false in
structure Orbit where
  start : Nat
  period : Nat
  states : List Part

theorem Orbit.mk.inj {x0 x1 x2 y0 y1 y2} (h : Orbit.mk x0 x1 x2 = Orbit.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Orbit.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Orbit.mk x0 x1 x2 = Orbit.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Orbit.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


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

set_option genInjectivity false in
inductive Proof where
 | unit
 | hypothesis (x : Part)
 | fold (a : Proof)
 | take (a b : Proof)

theorem _root_.HistoricalDerivation.Proof.hypothesis.inj : ∀ {x x_1 : SFT.Foundation.ExactPartCarrier.Part},
  HistoricalDerivation.Proof.hypothesis x = HistoricalDerivation.Proof.hypothesis x_1 → x = x_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalDerivation.Proof.hypothesis.inj_iff : ∀ (x x_1 : SFT.Foundation.ExactPartCarrier.Part),
  HistoricalDerivation.Proof.hypothesis x = HistoricalDerivation.Proof.hypothesis x_1 ↔ x = x_1 := by
  intros
  constructor
  · exact HistoricalDerivation.Proof.hypothesis.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalDerivation.Proof.fold.inj : ∀ {a a_1 : HistoricalDerivation.Proof},
  HistoricalDerivation.Proof.fold a = HistoricalDerivation.Proof.fold a_1 → a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalDerivation.Proof.fold.inj_iff : ∀ (a a_1 : HistoricalDerivation.Proof),
  HistoricalDerivation.Proof.fold a = HistoricalDerivation.Proof.fold a_1 ↔ a = a_1 := by
  intros
  constructor
  · exact HistoricalDerivation.Proof.fold.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalDerivation.Proof.take.inj : ∀ {a b a_1 b_1 : HistoricalDerivation.Proof},
  HistoricalDerivation.Proof.take a b = HistoricalDerivation.Proof.take a_1 b_1 → a = a_1 ∧ b = b_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalDerivation.Proof.take.inj_iff : ∀ (a b a_1 b_1 : HistoricalDerivation.Proof),
  HistoricalDerivation.Proof.take a b = HistoricalDerivation.Proof.take a_1 b_1 ↔ a = a_1 ∧ b = b_1 := by
  intros
  constructor
  · exact HistoricalDerivation.Proof.take.inj
  · rintro ⟨rfl, rfl⟩
    rfl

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
set_option genInjectivity false in
inductive Event where
 | zero | subtract | negate
 | call (name : String)
 | moduleName (root : String)
 | attribute (name : String)
 | assign (name : String)
 | other

theorem _root_.HistoricalDerivation.Event.call.inj : ∀ {name name_1 : String}, HistoricalDerivation.Event.call name = HistoricalDerivation.Event.call name_1 → name = name_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalDerivation.Event.call.inj_iff : ∀ (name name_1 : String), HistoricalDerivation.Event.call name = HistoricalDerivation.Event.call name_1 ↔ name = name_1 := by
  intros
  constructor
  · exact HistoricalDerivation.Event.call.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalDerivation.Event.moduleName.inj : ∀ {root root_1 : String},
  HistoricalDerivation.Event.moduleName root = HistoricalDerivation.Event.moduleName root_1 → root = root_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalDerivation.Event.moduleName.inj_iff : ∀ (root root_1 : String),
  HistoricalDerivation.Event.moduleName root = HistoricalDerivation.Event.moduleName root_1 ↔ root = root_1 := by
  intros
  constructor
  · exact HistoricalDerivation.Event.moduleName.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalDerivation.Event.attribute.inj : ∀ {name name_1 : String},
  HistoricalDerivation.Event.attribute name = HistoricalDerivation.Event.attribute name_1 → name = name_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalDerivation.Event.attribute.inj_iff : ∀ (name name_1 : String),
  HistoricalDerivation.Event.attribute name = HistoricalDerivation.Event.attribute name_1 ↔ name = name_1 := by
  intros
  constructor
  · exact HistoricalDerivation.Event.attribute.inj
  · rintro rfl
    rfl

theorem _root_.HistoricalDerivation.Event.assign.inj : ∀ {name name_1 : String},
  HistoricalDerivation.Event.assign name = HistoricalDerivation.Event.assign name_1 → name = name_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.HistoricalDerivation.Event.assign.inj_iff : ∀ (name name_1 : String),
  HistoricalDerivation.Event.assign name = HistoricalDerivation.Event.assign name_1 ↔ name = name_1 := by
  intros
  constructor
  · exact HistoricalDerivation.Event.assign.inj
  · rintro rfl
    rfl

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
