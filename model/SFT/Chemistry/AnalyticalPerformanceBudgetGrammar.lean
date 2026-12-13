import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.AnalyticalPerformanceBudgetGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Result where
  | rejected | admitted

def resultName : Result → String
  | .rejected => "detached-final-number"
  | .admitted => "held-result-sample-measurand-method"

inductive Traceability where
  | rejected | admitted

def traceabilityName : Traceability → String
  | .rejected => "untraced-reference"
  | .admitted => "complete-reference-traceability-chain"

inductive Trueness where
  | rejected | admitted

def truenessName : Trueness → String
  | .rejected => "precision-as-trueness"
  | .admitted => "exact-trueness-relation-or-EmptyOne"

inductive Precision where
  | rejected | admitted

def precisionName : Precision → String
  | .rejected => "single-observation-precision"
  | .admitted => "complete-replicate-precision-relation"

inductive Response where
  | rejected | admitted

def responseName : Response → String
  | .rejected => "sensitivity-without-domain"
  | .admitted => "exact-sensitivity-selectivity-domain"

inductive Decision where
  | rejected | admitted

def decisionName : Decision → String
  | .rejected => "single-detection-threshold"
  | .admitted => "separate-detection-quantification-custody"

inductive Uncertainty where
  | rejected | admitted

def uncertaintyName : Uncertainty → String
  | .rejected => "single-combined-error-number"
  | .admitted => "complete-component-dependency-uncertainty-budget"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "replaced-validation-study"
  | .admitted => "successor-retains-and-appends-validation-records"

set_option genInjectivity false in
structure Candidate where
  result : Result
  traceability : Traceability
  trueness : Trueness
  precision : Precision
  response : Response
  decision : Decision
  uncertainty : Uncertainty
  extension : Extension

theorem Candidate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Candidate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Candidate.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Candidate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Candidate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Candidate.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Candidate.mk.inj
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


