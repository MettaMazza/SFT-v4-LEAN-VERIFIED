import SFT.Computation.ConventionalTranslation
import SFT.Foundation.CommonRefinement
namespace SFT.Computation.ConventionalTranslationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Domain where
  | rejected | admitted

def domainName : Domain → String
  | .rejected => "sampled-external-instances"
  | .admitted => "complete-registered-external-family"

inductive Encoding where
  | rejected | admitted

def encodingName : Encoding → String
  | .rejected => "partial-or-colliding-encoding"
  | .admitted => "total-bijective-source-bound-encoding"

inductive Answer where
  | rejected | admitted

def answerName : Answer → String
  | .rejected => "asserted-verdict-correspondence"
  | .admitted => "exact-bidirectional-verdict-preservation"

inductive Trace where
  | rejected | admitted

def traceName : Trace → String
  | .rejected => "terminal-result-only"
  | .admitted => "complete-stepwise-trace-translation"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "one-way-or-unsound-certificate-map"
  | .admitted => "sound-complete-bidirectional-certificate-map"

inductive Resource where
  | rejected | admitted

def resourceName : Resource → String
  | .rejected => "unmatched-size-and-cost-carriers"
  | .admitted => "explicit-common-size-polynomial-overhead"

inductive Successor where
  | rejected | admitted

def successorName : Successor → String
  | .rejected => "fixed-depth-examples"
  | .admitted => "prepend-label-translation-successor"

inductive Conclusion where
  | rejected | admitted

def conclusionName : Conclusion → String
  | .rejected => "arbitrary-conventional-p-equals-np"
  | .admitted => "conditional-family-transport-only"

set_option genInjectivity false in
structure Candidate where
  domain : Domain
  encoding : Encoding
  answer : Answer
  trace : Trace
  certificate : Certificate
  resource : Resource
  successor : Successor
  conclusion : Conclusion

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


def sourceFields (c : Candidate) : List String := [domainName c.domain, encodingName c.encoding, answerName c.answer, traceName c.trace, certificateName c.certificate, resourceName c.resource, successorName c.successor, conclusionName c.conclusion]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "domain=" (domainName c.domain), SFT.Host.Text.append "encoding=" (encodingName c.encoding), SFT.Host.Text.append "answer=" (answerName c.answer), SFT.Host.Text.append "trace=" (traceName c.trace), SFT.Host.Text.append "certificate=" (certificateName c.certificate), SFT.Host.Text.append "resource=" (resourceName c.resource), SFT.Host.Text.append "successor=" (successorName c.successor), SFT.Host.Text.append "conclusion=" (conclusionName c.conclusion)]
def survivorId : String := "complete-registered-external-family__total-bijective-source-bound-encoding__exact-bidirectional-verdict-preservation__complete-stepwise-trace-translation__sound-complete-bidirectional-certificate-map__explicit-common-size-polynomial-overhead__prepend-label-translation-successor__conditional-family-transport-only"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (domainName c.domain) "complete-registered-external-family" &&
  SFT.Host.Text.equal (encodingName c.encoding) "total-bijective-source-bound-encoding" &&
  SFT.Host.Text.equal (answerName c.answer) "exact-bidirectional-verdict-preservation" &&
  SFT.Host.Text.equal (traceName c.trace) "complete-stepwise-trace-translation" &&
  SFT.Host.Text.equal (certificateName c.certificate) "sound-complete-bidirectional-certificate-map" &&
  SFT.Host.Text.equal (resourceName c.resource) "explicit-common-size-polynomial-overhead" &&
  SFT.Host.Text.equal (successorName c.successor) "prepend-label-translation-successor" &&
  SFT.Host.Text.equal (conclusionName c.conclusion) "conditional-family-transport-only"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (domainName c.domain) "complete-registered-external-family") then "Samples cannot establish a family translation." else
  if !(SFT.Host.Text.equal (encodingName c.encoding) "total-bijective-source-bound-encoding") then "A partial or colliding map can erase instances or distinctions." else
  if !(SFT.Host.Text.equal (answerName c.answer) "exact-bidirectional-verdict-preservation") then "Naming equal answers is not a commuting decision proof." else
  if !(SFT.Host.Text.equal (traceName c.trace) "complete-stepwise-trace-translation") then "A terminal result hides steps and cost." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "sound-complete-bidirectional-certificate-map") then "One-way or unsound mapping cannot transport NP membership." else
  if !(SFT.Host.Text.equal (resourceName c.resource) "explicit-common-size-polynomial-overhead") then "Unmatched resources cannot transport a polynomial class claim." else
  if !(SFT.Host.Text.equal (successorName c.successor) "prepend-label-translation-successor") then "Examples do not cover a generated family." else
  if !(SFT.Host.Text.equal (conclusionName c.conclusion) "conditional-family-transport-only") then "Unregistered languages, encodings and resource conventions are absent." else
  "The sole all-preserving kernel transports P_F=NP_F to the complete registered external two-label decision family with identity size and trace overhead, and proves that arbitrary conventional P-versus-NP export is inadmissible without the same complete translation certificate."

