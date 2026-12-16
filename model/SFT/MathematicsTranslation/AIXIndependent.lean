import SFT.Host.RationalArithmetic
import SFT.Chemistry.HandoffSource
import Init.Data.Rat.Basic

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AIXIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def exactPartition (scores : List Rat) : Option (List Rat) := do
  let least ← scores.min?
  let masses := scores.map fun score => 1 + score - least
  let whole := masses.foldl (·+·) 0
  return masses.map (· / whole)

abbrev AttentionRow := List Nat × List Rat × Rat

def attention (tokens : List Rat) : Option (List AttentionRow) :=
  tokens.zipIdx.mapM fun (query,target) => do
    let sources := List.range (target+1)
    let values ← sources.mapM fun source => (tokens.drop source).head?
    let weights ← exactPartition (values.map (query * ·))
    let out := (weights.zip values).foldl (fun acc (w,v) => acc + w*v) 0
    return (sources,weights,out)

def attentionChecks : Option (List Bool) := do
  let initial : List Rat := [1,-1/2]
  let before ← attention initial
  let after ← attention (initial ++ [3/2])
  let m : Rat := 3/2
  let held := (1+m)/(2+m)
  let returned := 1/(2+m)
  return [before == after.take before.length,
    after.zipIdx.all fun (r,i) => r.1 == List.range (i+1),
    after.all fun r => r.2.1.foldl (·+·) 0 == 1,
    (← exactPartition [-1,1/2]) == [2/7,5/7],
    held+returned == 1]

-- Python's equality comparison accepts integer 0 and 1 in a decisions
-- dictionary. Its separate "is True" controls require a boolean.
def decisionValue : Value → Option Int
  | .boolean b => some (if b then 1 else 0)
  | .integer i => some i
  | _ => none

def isTrue : Value → Bool
  | .boolean b => b
  | _ => false

def controlKinds := ["false_premise","tampered_source","tampered_artifact","boundary"]

def reconstruct (claim : String) (domains : List (String × String))
    (operational : List Bool) (sealedDoc : Value) : Except String Value := do
  let coordinates := domains.foldl (fun acc (a,b) =>
    acc.flatMap fun xs => [xs ++ [a],xs ++ [b]]) ([[]] : List (List String))
  let generated := coordinates.map (SFT.Host.Text.intercalate "__")
  let survivor := SFT.Host.Text.intercalate "__" (domains.map Prod.snd)
  let census ← field sealedDoc "census"
  let received ← (← rows census "candidates").mapM fun r => str r "candidate_id"
  let mut decisions : List (String × Option Int) := []
  for row in ← rows sealedDoc "decisions" do
    let key ← str row "candidate_id"
    let value := decisionValue (← field row "survives")
    decisions := (key,value) :: decisions.filter (fun r => r.1 != key)
  let controls ← rows sealedDoc "controls"
  let closure ← field sealedDoc "closure"
  let validate : Except String Bool := do
    if (← str sealedDoc "claim_id") != claim || received != generated then return false
    if decisionValue (← field census "expected_cardinality") != some (.ofNat generated.length) ||
       generated.length != 256 || received.eraseDups.length != generated.length then return false
    if decisions.length != generated.eraseDups.length || !generated.all (fun k =>
      decisions.lookup k == some (some (if k == survivor then (1 : Int) else 0))) then return false
    if decisions.foldl (fun acc r => acc + r.2.getD 0) 0 != 1 then return false
    if (← str closure "scope") != "depth_independent" then return false
    if !isTrue (← field closure "minimality_passed") then return false
    if !isTrue (← field closure "named_shape_uniqueness_passed") then return false
    let kinds ← controls.mapM fun row => str row "kind"
    if !kinds.all controlKinds.contains || !controlKinds.all kinds.contains then return false
    for row in controls do
      if !isTrue (← field row "passed") then return false
    return operational.all id
  let passed ← validate
  let certificate := Value.object [("claim_id",.text claim),
    ("generated_cardinality",.integer (.ofNat generated.length)),
    ("unique_survivor",if passed then .text survivor else .null),
    ("closure",if passed then .text "depth_independent" else .null),
    ("operational_reconstruction",.array (operational.map Value.boolean))]
  return Value.object [("validated_seal_hash",← field sealedDoc "seal_hash"),
    ("recomputed_from_declared_inputs",.boolean true),("passed",.boolean passed),
    ("certificate",certificate)]

