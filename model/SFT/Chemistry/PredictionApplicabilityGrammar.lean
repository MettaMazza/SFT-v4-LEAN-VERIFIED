import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PredictionApplicabilityGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Domain where
  | rejected | admitted

def domainName : Domain → String
  | .rejected => "implicit-training-domain"
  | .admitted => "registered-chemical-support-domain"

inductive Input where
  | rejected | admitted

def inputName : Input → String
  | .rejected => "best-effort-partial-record"
  | .admitted => "complete-required-distinction-record"

inductive Uncertainty where
  | rejected | admitted

def uncertaintyName : Uncertainty → String
  | .rejected => "single-confidence-score"
  | .admitted => "exact-missing-and-bounded-distinction-vector"

inductive Applicability where
  | rejected | admitted

def applicabilityName : Applicability → String
  | .rejected => "similarity-threshold"
  | .admitted => "support-inclusion-decision"

inductive Extrapolation where
  | rejected | admitted

def extrapolationName : Extrapolation → String
  | .rejected => "silent-out-of-domain-value"
  | .admitted => "mandatory-unsupported-state-halt"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "discarded-failed-cases"
  | .admitted => "all-adverse-absent-and-unresolved-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "retroactive-domain-expansion"
  | .admitted => "new-evidence-appends-new-domain"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "prediction-without-scope"
  | .admitted => "prediction-scope-missing-set-and-trace"

set_option genInjectivity false in
structure Candidate where
  domain : Domain
  input : Input
  uncertainty : Uncertainty
  applicability : Applicability
  extrapolation : Extrapolation
  adverse : Adverse
  extension : Extension
  certificate : Certificate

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


def sourceFields (c : Candidate) : List String := [domainName c.domain, inputName c.input, uncertaintyName c.uncertainty, applicabilityName c.applicability, extrapolationName c.extrapolation, adverseName c.adverse, extensionName c.extension, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "domain=" (domainName c.domain), SFT.Host.Text.append "input=" (inputName c.input), SFT.Host.Text.append "uncertainty=" (uncertaintyName c.uncertainty), SFT.Host.Text.append "applicability=" (applicabilityName c.applicability), SFT.Host.Text.append "extrapolation=" (extrapolationName c.extrapolation), SFT.Host.Text.append "adverse=" (adverseName c.adverse), SFT.Host.Text.append "extension=" (extensionName c.extension), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "registered-chemical-support-domain__complete-required-distinction-record__exact-missing-and-bounded-distinction-vector__support-inclusion-decision__mandatory-unsupported-state-halt__all-adverse-absent-and-unresolved-custody__new-evidence-appends-new-domain__prediction-scope-missing-set-and-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (domainName c.domain) "registered-chemical-support-domain" &&
  SFT.Host.Text.equal (inputName c.input) "complete-required-distinction-record" &&
  SFT.Host.Text.equal (uncertaintyName c.uncertainty) "exact-missing-and-bounded-distinction-vector" &&
  SFT.Host.Text.equal (applicabilityName c.applicability) "support-inclusion-decision" &&
  SFT.Host.Text.equal (extrapolationName c.extrapolation) "mandatory-unsupported-state-halt" &&
  SFT.Host.Text.equal (adverseName c.adverse) "all-adverse-absent-and-unresolved-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "new-evidence-appends-new-domain" &&
  SFT.Host.Text.equal (certificateName c.certificate) "prediction-scope-missing-set-and-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (domainName c.domain) "registered-chemical-support-domain") then "implicit-training-domain closes a distinction required by domain." else
  if !(SFT.Host.Text.equal (inputName c.input) "complete-required-distinction-record") then "best-effort-partial-record closes a distinction required by input." else
  if !(SFT.Host.Text.equal (uncertaintyName c.uncertainty) "exact-missing-and-bounded-distinction-vector") then "single-confidence-score closes a distinction required by uncertainty." else
  if !(SFT.Host.Text.equal (applicabilityName c.applicability) "support-inclusion-decision") then "similarity-threshold closes a distinction required by applicability." else
  if !(SFT.Host.Text.equal (extrapolationName c.extrapolation) "mandatory-unsupported-state-halt") then "silent-out-of-domain-value closes a distinction required by extrapolation." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "all-adverse-absent-and-unresolved-custody") then "discarded-failed-cases closes a distinction required by adverse." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "new-evidence-appends-new-domain") then "retroactive-domain-expansion closes a distinction required by extension." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "prediction-scope-missing-set-and-trace") then "prediction-without-scope closes a distinction required by certificate." else
  "registered-chemical-support-domain__complete-required-distinction-record__exact-missing-and-bounded-distinction-vector__support-inclusion-decision__mandatory-unsupported-state-halt__all-adverse-absent-and-unresolved-custody__new-evidence-appends-new-domain__prediction-scope-missing-set-and-trace"