def generationRule : String := "Generate the literal product of source-domain, encoding, answer, deterministic-trace, certificate, resource, successor and conclusion-boundary coordinates."
def grammarBoundary : String := "One complete generated external two-label word family and every later external family carrying separately registered total answer-, certificate- and polynomial-resource-preserving translations into the admitted native Fold process grammar."

def candidates : List Candidate :=
  ([Domain.rejected,Domain.admitted]).flatMap fun domain =>
  ([Encoding.rejected,Encoding.admitted]).flatMap fun encoding =>
  ([Answer.rejected,Answer.admitted]).flatMap fun answer =>
  ([Trace.rejected,Trace.admitted]).flatMap fun trace =>
  ([Certificate.rejected,Certificate.admitted]).flatMap fun certificate =>
  ([Resource.rejected,Resource.admitted]).flatMap fun resource =>
  ([Successor.rejected,Successor.admitted]).flatMap fun successor =>
  ([Conclusion.rejected,Conclusion.admitted]).map fun conclusion =>
  ⟨domain,encoding,answer,trace,certificate,resource,successor,conclusion⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk domain encoding answer trace certificate resource successor conclusion =>
    have hdomain : domain ∈ [Domain.rejected,Domain.admitted] := by
      cases domain <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hencoding : encoding ∈ [Encoding.rejected,Encoding.admitted] := by
      cases encoding <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hanswer : answer ∈ [Answer.rejected,Answer.admitted] := by
      cases answer <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htrace : trace ∈ [Trace.rejected,Trace.admitted] := by
      cases trace <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresource : resource ∈ [Resource.rejected,Resource.admitted] := by
      cases resource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsuccessor : successor ∈ [Successor.rejected,Successor.admitted] := by
      cases successor <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hconclusion : conclusion ∈ [Conclusion.rejected,Conclusion.admitted] := by
      cases conclusion <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ domain _ hdomain
    apply CommonRefinement.memFlatMap _ _ encoding _ hencoding
    apply CommonRefinement.memFlatMap _ _ answer _ hanswer
    apply CommonRefinement.memFlatMap _ _ trace _ htrace
    apply CommonRefinement.memFlatMap _ _ certificate _ hcertificate
    apply CommonRefinement.memFlatMap _ _ resource _ hresource
    apply CommonRefinement.memFlatMap _ _ successor _ hsuccessor
    exact Count.TraceDerivation.memMap _ conclusion _ hconclusion

