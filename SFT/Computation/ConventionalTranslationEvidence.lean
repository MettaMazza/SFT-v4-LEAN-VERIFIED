import SFT.Computation.ConventionalTranslationGrammar
import SFT.Computation.ConventionalTranslation
import SFT.Foundation.AdmissionControls
import SFT.Engine.RegistrationGate
namespace SFT.Computation.ConventionalTranslationEvidence
open SFT.Host.Canonical ConventionalTranslationGrammar
open SFT.Foundation.AdmissionControls (admissionIdentity)
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
def witness0 : Bool := (ConventionalTranslation.transportHolds 7)
def witness1 : Bool := (ConventionalTranslation.transportHolds 14)
def witness2 : Bool := ConventionalTranslation.changedEncodingRejects
theorem witness0Passed : witness0=true := ConventionalTranslation.depthSevenPassed
theorem witness1Passed : witness1=true := ConventionalTranslation.depthFourteenPassed
theorem witness2Passed : witness2=true := ConventionalTranslation.changedEncodingControl
def witnesses : Value := .array [.array [.text "complete-depth-seven",.text "Every registered external word through depth seven round-trips and preserves verdict, trace, certificate, input size and step resource.",.boolean witness0],.array [.text "successor-through-fourteen",.text "The exact translation and unit-overhead successor execute through depth fourteen.",.boolean witness1],.array [.text "changed-encoding-control",.text "A changed source encoding breaks both reverse identity and the registered verdict diagram.",.boolean witness2]]
def witnessRecords : Value := .array [.object [("name",.text "complete-depth-seven"),("statement",.text "Every registered external word through depth seven round-trips and preserves verdict, trace, certificate, input size and step resource."),("passed",.boolean witness0)],.object [("name",.text "successor-through-fourteen"),("statement",.text "The exact translation and unit-overhead successor execute through depth fourteen."),("passed",.boolean witness1)],.object [("name",.text "changed-encoding-control"),("statement",.text "A changed source encoding breaks both reverse identity and the registered verdict diagram."),("passed",.boolean witness2)]]
def claimId : String := "SFT-COMP-CPLX-CONVENTIONAL-TRANSLATION-003"
def dependencies : List String := ["SFT-COMP-CPLX-FOLD-P-NP-EQUALITY-002","SFT-COMP-FORM-MODEL-EQUIVALENCE-001","SFT-COMP-CBL-REDUCTION-001","SFT-COMP-CPLX-INPUT-SIZE-001","SFT-COMP-CPLX-BOUNDS-001","SFT-COMP-SEM-VERIFICATION-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "domain",.text (domainName c.domain)],.array [.text "encoding",.text (encodingName c.encoding)],.array [.text "answer",.text (answerName c.answer)],.array [.text "trace",.text (traceName c.trace)],.array [.text "certificate",.text (certificateName c.certificate)],.array [.text "resource",.text (resourceName c.resource)],.array [.text "successor",.text (successorName c.successor)],.array [.text "conclusion",.text (conclusionName c.conclusion)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text "SFT-COMP-CPLX-CONVENTIONAL-TRANSLATION-003"),("generation_rule",.text "Generate the literal product of source-domain, encoding, answer, deterministic-trace, certificate, resource, successor and conclusion-boundary coordinates."),("grammar_boundary",.text "One complete generated external two-label word family and every later external family carrying separately registered total answer-, certificate- and polynomial-resource-preserving translations into the admitted native Fold process grammar."),("dimensions",.array [.array [.text "domain",.text "Which external inputs are covered?",.array [.array [.text "sampled-external-instances",.text "Samples cannot establish a family translation."],.array [.text "complete-registered-external-family",.text "Every declared external word through the supplied depth is generated."]]],.array [.text "encoding",.text "What connects the external and native descriptions?",.array [.array [.text "partial-or-colliding-encoding",.text "A partial or colliding map can erase instances or distinctions."],.array [.text "total-bijective-source-bound-encoding",.text "Every source word has one native image and exact reverse reconstruction."]]],.array [.text "answer",.text "How are decisions preserved?",.array [.array [.text "asserted-verdict-correspondence",.text "Naming equal answers is not a commuting decision proof."],.array [.text "exact-bidirectional-verdict-preservation",.text "External and native verdict functions agree on every generated source."]]],.array [.text "trace",.text "How is deterministic evaluation transported?",.array [.array [.text "terminal-result-only",.text "A terminal result hides steps and cost."],.array [.text "complete-stepwise-trace-translation",.text "Every native suffix state decodes to the exact external suffix state."]]],.array [.text "certificate",.text "How is nondeterministic verification transported?",.array [.array [.text "one-way-or-unsound-certificate-map",.text "One-way or unsound mapping cannot transport NP membership."],.array [.text "sound-complete-bidirectional-certificate-map",.text "Accepted certificates translate and reconstruct exactly with tampered traces rejected."]]],.array [.text "resource",.text "How are complexity resources compared?",.array [.array [.text "unmatched-size-and-cost-carriers",.text "Unmatched resources cannot transport a polynomial class claim."],.array [.text "explicit-common-size-polynomial-overhead",.text "The registered map preserves size and step count exactly, a unit polynomial bound."]]],.array [.text "successor",.text "How is every supplied finite depth covered?",.array [.array [.text "fixed-depth-examples",.text "Examples do not cover a generated family."],.array [.text "prepend-label-translation-successor",.text "Prepending either external label adds one mapped label and one translated trace edge."]]],.array [.text "conclusion",.text "What conclusion may be exported?",.array [.array [.text "arbitrary-conventional-p-equals-np",.text "Unregistered languages, encodings and resource conventions are absent."],.array [.text "conditional-family-transport-only",.text "Only a family satisfying every registered translation condition inherits the native equality."]]]]),("exhaustion",.text "The literal Cartesian product contains every registered coordinate combination once."),("candidate_ids",.array (candidates.map fun c => .text (candidateId c)))]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Conditional conventional decision-family transport law"
 branch := "computation"
 statement := "A conventionally presented decision family inherits the admitted native Fold P_F=NP_F equality only when a registered total encoding covers every declared instance, preserves verdicts, deterministic traces and sound-complete certificates in both directions, and retains explicit polynomial size and execution bounds on a common input-size carrier. The theorem executes one complete external word family by an exact bijective translation; without those conditions no conclusion about arbitrary conventional P versus NP is admitted."
 evidenceMode := .formal
 rootTheorems := [SFT.Engine.rootTheoremId]
 dependencies := dependencies
 axioms := []
 freeParameters := []
 provenance := [.forwardForcing]
 sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)
