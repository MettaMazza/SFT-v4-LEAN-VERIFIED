import Init.Data.Rat.Basic
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic

namespace SFT.MathematicsTranslation.ExactTeacherPartition

abbrev Distribution := List (Option Rat)
abbrev Objective := Nat × Option Rat

def binary32Positive (bits : Int) : Except String (Option Rat) := do
  if bits < 0 || bits ≥ 2^32 then throw "binary32 record is outside its exact bit carrier"
  let word := bits.toNat
  let sign := word / 2^31
  let exponent : Nat := (word / 2^23) % 256
  let fraction := word % 2^23
  if sign != 0 || exponent == 255 then throw "teacher masses must be finite nonnegative observation records"
  if exponent == 0 && fraction == 0 then return none
  let significand := if exponent == 0 then fraction else 2^23 + fraction
  let power : Int := if exponent == 0 then -149 else (exponent : Int) - 127 - 23
  if power ≥ 0 then return some ((significand * 2^power.toNat : Nat) : Rat)
  return some ((significand : Rat) / ((2^(-power).toNat : Nat) : Rat))

def partition (records : List Int) : Except String Distribution := do
  let parts ← records.mapM binary32Positive
  let present := parts.filterMap id
  if present.isEmpty then throw "teacher partition contains no observed positive part"
  let whole := present.foldl (·+·) 0
  let normalized := parts.map fun p => p.map (· / whole)
  if (normalized.filterMap id).foldl (·+·) 0 != 1 then throw "teacher observation parts do not compose to One"
  return normalized

def disagreement (l r : Distribution) : Except String Objective := do
  if l.length != r.length || l.isEmpty then throw "distribution comparison requires equal complete supports"
  let differences := (l.zip r).filterMap fun (a,b) =>
    match a,b with
    | none, y => y
    | x, none => x
    | some x, some y => if x == y then none else some (if x > y then x-y else y-x)
  if differences.isEmpty then return (0,none)
  return (differences.length,some (differences.foldl (·+·) 0))

def objectiveLess (l r : Objective) : Bool :=
  match l.2,r.2 with
  | none, b => b.isSome
  | some _, none => false
  | some x, some y => if x != y then decide (x < y) else decide (l.1 < r.1)

def successors (current : Objective) (candidates : List (String × Objective)) :
    Except String (List String) := do
  if candidates.isEmpty || (candidates.map Prod.fst).eraseDups.length != candidates.length then
    throw "update candidates require a complete unique identity ledger"
  let best := candidates.tail.foldl
    (fun prev r => if objectiveLess r.2 prev then r.2 else prev) candidates.head!.2
  let tied := (candidates.filter (fun r => r.2 == best)).map Prod.fst
  return if objectiveLess best current then tied else []

set_option genInjectivity false in
inductive ArtifactValue where
  | identity (name : String)
  | ledger (rows : List (String × Objective))
  | names (rows : List String)

theorem ArtifactValue.identity.inj {a c} (h : ArtifactValue.identity a = ArtifactValue.identity c) : a = c := by
  cases h
  rfl

theorem ArtifactValue.identity.inj_iff {a c} : ArtifactValue.identity a = ArtifactValue.identity c ↔ a = c := by
  constructor
  · exact ArtifactValue.identity.inj
  · rintro rfl
    rfl

theorem ArtifactValue.ledger.inj {a c} (h : ArtifactValue.ledger a = ArtifactValue.ledger c) : a = c := by
  cases h
  rfl

theorem ArtifactValue.ledger.inj_iff {a c} : ArtifactValue.ledger a = ArtifactValue.ledger c ↔ a = c := by
  constructor
  · exact ArtifactValue.ledger.inj
  · rintro rfl
    rfl

theorem ArtifactValue.names.inj {a c} (h : ArtifactValue.names a = ArtifactValue.names c) : a = c := by
  cases h
  rfl

theorem ArtifactValue.names.inj_iff {a c} : ArtifactValue.names a = ArtifactValue.names c ↔ a = c := by
  constructor
  · exact ArtifactValue.names.inj
  · rintro rfl
    rfl

def witnesses : Except String (List Bool) := do
  let teacher ← partition [0x3E800000,0x3F000000,0x3E800000]
  let student ← partition [0x3F000000,0x3E800000,0x3E800000]
  let improvedA : Distribution := [some (3/8),some (3/8),some (1/4)]
  let improvedB := improvedA
  let worsened : Distribution := [some (5/8),some (1/8),some (1/4)]
  let current ← disagreement student teacher
  let candidates := [("held-direction", ← disagreement improvedA teacher),
    ("returned-direction", ← disagreement worsened teacher),
    ("parallel-held-direction", ← disagreement improvedB teacher),
    ("unchanged",current)]
  let tied ← successors current candidates
  let noDescent ← successors current [("unchanged",current)]
  let artifact : List (String × ArtifactValue) := [
    ("model_identity",.identity "student-successor"), ("parent_identity",.identity "student-parent"),
    ("objective_ledger",.ledger candidates), ("retained_tied_successors",.names tied)]
  let keys := artifact.map Prod.fst
  return [(← binary32Positive 0x3F000000) == some (1/2),
    teacher == [some (1/4),some (1/2),some (1/4)],
    (teacher.filterMap id).foldl (·+·) 0 == 1, current == (2,some (1/2)),
    tied == ["held-direction","parallel-held-direction"], noDescent.isEmpty,
    !keys.contains "teacher" && !keys.contains "teacher_runtime"]

end SFT.MathematicsTranslation.ExactTeacherPartition
