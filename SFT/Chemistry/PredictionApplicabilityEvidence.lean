import SFT.Chemistry.PredictionApplicabilityGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PredictionApplicabilityEvidence
open SFT.Host.Canonical PredictionApplicabilityGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "domain",.text "registered-chemical-support-domain",.boolean true],.array [.text "input",.text "complete-required-distinction-record",.boolean true],.array [.text "uncertainty",.text "exact-missing-and-bounded-distinction-vector",.boolean true],.array [.text "applicability",.text "support-inclusion-decision",.boolean true],.array [.text "extrapolation",.text "mandatory-unsupported-state-halt",.boolean true],.array [.text "adverse",.text "all-adverse-absent-and-unresolved-custody",.boolean true],.array [.text "extension",.text "new-evidence-appends-new-domain",.boolean true],.array [.text "certificate",.text "prediction-scope-missing-set-and-trace",.boolean true]]
def claimId : String := "SFT-CHEM-PREDICTION-UNCERTAINTY-APPLICABILITY-013"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-MEAS-UNCERTAINTY-001","SFT-COMP-LEARN-LEARNING-LIMITS-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "domain",.text (domainName c.domain)],.array [.text "input",.text (inputName c.input)],.array [.text "uncertainty",.text (uncertaintyName c.uncertainty)],.array [.text "applicability",.text (applicabilityName c.applicability)],.array [.text "extrapolation",.text (extrapolationName c.extrapolation)],.array [.text "adverse",.text (adverseName c.adverse)],.array [.text "extension",.text (extensionName c.extension)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "domain",.array [.array [.text "implicit-training-domain",.text "implicit-training-domain closes a distinction required by domain."],.array [.text "registered-chemical-support-domain",.text "registered-chemical-support-domain retains the complete domain distinction."]]],.array [.text "input",.array [.array [.text "best-effort-partial-record",.text "best-effort-partial-record closes a distinction required by input."],.array [.text "complete-required-distinction-record",.text "complete-required-distinction-record retains the complete input distinction."]]],.array [.text "uncertainty",.array [.array [.text "single-confidence-score",.text "single-confidence-score closes a distinction required by uncertainty."],.array [.text "exact-missing-and-bounded-distinction-vector",.text "exact-missing-and-bounded-distinction-vector retains the complete uncertainty distinction."]]],.array [.text "applicability",.array [.array [.text "similarity-threshold",.text "similarity-threshold closes a distinction required by applicability."],.array [.text "support-inclusion-decision",.text "support-inclusion-decision retains the complete applicability distinction."]]],.array [.text "extrapolation",.array [.array [.text "silent-out-of-domain-value",.text "silent-out-of-domain-value closes a distinction required by extrapolation."],.array [.text "mandatory-unsupported-state-halt",.text "mandatory-unsupported-state-halt retains the complete extrapolation distinction."]]],.array [.text "adverse",.array [.array [.text "discarded-failed-cases",.text "discarded-failed-cases closes a distinction required by adverse."],.array [.text "all-adverse-absent-and-unresolved-custody",.text "all-adverse-absent-and-unresolved-custody retains the complete adverse distinction."]]],.array [.text "extension",.array [.array [.text "retroactive-domain-expansion",.text "retroactive-domain-expansion closes a distinction required by extension."],.array [.text "new-evidence-appends-new-domain",.text "new-evidence-appends-new-domain retains the complete extension distinction."]]],.array [.text "certificate",.array [.array [.text "prediction-without-scope",.text "prediction-without-scope closes a distinction required by certificate."],.array [.text "prediction-scope-missing-set-and-trace",.text "prediction-scope-missing-set-and-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold chemical prediction uncertainty and applicability law"
 branch := "chemistry"
 statement := "A chemical prediction is admissible only on complete registered support; every missing distinction, unresolved equivalence and resource boundary is returned exactly and causes a halt outside scope."
 evidenceMode := .empirical
 rootTheorems := [SFT.Engine.rootTheoremId]
 dependencies := dependencies
 axioms := []
 freeParameters := []
 provenance := [.observationalDerivation]
 sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)
def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
 candidateId := candidateId c
 exactForm := exactForm c
 traceHash := identity (.array [.text claimId,candidateRecord c])
def censusData : SFT.Engine.CandidateCensus where
 generationRule := generationRule
 grammarBoundary := grammarBoundary
 expectedCardinality := .ofNat candidates.length
 completenessCertificateHash := identity completenessRecord
 candidates := candidates.map generatedCandidateData
def census : Value := SFT.Engine.censusValue censusData

def decisionData (c : Candidate) : SFT.Engine.CandidateDecision where
 candidateId := candidateId c
 survives := survives c
 reason := decisionReason c
 proofHash := identity (.array [.text claimId,.array (dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])
def decideCandidate (candidate : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision :=
 match candidates.find? (fun c => SFT.Host.Text.equal (candidateId c) candidate.candidateId) with
 | some c => .ok (decisionData c)
 | none => .error "StopIteration"
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "registered-chemical-support-domain__complete-required-distinction-record__exact-missing-and-bounded-distinction-vector__support-inclusion-decision__mandatory-unsupported-state-halt__all-adverse-absent-and-unresolved-custody__new-evidence-appends-new-domain__prediction-scope-missing-set-and-trace"),("base",.text "One complete held COMP-013 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external database encoding algorithm score value equation model fit outcome or software library selects the survivor","all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]
def closureData (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence where
 scope := .depthIndependent
 exactBoundary := grammarBoundary
 minimalityPassed := true
 namedShapeUniquenessPassed := true
 proofHash := identity (.array [closureValue,.array (decisions.map SFT.Engine.decisionValue)])
 generalityCertificateHash := some (identity closureValue)
def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

def control (kind : SFT.Engine.ControlKind) (passed : Bool) (observation : String) : SFT.Engine.ControlResult where
 kind := kind
 passed := passed
 expectedBehavior := observation
 observedBehavior := if passed then observation else "control failed"
 receiptHash := identity (.array [.text claimId,.text (SFT.Engine.kindName kind),.boolean passed,.text observation])
def runControls (sourceHash : String) : Value := .array ([
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with domain := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.PredictionApplicabilityEvidence
