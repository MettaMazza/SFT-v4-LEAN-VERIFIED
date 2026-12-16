import SFT.Computation.LearningOptimization
namespace SFT.Computation.ComputationalInduction
open SFT.Computation.Inference SFT.Computation.LearningOptimization
open SFT.Mathematics.DiscreteObjects
open SFT.Foundation.Count.TraceDerivation
abbrev Model := LearningOptimization.Model

def alternatives (m : Model) : List Hypothesis := retained m.evidence m.hypotheses
def minimalRules (m : Model) : List String := optima m
def successorTest (h : Hypothesis) (next : Evidence) : Bool := has h.2 next
def extendEvidence (m : Model) (next : Evidence) : Model := {m with evidence := m.evidence ++ [next]}

theorem successorMeaning (h : Hypothesis) (next : Evidence) : successorTest h next = true ↔ next ∈ h.2 := hasIff _ _
theorem alternativeMeaning (m : Model) (h : Hypothesis) : h ∈ alternatives m ↔
    h ∈ m.hypotheses ∧ ∀ e, e ∈ m.evidence → e ∈ h.2 := retainedMeaning _ _ _
theorem nextAlternatives (m : Model) (next : Evidence) (h : Hypothesis) :
    h ∈ alternatives (extendEvidence m next) ↔ h ∈ alternatives m ∧ next ∈ h.2 := by
  constructor
  · intro held
    have p := (alternativeMeaning _ _).mp held
    refine ⟨(alternativeMeaning _ _).mpr ⟨p.1,fun e member => p.2 e (memAppendLeft _ _ _ member)⟩,?_⟩
    exact p.2 next (memAppendRight _ _ _ (.head _))
  · intro held
    have p := (alternativeMeaning _ _).mp held.1
    apply (alternativeMeaning _ _).mpr
    refine ⟨p.1,?_⟩
    intro e member
    cases memAppendCases _ _ _ member with
    | inl old => exact p.2 e old
    | inr fresh =>
      cases fresh with
      | head => exact held.2
      | tail _ absent => cases absent

theorem falsifiedSuccessor (m : Model) (next : Evidence) (h : Hypothesis) (absent : next ∉ h.2) :
    h ∉ alternatives (extendEvidence m next) := fun held => absent ((nextAlternatives _ _ _).mp held).2

theorem minimalityMeaning (m : Model) (name : String) : name ∈ minimalRules m ↔
    name ∈ feasible m ∧ ∀ better, ¬ (better,name) ∈ m.objective := exactOptima _ _

set_option genInjectivity false in
structure SuccessorCertificate (h : Hypothesis) where
  generated : Nat → Evidence
  base : generated 0 ∈ h.2
  step : ∀ n, generated n ∈ h.2 → generated (n+1) ∈ h.2

theorem SuccessorCertificate.mk.inj {h : SFT.Computation.Inference.Hypothesis} {generated : Nat → SFT.Computation.Inference.Evidence} {base : generated 0 ∈ Prod.snd h} {step : ∀ (n : Nat), generated n ∈ Prod.snd h → generated (n + 1) ∈ Prod.snd h} {generated_1 : Nat → SFT.Computation.Inference.Evidence} {base_1 : generated_1 0 ∈ Prod.snd h} {step_1 : ∀ (n : Nat), generated_1 n ∈ Prod.snd h → generated_1 (n + 1) ∈ Prod.snd h} (h : SuccessorCertificate.mk generated base step = SuccessorCertificate.mk generated_1 base_1 step_1) :
    generated = generated_1 := by
  cases h
  exact rfl

theorem SuccessorCertificate.mk.inj_iff {h : SFT.Computation.Inference.Hypothesis} {generated : Nat → SFT.Computation.Inference.Evidence} {base : generated 0 ∈ Prod.snd h} {step : ∀ (n : Nat), generated n ∈ Prod.snd h → generated (n + 1) ∈ Prod.snd h} {generated_1 : Nat → SFT.Computation.Inference.Evidence} {base_1 : generated_1 0 ∈ Prod.snd h} {step_1 : ∀ (n : Nat), generated_1 n ∈ Prod.snd h → generated_1 (n + 1) ∈ Prod.snd h} :
    SuccessorCertificate.mk generated base step = SuccessorCertificate.mk generated_1 base_1 step_1 ↔ generated = generated_1 := by
  constructor
  · exact SuccessorCertificate.mk.inj
  · rintro h0
    cases h0
    rfl


theorem generatedContinuation (h : Hypothesis) (certificate : SuccessorCertificate h) (n : Nat) :
    certificate.generated n ∈ h.2 := by
  induction n with
  | zero => exact certificate.base
  | succ n ih => exact certificate.step n ih
theorem grammarExtension (first second : Model)
    (sameEvidence : first.evidence = second.evidence)
    (support : ∀ h, h ∈ first.hypotheses → h ∈ second.hypotheses)
    (h : Hypothesis) (held : h ∈ alternatives first) : h ∈ alternatives second := by
  have p := (alternativeMeaning _ _).mp held
  apply (alternativeMeaning _ _).mpr
  refine ⟨support h p.1,?_⟩
  intro e member
  exact p.2 e (sameEvidence ▸ member)
end SFT.Computation.ComputationalInduction