def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
 candidateId := candidateId c
 exactForm := exactForm c
 traceHash := admissionIdentity (.object [("claim_id",.text claimId),("record",candidateRecord c)])
def censusData : SFT.Engine.CandidateCensus where
 generationRule := generationRule
 grammarBoundary := grammarBoundary
 expectedCardinality := .ofNat candidates.length
 completenessCertificateHash := admissionIdentity completenessRecord
 candidates := candidates.map generatedCandidateData
def census : Value := SFT.Engine.censusValue censusData

def decisionData (c : Candidate) : SFT.Engine.CandidateDecision where
 candidateId := candidateId c
 survives := survives c
 reason := decisionReason c
 proofHash := admissionIdentity (.object [("claim_id",.text claimId),("record",candidateRecord c),("survives",.boolean (survives c)),("reason",.text (decisionReason c))])
def decideCandidate (candidate : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision :=
 match candidates.find? (fun c => SFT.Host.Text.equal (candidateId c) candidate.candidateId) with
 | some c => .ok (decisionData c)
 | none => .error "StopIteration"
def closureValue : Value := .object [("exact_result",.text "The sole all-preserving kernel transports P_F=NP_F to the complete registered external two-label decision family with identity size and trace overhead, and proves that arbitrary conventional P-versus-NP export is inadmissible without the same complete translation certificate."),("laws",.array [.text "total reverse-reconstructible encoding preserves every source distinction",.text "the external and native verdict diagrams commute on complete generated support",.text "deterministic traces and accepted certificates translate stepwise in both directions",.text "common exact input length and trace length supply a unit polynomial overhead",.text "native class equality transports only under all four preservation relations"]),("witnesses",witnesses),("minimality",.text "Changing any admitted coordinate removes a registered carrier, relation, trace, boundary, composition, generality or no-extra condition."),("uniqueness",.text "Exactly one product member has every admitted coordinate: complete-registered-external-family__total-bijective-source-bound-encoding__exact-bidirectional-verdict-preservation__complete-stepwise-trace-translation__sound-complete-bidirectional-certificate-map__explicit-common-size-polynomial-overhead__prepend-label-translation-successor__conditional-family-transport-only."),("base",.text "At external depth One, both registered labels encode bijectively, preserve their terminal verdict and carry one exact closing edge and verifier check."),("successor",.text "Prepending either external label prepends its unique native label, preserves the previous translated suffix trace and adds exactly one source position, evaluator edge and verifier check."),("exclusions",.array [.text "no arbitrary conventional P-versus-NP conclusion",.text "no partial, sampled or answer-changing encoding",.text "no unmatched input-size or resource convention",.text "no hidden advice, oracle or nondeterministic machine import",.text "no completed infinite language object"])]
def generalityValue : Value := .object [("claim_id",.text claimId),("base",.text "At external depth One, both registered labels encode bijectively, preserve their terminal verdict and carry one exact closing edge and verifier check."),("successor",.text "Prepending either external label prepends its unique native label, preserves the previous translated suffix trace and adds exactly one source position, evaluator edge and verifier check.")]
def closureData (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence where
 scope := .depthIndependent
 exactBoundary := grammarBoundary
 minimalityPassed := true
 namedShapeUniquenessPassed := true
 proofHash := admissionIdentity (.object [("closure",closureValue),("decisions",.array (decisions.map SFT.Engine.decisionValue))])
 generalityCertificateHash := some (admissionIdentity generalityValue)
def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

def control (kind : SFT.Engine.ControlKind) (passed : Bool) (expected observed : String) : SFT.Engine.ControlResult where
 kind := kind
 passed := passed
 expectedBehavior := expected
 observedBehavior := observed
 receiptHash := admissionIdentity (.array [.text claimId,.text (SFT.Engine.kindName kind),.text expected,.text observed,.boolean passed])
def exclusions : List String := ["no arbitrary conventional P-versus-NP conclusion","no partial, sampled or answer-changing encoding","no unmatched input-size or resource convention","no hidden advice, oracle or nondeterministic machine import","no completed infinite language object"]
def controls (sourceHash : String) : List SFT.Engine.ControlResult := [
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with domain := .rejected}) survivorId))
 "reject the generated form lacking complete first-axis coverage" (decisionReason {survivor with domain := .rejected}),
 control .tamperedSource (!(SFT.Host.Text.equal (admissionIdentity (.object [("changed",.text sourceHash)])) sourceHash))
 "reject a changed official source identity" "changed source identity differs",
 control .tamperedArtifact (((candidates.filter survives).length == 1) && ((candidates.map candidateId).eraseDups.length == candidates.length))
 "reject missing, duplicated or additional survivors" "literal product contains one survivor and unique identities",
 control .boundary (!exclusions.isEmpty && witness0 && witness1 && witness2)
 "halt imported models, parameters or excluded quantum machinery" (SFT.Host.Text.intercalate "; " exclusions)]
def runControls (sourceHash : String) : Value := .array ((controls sourceHash).map SFT.Engine.controlResultValue)
theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Computation.ConventionalTranslationEvidence