def attentionClaim := "SFT-COMP-AIX-CAUSAL-ATTENTION-TRANSFORMER-001"
def attentionDomains : List (String × String) := [
  ("sampled-token-context","complete-ordered-token-position-support"),
  ("opaque-attention-score","exact-source-bound-q-k-v-projections"),
  ("numerical-future-mask","structural-predecessor-only-support"),
  ("sampled-or-truncated-attention","complete-exact-causal-attention-partition"),
  ("collapsed-or-unidentified-heads","identity-retaining-multihead-contraction"),
  ("result-only-layer","exact-normalize-residual-gate-block-trace"),
  ("fixed-context-demonstration","append-position-and-layer-successor"),
  ("imported-transformer-runtime-or-weights","no-imported-runtime-weight-or-target-selector")]

def teacherClaim := "SFT-COMP-AIX-EXACT-TEACHER-LEARNING-002"
def teacherDomains : List (String × String) := [
  ("mutable-or-runtime-teacher","frozen-source-bound-external-teacher"),
  ("float-arithmetic-target","exact-bit-record-to-rational-parts"),
  ("top-k-or-truncated-teacher-output","complete-declared-teacher-output-partition"),
  ("mixed-or-migrating-data-roles","frozen-disjoint-data-role-ledgers"),
  ("floating-surrogate-or-hidden-weight","exact-complete-disagreement-ledger"),
  ("gradient-or-target-selected-update","generated-exact-update-candidate-grammar"),
  ("winner-only-or-overwritten-history","strict-descent-tie-adverse-lineage-ledger"),
  ("copied-weight-runtime-teacher-or-training-generalization","teacher-free-artifact-and-sealed-unseen-boundary")]

def validateAttention (sealedDoc : Value) : Except String Value := do
  let some checks := attentionChecks | throw "empty attention partition"
  reconstruct attentionClaim attentionDomains checks sealedDoc

def dyadic (bits : Int) : Except String (Option Rat) := do
  if bits < 0 || bits / (2^31) != 0 then throw "invalid teacher mass"
  let word := bits.toNat
  let exponent : Nat := (word / 2^23) % 256
  let fraction := word % 2^23
  if exponent == 255 then throw "invalid teacher mass"
  if exponent == 0 && fraction == 0 then return none
  let significand := if exponent == 0 then fraction else 2^23 + fraction
  let power : Int := if exponent == 0 then -149 else (exponent : Int) - 150
  if power ≥ 0 then return some ((significand * 2^power.toNat : Nat) : Rat)
  return some ((significand : Rat) / ((2^(-power).toNat : Nat) : Rat))

abbrev Masses := List (Option Rat)
abbrev Score := Nat × Option Rat

def teacherPartition (bits : List Int) : Except String Masses := do
  let raw ← bits.mapM dyadic
  let whole := (raw.filterMap id).foldl (·+·) 0
  return raw.map fun x => x.map (· / whole)

def discrepancy (a b : Masses) : Score :=
  let rows := (a.zip b).filterMap fun (l,r) =>
    let x := l.getD 0
    let y := r.getD 0
    if x == y then none else some (if x < y then y-x else x-y)
  (rows.length,if rows.isEmpty then none else some (rows.foldl (·+·) 0))

-- Python's tuple minimum first compares the number of disagreements.
def teacherChecks : Except String (List Bool) := do
  let teacher ← teacherPartition [0x3E800000,0x3F000000,0x3E800000]
  let student ← teacherPartition [0x3F000000,0x3E800000,0x3E800000]
  let improved : Masses := [some (3/8),some (3/8),some (1/4)]
  let current := discrepancy student teacher
  let better := discrepancy improved teacher
  let candidates := [("held",better),("parallel-held",better),("unchanged",current)]
  let scores := candidates.filterMap fun (_,n,r) => r.map fun v => (n,v)
  let some first := scores.head? | throw "empty objective minimum"
  let best := scores.tail.foldl (fun best s =>
    if s.1 < best.1 || (s.1 == best.1 && s.2 < best.2) then s else best) first
  let tied := (candidates.filter (fun c => c.2 == (best.1,some best.2))).map Prod.fst
  -- Tuple punctuation and rational/integer representations cannot contain "teacher".
  let fields := [["student-successor"],["student-parent"],tied,candidates.map Prod.fst]
  return [(← dyadic 0x3F000000) == some (1/2),
    teacher == [some (1/4),some (1/2),some (1/4)],
    (teacher.filterMap id).foldl (·+·) 0 == 1, current == (2,some (1/2)),
    better == (2,some (1/4)) && better.2.any (fun x => current.2.any fun y => decide (x < y)),
    tied == ["held","parallel-held"], fields.all fun field => field.all fun s => !(SFT.Host.Text.contains s "teacher")]

def validateTeacher (sealedDoc : Value) : Except String Value := do
  reconstruct teacherClaim teacherDomains (← teacherChecks) sealedDoc

end SFT.MathematicsTranslation.AIXIndependent