def generationRule : String := "Generate the literal product of the eight frozen COMP-013 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-013 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Domain.rejected,Domain.admitted]).flatMap fun domain =>
  ([Input.rejected,Input.admitted]).flatMap fun input =>
  ([Uncertainty.rejected,Uncertainty.admitted]).flatMap fun uncertainty =>
  ([Applicability.rejected,Applicability.admitted]).flatMap fun applicability =>
  ([Extrapolation.rejected,Extrapolation.admitted]).flatMap fun extrapolation =>
  ([Adverse.rejected,Adverse.admitted]).flatMap fun adverse =>
  ([Extension.rejected,Extension.admitted]).flatMap fun extension =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨domain,input,uncertainty,applicability,extrapolation,adverse,extension,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk domain input uncertainty applicability extrapolation adverse extension certificate =>
    have hdomain : domain ∈ [Domain.rejected,Domain.admitted] := by
      cases domain <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hinput : input ∈ [Input.rejected,Input.admitted] := by
      cases input <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have huncertainty : uncertainty ∈ [Uncertainty.rejected,Uncertainty.admitted] := by
      cases uncertainty <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have happlicability : applicability ∈ [Applicability.rejected,Applicability.admitted] := by
      cases applicability <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextrapolation : extrapolation ∈ [Extrapolation.rejected,Extrapolation.admitted] := by
      cases extrapolation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ domain _ hdomain
    apply CommonRefinement.memFlatMap _ _ input _ hinput
    apply CommonRefinement.memFlatMap _ _ uncertainty _ huncertainty
    apply CommonRefinement.memFlatMap _ _ applicability _ happlicability
    apply CommonRefinement.memFlatMap _ _ extrapolation _ hextrapolation
    apply CommonRefinement.memFlatMap _ _ adverse _ hadverse
    apply CommonRefinement.memFlatMap _ _ extension _ hextension
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (extrapolation : Extrapolation) (adverse : Adverse) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,extrapolation,adverse,extension,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,extrapolation,adverse,extension,certificate⟩ := by
 cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk domain input uncertainty applicability extrapolation adverse extension certificate =>
  cases domain <;> cases input <;> cases uncertainty <;> cases applicability
  · exact sourceDecisionBlock0000 extrapolation adverse extension certificate
  · exact sourceDecisionBlock0001 extrapolation adverse extension certificate
  · exact sourceDecisionBlock0010 extrapolation adverse extension certificate
  · exact sourceDecisionBlock0011 extrapolation adverse extension certificate
  · exact sourceDecisionBlock0100 extrapolation adverse extension certificate
  · exact sourceDecisionBlock0101 extrapolation adverse extension certificate
  · exact sourceDecisionBlock0110 extrapolation adverse extension certificate
  · exact sourceDecisionBlock0111 extrapolation adverse extension certificate
  · exact sourceDecisionBlock1000 extrapolation adverse extension certificate
  · exact sourceDecisionBlock1001 extrapolation adverse extension certificate
  · exact sourceDecisionBlock1010 extrapolation adverse extension certificate
  · exact sourceDecisionBlock1011 extrapolation adverse extension certificate
  · exact sourceDecisionBlock1100 extrapolation adverse extension certificate
  · exact sourceDecisionBlock1101 extrapolation adverse extension certificate
  · exact sourceDecisionBlock1110 extrapolation adverse extension certificate
  · exact sourceDecisionBlock1111 extrapolation adverse extension certificate

theorem domainCriterion (value : Domain) : SFT.Host.Text.equal (domainName value) "registered-chemical-support-domain" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem inputCriterion (value : Input) : SFT.Host.Text.equal (inputName value) "complete-required-distinction-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem uncertaintyCriterion (value : Uncertainty) : SFT.Host.Text.equal (uncertaintyName value) "exact-missing-and-bounded-distinction-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem applicabilityCriterion (value : Applicability) : SFT.Host.Text.equal (applicabilityName value) "support-inclusion-decision" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extrapolationCriterion (value : Extrapolation) : SFT.Host.Text.equal (extrapolationName value) "mandatory-unsupported-state-halt" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "all-adverse-absent-and-unresolved-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "new-evidence-appends-new-domain" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "prediction-scope-missing-set-and-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [domainCriterion, inputCriterion, uncertaintyCriterion, applicabilityCriterion, extrapolationCriterion, adverseCriterion, extensionCriterion, certificateCriterion]
  cases c with
  | mk domain input uncertainty applicability extrapolation adverse extension certificate =>
    cases domain <;> cases input <;> cases uncertainty <;> cases applicability <;> cases extrapolation <;> cases adverse <;> cases extension <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.domain = .admitted ∧ c.input = .admitted ∧ c.uncertainty = .admitted ∧ c.applicability = .admitted ∧ c.extrapolation = .admitted ∧ c.adverse = .admitted ∧ c.extension = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk domain input uncertainty applicability extrapolation adverse extension certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem domain_rejected_rejected (c : Candidate) (h : c.domain = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.domain eq
    rw [h] at field
    cases field

theorem input_rejected_rejected (c : Candidate) (h : c.input = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.input eq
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

theorem applicability_rejected_rejected (c : Candidate) (h : c.applicability = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.applicability eq
    rw [h] at field
    cases field

theorem extrapolation_rejected_rejected (c : Candidate) (h : c.extrapolation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extrapolation eq
    rw [h] at field
    cases field

theorem adverse_rejected_rejected (c : Candidate) (h : c.adverse = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adverse eq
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

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
    rw [h] at field
    cases field

end SFT.Chemistry.PredictionApplicabilityGrammar
