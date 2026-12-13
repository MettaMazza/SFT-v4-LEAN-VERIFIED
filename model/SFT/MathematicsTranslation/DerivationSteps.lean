import SFT.MathematicsTranslation.GeneratedLaw
import SFT.Host.KernelRepr
open scoped SFT.Host.KernelRepr
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false

namespace SFT.MathematicsTranslation.DerivationSteps

set_option genInjectivity false in
structure Step where
  name : String
  rule : String
  premises : List String
  checks : List String
  dependencies : List String
  conclusion : String
  deriving BEq, Repr

theorem Step.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Step.mk x0 x1 x2 x3 x4 x5 = Step.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Step.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Step.mk x0 x1 x2 x3 x4 x5 = Step.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Step.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


inductive Kind where
  | reconstruction
  | sourceValidity
  deriving BEq

def terminal : Kind → String
  | .reconstruction => "REGISTERED_NATIVE_PROPOSITION"
  | .sourceValidity => "REGISTERED_SOURCE_VALIDITY_NEGATION"

-- One initial item enters the stack. Each visited step pushes its premises once.
def reachable (graph : List (String × Step)) : Nat → List String → List String → Option (List String)
  | _, [], visited => some visited
  | 0, _::_, _ => none
  | fuel+1, name::rest, visited => do
    if visited.contains name then reachable graph fuel rest visited else
      let step ← graph.lookup name
      reachable graph fuel (step.premises.reverse ++ rest) (name::visited)

def validate (kind : Kind) (allowedRules deps checkIds : List String)
    (steps : List Step) : Except String Unit := do
  if steps.isEmpty then throw "missing proof chain"
  let mut previous : List (String × Step) := []
  let mut used : List String := []
  for s in steps do
    if s.name.isEmpty || (previous.lookup s.name).isSome then throw "missing or duplicate proof-step identity"
    if !allowedRules.contains s.rule then throw (SFT.Host.Utf8Append.append "invalid rule: " s.name)
    if kind == .reconstruction && (SFT.Host.Text.chars s.conclusion).all Char.isWhitespace then throw (SFT.Host.Utf8Append.append "missing conclusion: " s.name)
    if !s.premises.all (fun p => (previous.lookup p).isSome) then throw (SFT.Host.Utf8Append.append "non-topological premise: " s.name)
    if !s.checks.all checkIds.contains then throw (SFT.Host.Utf8Append.append "unknown executable check: " s.name)
    if !s.dependencies.all deps.contains then throw (SFT.Host.Utf8Append.append "unregistered dependency: " s.name)
    if !s.dependencies.isEmpty && s.rule != "dependency_composition" then throw (SFT.Host.Utf8Append.append "dependency outside composition: " s.name)
    used := s.dependencies ++ used
    previous := (s.name,s)::previous
  if !deps.all used.contains then throw "not every registered dependency is used"
  let some last := steps.getLast? | throw "empty chain"
  if (steps.filter (fun s => s.conclusion == terminal kind)).map Step.name != [last.name] then
    throw "registered conclusion must be the unique terminal step"
  let visits := steps.foldl (fun n s => n + s.premises.length) 1
  let some seen := reachable previous visits [last.name] [] | throw "incomplete premise traversal"
  if !steps.all (fun s => seen.contains s.name) then throw "orphaned proof step"
  if kind == .sourceValidity then
    let required := ["validity_assumption","contradiction","negation_introduction","nontransfer"]
    if !required.all (steps.map Step.rule).contains then throw "missing contradiction or nontransfer rule"

end SFT.MathematicsTranslation.DerivationSteps
