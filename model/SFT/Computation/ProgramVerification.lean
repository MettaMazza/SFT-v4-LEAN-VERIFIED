import SFT.Computation.CompilationRelation
import SFT.Computation.ProofBoundary
namespace SFT.Computation.ProgramVerification
open SFT.Mathematics LogicForms LogicInference DiscreteObjects GeometryTopology
open SymbolicEvaluation

set_option genInjectivity false in
structure Boundary where
  sourceIdentity : String
  programIdentity : String
  program : Expr
  specification : ProgramCorrectness.Specification
  inputs : List Environment
  premises : List Proposition
  rules : List Rule
  conclusion : Proposition

theorem Boundary.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Boundary.mk x0 x1 x2 x3 x4 x5 x6 x7 = Boundary.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Boundary.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Boundary.mk x0 x1 x2 x3 x4 x5 x6 x7 = Boundary.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Boundary.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


set_option genInjectivity false in
structure ProofObject where
  sourceIdentity : String
  programIdentity : String
  steps : List ProofStep

theorem ProofObject.mk.inj {x0 x1 x2 y0 y1 y2} (h : ProofObject.mk x0 x1 x2 = ProofObject.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem ProofObject.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ProofObject.mk x0 x1 x2 = ProofObject.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact ProofObject.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def bindingCheck (boundary : Boundary) (proof : ProofObject) : Bool :=
  decide (proof.sourceIdentity = boundary.sourceIdentity) && decide (proof.programIdentity = boundary.programIdentity)

def check (boundary : Boundary) (proof : ProofObject) : Bool :=
  bindingCheck boundary proof && (proofIsValid boundary.premises proof.steps boundary.rules &&
    has (afterSteps boundary.premises proof.steps) boundary.conclusion)

theorem bindingMeaning (boundary : Boundary) (proof : ProofObject) : bindingCheck boundary proof = true ↔
    proof.sourceIdentity = boundary.sourceIdentity ∧ proof.programIdentity = boundary.programIdentity := by
  constructor
  · intro h; have p := (andTrue _ _).mp h; exact ⟨of_decide_eq_true p.1,of_decide_eq_true p.2⟩
  · intro h; exact (andTrue _ _).mpr ⟨decide_eq_true h.1,decide_eq_true h.2⟩

theorem exactChecker (boundary : Boundary) (proof : ProofObject) : check boundary proof = true ↔
    proof.sourceIdentity = boundary.sourceIdentity ∧ proof.programIdentity = boundary.programIdentity ∧
    AcceptedTrace boundary.rules boundary.premises proof.steps ∧
    boundary.conclusion ∈ afterSteps boundary.premises proof.steps := by
  constructor
  · intro h
    have a := (andTrue _ _).mp h
    have binding := (bindingMeaning _ _).mp a.1
    have b := (andTrue _ _).mp a.2
    exact ⟨binding.1,binding.2,(checkerIffTrace _ _ _).mp b.1,(hasIff _ _).mp b.2⟩
  · intro h
    exact (andTrue _ _).mpr ⟨(bindingMeaning _ _).mpr ⟨h.1,h.2.1⟩,
      (andTrue _ _).mpr ⟨(checkerIffTrace _ _ _).mpr h.2.2.1,(hasIff _ _).mpr h.2.2.2⟩⟩

-- The registered interpretation retains proofs of rule soundness and premises.
-- A conclusion label alone supplies no correctness proof.
set_option genInjectivity false in
structure Interpretation (boundary : Boundary) where
  meaning : Proposition → Prop
  rulesSound : ∀ record, record ∈ boundary.rules →
    (∀ premise, premise ∈ record.2.1 → meaning premise) → meaning record.2.2
  premisesSound : ∀ premise, premise ∈ boundary.premises → meaning premise
  conclusionMeaning : meaning boundary.conclusion →
    ProgramCorrectness.Correct boundary.inputs boundary.specification boundary.program

theorem Interpretation.mk.inj {boundary : Boundary} {meaning : SFT.Mathematics.LogicForms.Proposition → Prop} {rulesSound : ∀ (record : SFT.Mathematics.LogicInference.Rule), record ∈ Boundary.rules boundary → (∀ (premise : SFT.Mathematics.LogicForms.Proposition), premise ∈ Prod.fst (Prod.snd record) → meaning premise) → meaning (Prod.snd (Prod.snd record))} {premisesSound : ∀ (premise : SFT.Mathematics.LogicForms.Proposition), premise ∈ Boundary.premises boundary → meaning premise} {conclusionMeaning : meaning (Boundary.conclusion boundary) → SFT.Computation.ProgramCorrectness.Correct (Boundary.inputs boundary) (Boundary.specification boundary) (Boundary.program boundary)} {meaning_1 : SFT.Mathematics.LogicForms.Proposition → Prop} {rulesSound_1 : ∀ (record : SFT.Mathematics.LogicInference.Rule), record ∈ Boundary.rules boundary → (∀ (premise : SFT.Mathematics.LogicForms.Proposition), premise ∈ Prod.fst (Prod.snd record) → meaning_1 premise) → meaning_1 (Prod.snd (Prod.snd record))} {premisesSound_1 : ∀ (premise : SFT.Mathematics.LogicForms.Proposition), premise ∈ Boundary.premises boundary → meaning_1 premise} {conclusionMeaning_1 : meaning_1 (Boundary.conclusion boundary) → SFT.Computation.ProgramCorrectness.Correct (Boundary.inputs boundary) (Boundary.specification boundary) (Boundary.program boundary)} (h : Interpretation.mk meaning rulesSound premisesSound conclusionMeaning = Interpretation.mk meaning_1 rulesSound_1 premisesSound_1 conclusionMeaning_1) :
    meaning = meaning_1 := by
  cases h
  exact rfl

theorem Interpretation.mk.inj_iff {boundary : Boundary} {meaning : SFT.Mathematics.LogicForms.Proposition → Prop} {rulesSound : ∀ (record : SFT.Mathematics.LogicInference.Rule), record ∈ Boundary.rules boundary → (∀ (premise : SFT.Mathematics.LogicForms.Proposition), premise ∈ Prod.fst (Prod.snd record) → meaning premise) → meaning (Prod.snd (Prod.snd record))} {premisesSound : ∀ (premise : SFT.Mathematics.LogicForms.Proposition), premise ∈ Boundary.premises boundary → meaning premise} {conclusionMeaning : meaning (Boundary.conclusion boundary) → SFT.Computation.ProgramCorrectness.Correct (Boundary.inputs boundary) (Boundary.specification boundary) (Boundary.program boundary)} {meaning_1 : SFT.Mathematics.LogicForms.Proposition → Prop} {rulesSound_1 : ∀ (record : SFT.Mathematics.LogicInference.Rule), record ∈ Boundary.rules boundary → (∀ (premise : SFT.Mathematics.LogicForms.Proposition), premise ∈ Prod.fst (Prod.snd record) → meaning_1 premise) → meaning_1 (Prod.snd (Prod.snd record))} {premisesSound_1 : ∀ (premise : SFT.Mathematics.LogicForms.Proposition), premise ∈ Boundary.premises boundary → meaning_1 premise} {conclusionMeaning_1 : meaning_1 (Boundary.conclusion boundary) → SFT.Computation.ProgramCorrectness.Correct (Boundary.inputs boundary) (Boundary.specification boundary) (Boundary.program boundary)} :
    Interpretation.mk meaning rulesSound premisesSound conclusionMeaning = Interpretation.mk meaning_1 rulesSound_1 premisesSound_1 conclusionMeaning_1 ↔ meaning = meaning_1 := by
  constructor
  · exact Interpretation.mk.inj
  · rintro h0
    cases h0
    rfl


theorem correctness (boundary : Boundary) (interpretation : Interpretation boundary) (proof : ProofObject)
    (passed : check boundary proof = true) :
    ProgramCorrectness.Correct boundary.inputs boundary.specification boundary.program := by
  have h := (exactChecker _ _).mp passed
  exact interpretation.conclusionMeaning (traceSound _ _ interpretation.rulesSound _ _ h.2.2.1
    interpretation.premisesSound boundary.conclusion h.2.2.2)

theorem completeBoundary (boundary : Boundary) (interpretation : Interpretation boundary) (proof : ProofObject)
    (passed : check boundary proof = true) :
    ProgramCorrectness.certificate boundary.inputs boundary.specification boundary.program = true :=
  (ProgramCorrectness.exactCertificate _ _ _).mpr (correctness boundary interpretation proof passed)

theorem sourceTamperRejected (boundary : Boundary) (proof : ProofObject)
    (changed : proof.sourceIdentity ≠ boundary.sourceIdentity) : check boundary proof ≠ true :=
  fun h => changed ((exactChecker _ _).mp h).1

theorem programTamperRejected (boundary : Boundary) (proof : ProofObject)
    (changed : proof.programIdentity ≠ boundary.programIdentity) : check boundary proof ≠ true :=
  fun h => changed ((exactChecker _ _).mp h).2.1

theorem invalidProofRejected (boundary : Boundary) (proof : ProofObject)
    (invalid : ¬ AcceptedTrace boundary.rules boundary.premises proof.steps) : check boundary proof ≠ true :=
  fun h => invalid ((exactChecker _ _).mp h).2.2.1

theorem missingConclusionRejected (boundary : Boundary) (proof : ProofObject)
    (missing : ¬ boundary.conclusion ∈ afterSteps boundary.premises proof.steps) : check boundary proof ≠ true :=
  fun h => missing ((exactChecker _ _).mp h).2.2.2

theorem identityProof (boundary : Boundary) (held : boundary.conclusion ∈ boundary.premises) :
    check boundary ⟨boundary.sourceIdentity,boundary.programIdentity,[]⟩ = true :=
  (exactChecker _ _).mpr ⟨rfl,rfl,.done _,held⟩

theorem composedProof (boundary : Boundary) (first second : List ProofStep)
    (prior : AcceptedTrace boundary.rules boundary.premises first)
    (later : AcceptedTrace boundary.rules (afterSteps boundary.premises first) second)
    (conclusion : boundary.conclusion ∈ afterSteps (afterSteps boundary.premises first) second) :
    check boundary ⟨boundary.sourceIdentity,boundary.programIdentity,first ++ second⟩ = true := by
  apply (exactChecker _ _).mpr
  refine ⟨rfl,rfl,ProofBoundary.traceComposition _ _ _ _ prior later,?_⟩
  rw [ProofBoundary.finalStateComposition]
  exact conclusion

theorem earlierStepRetained (first second : List ProofStep) (step : ProofStep) (held : step ∈ first) :
    step ∈ first ++ second := SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

end SFT.Computation.ProgramVerification