def sourceFields (c : Candidate) : List String := [resultName c.result, traceabilityName c.traceability, truenessName c.trueness, precisionName c.precision, responseName c.response, decisionName c.decision, uncertaintyName c.uncertainty, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "result=" (resultName c.result), SFT.Host.Text.append "traceability=" (traceabilityName c.traceability), SFT.Host.Text.append "trueness=" (truenessName c.trueness), SFT.Host.Text.append "precision=" (precisionName c.precision), SFT.Host.Text.append "response=" (responseName c.response), SFT.Host.Text.append "decision=" (decisionName c.decision), SFT.Host.Text.append "uncertainty=" (uncertaintyName c.uncertainty), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-result-sample-measurand-method__complete-reference-traceability-chain__exact-trueness-relation-or-EmptyOne__complete-replicate-precision-relation__exact-sensitivity-selectivity-domain__separate-detection-quantification-custody__complete-component-dependency-uncertainty-budget__successor-retains-and-appends-validation-records"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (resultName c.result) "held-result-sample-measurand-method" &&
  SFT.Host.Text.equal (traceabilityName c.traceability) "complete-reference-traceability-chain" &&
  SFT.Host.Text.equal (truenessName c.trueness) "exact-trueness-relation-or-EmptyOne" &&
  SFT.Host.Text.equal (precisionName c.precision) "complete-replicate-precision-relation" &&
  SFT.Host.Text.equal (responseName c.response) "exact-sensitivity-selectivity-domain" &&
  SFT.Host.Text.equal (decisionName c.decision) "separate-detection-quantification-custody" &&
  SFT.Host.Text.equal (uncertaintyName c.uncertainty) "complete-component-dependency-uncertainty-budget" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-validation-records"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (resultName c.result) "held-result-sample-measurand-method") then "A final number loses its analytical carrier." else
  if !(SFT.Host.Text.equal (traceabilityName c.traceability) "complete-reference-traceability-chain") then "An untraced result has no comparison chain." else
  if !(SFT.Host.Text.equal (truenessName c.trueness) "exact-trueness-relation-or-EmptyOne") then "Repeatability cannot establish reference agreement." else
  if !(SFT.Host.Text.equal (precisionName c.precision) "complete-replicate-precision-relation") then "One observation cannot establish repeatability." else
  if !(SFT.Host.Text.equal (responseName c.response) "exact-sensitivity-selectivity-domain") then "A slope without support/domain is incomplete." else
  if !(SFT.Host.Text.equal (decisionName c.decision) "separate-detection-quantification-custody") then "Detection cannot substitute for quantification." else
  if !(SFT.Host.Text.equal (uncertaintyName c.uncertainty) "complete-component-dependency-uncertainty-budget") then "One scalar hides components and alternatives." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-validation-records") then "Replacement loses prior evidence." else
  "held-result-sample-measurand-method__complete-reference-traceability-chain__exact-trueness-relation-or-EmptyOne__complete-replicate-precision-relation__exact-sensitivity-selectivity-domain__separate-detection-quantification-custody__complete-component-dependency-uncertainty-budget__successor-retains-and-appends-validation-records"

def generationRule : String := "Generate the literal product of the eight frozen ANAL-022 custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered ANAL-022 carrier, relation, exact-support, condition, custody and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Result.rejected,Result.admitted]).flatMap fun result =>
  ([Traceability.rejected,Traceability.admitted]).flatMap fun traceability =>
  ([Trueness.rejected,Trueness.admitted]).flatMap fun trueness =>
  ([Precision.rejected,Precision.admitted]).flatMap fun precision =>
  ([Response.rejected,Response.admitted]).flatMap fun response =>
  ([Decision.rejected,Decision.admitted]).flatMap fun decision =>
  ([Uncertainty.rejected,Uncertainty.admitted]).flatMap fun uncertainty =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨result,traceability,trueness,precision,response,decision,uncertainty,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk result traceability trueness precision response decision uncertainty extension =>
    have hresult : result ∈ [Result.rejected,Result.admitted] := by
      cases result <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htraceability : traceability ∈ [Traceability.rejected,Traceability.admitted] := by
      cases traceability <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htrueness : trueness ∈ [Trueness.rejected,Trueness.admitted] := by
      cases trueness <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprecision : precision ∈ [Precision.rejected,Precision.admitted] := by
      cases precision <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresponse : response ∈ [Response.rejected,Response.admitted] := by
      cases response <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdecision : decision ∈ [Decision.rejected,Decision.admitted] := by
      cases decision <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have huncertainty : uncertainty ∈ [Uncertainty.rejected,Uncertainty.admitted] := by
      cases uncertainty <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ result _ hresult
    apply CommonRefinement.memFlatMap _ _ traceability _ htraceability
    apply CommonRefinement.memFlatMap _ _ trueness _ htrueness
    apply CommonRefinement.memFlatMap _ _ precision _ hprecision
    apply CommonRefinement.memFlatMap _ _ response _ hresponse
    apply CommonRefinement.memFlatMap _ _ decision _ hdecision
    apply CommonRefinement.memFlatMap _ _ uncertainty _ huncertainty
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (response : Response) (decision : Decision) (uncertainty : Uncertainty) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,response,decision,uncertainty,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,response,decision,uncertainty,extension⟩ := by
 cases response <;> cases decision <;> cases uncertainty <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk result traceability trueness precision response decision uncertainty extension =>
  cases result <;> cases traceability <;> cases trueness <;> cases precision
  · exact sourceDecisionBlock0000 response decision uncertainty extension
  · exact sourceDecisionBlock0001 response decision uncertainty extension
  · exact sourceDecisionBlock0010 response decision uncertainty extension
  · exact sourceDecisionBlock0011 response decision uncertainty extension
  · exact sourceDecisionBlock0100 response decision uncertainty extension
  · exact sourceDecisionBlock0101 response decision uncertainty extension
  · exact sourceDecisionBlock0110 response decision uncertainty extension
  · exact sourceDecisionBlock0111 response decision uncertainty extension
  · exact sourceDecisionBlock1000 response decision uncertainty extension
  · exact sourceDecisionBlock1001 response decision uncertainty extension
  · exact sourceDecisionBlock1010 response decision uncertainty extension
  · exact sourceDecisionBlock1011 response decision uncertainty extension
  · exact sourceDecisionBlock1100 response decision uncertainty extension
  · exact sourceDecisionBlock1101 response decision uncertainty extension
  · exact sourceDecisionBlock1110 response decision uncertainty extension
  · exact sourceDecisionBlock1111 response decision uncertainty extension

theorem resultCriterion (value : Result) : SFT.Host.Text.equal (resultName value) "held-result-sample-measurand-method" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem traceabilityCriterion (value : Traceability) : SFT.Host.Text.equal (traceabilityName value) "complete-reference-traceability-chain" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem truenessCriterion (value : Trueness) : SFT.Host.Text.equal (truenessName value) "exact-trueness-relation-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem precisionCriterion (value : Precision) : SFT.Host.Text.equal (precisionName value) "complete-replicate-precision-relation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem responseCriterion (value : Response) : SFT.Host.Text.equal (responseName value) "exact-sensitivity-selectivity-domain" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem decisionCriterion (value : Decision) : SFT.Host.Text.equal (decisionName value) "separate-detection-quantification-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem uncertaintyCriterion (value : Uncertainty) : SFT.Host.Text.equal (uncertaintyName value) "complete-component-dependency-uncertainty-budget" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-retains-and-appends-validation-records" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [resultCriterion, traceabilityCriterion, truenessCriterion, precisionCriterion, responseCriterion, decisionCriterion, uncertaintyCriterion, extensionCriterion]
  cases c with
  | mk result traceability trueness precision response decision uncertainty extension =>
    cases result <;> cases traceability <;> cases trueness <;> cases precision <;> cases response <;> cases decision <;> cases uncertainty <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.result = .admitted ∧ c.traceability = .admitted ∧ c.trueness = .admitted ∧ c.precision = .admitted ∧ c.response = .admitted ∧ c.decision = .admitted ∧ c.uncertainty = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk result traceability trueness precision response decision uncertainty extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem result_rejected_rejected (c : Candidate) (h : c.result = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.result eq
    rw [h] at field
    cases field

theorem traceability_rejected_rejected (c : Candidate) (h : c.traceability = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.traceability eq
    rw [h] at field
    cases field

theorem trueness_rejected_rejected (c : Candidate) (h : c.trueness = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.trueness eq
    rw [h] at field
    cases field

theorem precision_rejected_rejected (c : Candidate) (h : c.precision = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.precision eq
    rw [h] at field
    cases field

theorem response_rejected_rejected (c : Candidate) (h : c.response = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.response eq
    rw [h] at field
    cases field

theorem decision_rejected_rejected (c : Candidate) (h : c.decision = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.decision eq
    rw [h] at field
    cases field

theorem uncertainty_rejected_rejected (c : Candidate) (h : c.uncertainty = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.uncertainty eq
    rw [h] at field
    cases field

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.AnalyticalPerformanceBudgetGrammar