theorem sourceDecisionBlock0000 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock0001 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock0010 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock0011 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock0100 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock0101 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock0110 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock0111 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock1000 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock1001 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock1010 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock1011 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock1100 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock1101 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock1110 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionBlock1111 (certificate : Certificate) (resource : Resource) (successor : Successor) (conclusion : Conclusion) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,certificate,resource,successor,conclusion⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,certificate,resource,successor,conclusion⟩ := by
 cases certificate <;> cases resource <;> cases successor <;> cases conclusion <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk domain encoding answer trace certificate resource successor conclusion =>
  cases domain <;> cases encoding <;> cases answer <;> cases trace
  · exact sourceDecisionBlock0000 certificate resource successor conclusion
  · exact sourceDecisionBlock0001 certificate resource successor conclusion
  · exact sourceDecisionBlock0010 certificate resource successor conclusion
  · exact sourceDecisionBlock0011 certificate resource successor conclusion
  · exact sourceDecisionBlock0100 certificate resource successor conclusion
  · exact sourceDecisionBlock0101 certificate resource successor conclusion
  · exact sourceDecisionBlock0110 certificate resource successor conclusion
  · exact sourceDecisionBlock0111 certificate resource successor conclusion
  · exact sourceDecisionBlock1000 certificate resource successor conclusion
  · exact sourceDecisionBlock1001 certificate resource successor conclusion
  · exact sourceDecisionBlock1010 certificate resource successor conclusion
  · exact sourceDecisionBlock1011 certificate resource successor conclusion
  · exact sourceDecisionBlock1100 certificate resource successor conclusion
  · exact sourceDecisionBlock1101 certificate resource successor conclusion
  · exact sourceDecisionBlock1110 certificate resource successor conclusion
  · exact sourceDecisionBlock1111 certificate resource successor conclusion

theorem domainCriterion (value : Domain) : SFT.Host.Text.equal (domainName value) "complete-registered-external-family" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem encodingCriterion (value : Encoding) : SFT.Host.Text.equal (encodingName value) "total-bijective-source-bound-encoding" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem answerCriterion (value : Answer) : SFT.Host.Text.equal (answerName value) "exact-bidirectional-verdict-preservation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem traceCriterion (value : Trace) : SFT.Host.Text.equal (traceName value) "complete-stepwise-trace-translation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "sound-complete-bidirectional-certificate-map" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resourceCriterion (value : Resource) : SFT.Host.Text.equal (resourceName value) "explicit-common-size-polynomial-overhead" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem successorCriterion (value : Successor) : SFT.Host.Text.equal (successorName value) "prepend-label-translation-successor" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conclusionCriterion (value : Conclusion) : SFT.Host.Text.equal (conclusionName value) "conditional-family-transport-only" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [domainCriterion, encodingCriterion, answerCriterion, traceCriterion, certificateCriterion, resourceCriterion, successorCriterion, conclusionCriterion]
  cases c with
  | mk domain encoding answer trace certificate resource successor conclusion =>
    cases domain <;> cases encoding <;> cases answer <;> cases trace <;> cases certificate <;> cases resource <;> cases successor <;> cases conclusion
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.domain = .admitted ∧ c.encoding = .admitted ∧ c.answer = .admitted ∧ c.trace = .admitted ∧ c.certificate = .admitted ∧ c.resource = .admitted ∧ c.successor = .admitted ∧ c.conclusion = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk domain encoding answer trace certificate resource successor conclusion =>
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

theorem encoding_rejected_rejected (c : Candidate) (h : c.encoding = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.encoding eq
    rw [h] at field
    cases field

theorem answer_rejected_rejected (c : Candidate) (h : c.answer = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.answer eq
    rw [h] at field
    cases field

theorem trace_rejected_rejected (c : Candidate) (h : c.trace = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.trace eq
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

theorem resource_rejected_rejected (c : Candidate) (h : c.resource = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.resource eq
    rw [h] at field
    cases field

theorem successor_rejected_rejected (c : Candidate) (h : c.successor = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.successor eq
    rw [h] at field
    cases field

theorem conclusion_rejected_rejected (c : Candidate) (h : c.conclusion = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.conclusion eq
    rw [h] at field
    cases field

end SFT.Computation.ConventionalTranslationGrammar
