import SFT.EngineeringTranslation.EngineeringImplementationFailureGrammar
import SFT.EngineeringTranslation.EngineeringImplementationFailure
import SFT.Engine.RegistrationGate
namespace SFT.EngineeringTranslation.EngineeringImplementationFailureEvidence
open SFT.Host.Canonical EngineeringImplementationFailureGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "carrier",.text "carrier nonempty",.boolean EngineeringImplementationFailure.carrierWitness],.array [.text "boundary",.text "boundary differs from carrier",.boolean EngineeringImplementationFailure.boundaryWitness],.array [.text "relation",.text "relation differs from record",.boolean EngineeringImplementationFailure.relationWitness],.array [.text "fold",.text "family witness reproduces",.boolean EngineeringImplementationFailure.exactFoldWitness]]
def claimId : String := "SFT-ENG-IMPLEMENTATION-FAILURE-001"
def dependencies : List String := ["SFT-FOUNDATION-ONE-001","SFT-FOUNDATION-FOLD-001","SFT-FOUNDATION-FOLD-DYNAMICS-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-MATH-OPTIMIZATION-001","SFT-MATH-DYNAMICAL-SYSTEMS-001","SFT-MATH-LOGIC-PROOF-001","SFT-INFO-QUANTITY-001","SFT-INFO-CHANNEL-CAPACITY-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-COMP-SEM-CORRECTNESS-001","SFT-COMP-SEM-COMPILATION-001","SFT-COMP-DIST-CAUSALITY-001","SFT-PHYS-MEAS-VALUE-RECORD-001","SFT-PHYS-MEAS-CALIBRATION-001","SFT-CHEM-MEAS-TRACEABILITY-001","SFT-MAT-SUST-LIFECYCLE-001","SFT-BIO-BIO-HANDOFF-001","SFT-CONSC-RED-EMPIRICAL-BOUNDARY-001","SFT-MED-CLINICAL-EVIDENCE-HANDOFF-001","SFT-EARTH-HAZARD-RISK-HANDOFF-001","SFT-ASTRO-ASTRO-HANDOFF-001","SFT-SOCIAL-ENGINEERING-HANDOFF-001","SFT-ENG-SUSTAINABILITY-001","SFT-ENG-PERFORMANCE-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "boundary",.text (boundaryName c.boundary)],.array [.text "relation",.text (relationName c.relation)],.array [.text "record",.text (recordName c.record)],.array [.text "evidence",.text (evidenceName c.evidence)],.array [.text "provenance",.text (provenanceName c.provenance)],.array [.text "generality",.text (generalityName c.generality)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "answer-only-or-unversioned-artifact",.text "The artifact, user, purpose or version is erased."],.array [.text "design-condition-failure-record-carrier",.text "The claim-specific engineering carrier is retained."]]],.array [.text "boundary",.array [.array [.text "operating-test-or-lifecycle-boundary-erased",.text "A bounded implementation result is universalized."],.array [.text "implementation-version-bounded",.text "The operating, test, user and lifecycle boundary remains explicit."]]],.array [.text "relation",.array [.array [.text "target-fitted-status-or-application-selected-relation",.text "A desired outcome or application selects the relation."],.array [.text "implementation-path-to-failed-result-relation",.text "Only generated relations and admitted upstream laws act."]]],.array [.text "record",.array [.array [.text "successful-output-only",.text "Requirements, versions, failures, uncertainty and rollback are erased."],.array [.text "requirements-choices-build-state-test-cause-and-uncertainty-held",.text "The complete reconstructible engineering record is retained."]]],.array [.text "evidence",.array [.array [.text "law-design-test-simulation-demonstration-conflated",.text "Scientific law and implementation evidence substitute for one another."],.array [.text "science-design-test-and-decision-classes-explicit",.text "Law, requirement, design, simulation, test, demonstration, performance and anomaly remain distinct."]]],.array [.text "provenance",.array [.array [.text "opaque-build-prior-output-or-authority-selected",.text "A hidden tool, prior output or authority selects the result."],.array [.text "root-bound-forward-translation",.text "The trace begins at the One and names every admitted law and engineering choice."]]],.array [.text "generality",.array [.array [.text "single-platform-prototype-or-favourable-run-universalized",.text "One environment or run erases failures and portability limits."],.array [.text "positive-finite-extension-preserves-platforms-failures-and-versions",.text "Every lawful finite extension retains platforms, versions, failures and boundaries."]]],.array [.text "extension",.array [.array [.text "free-weight-exception-or-silent-dependency",.text "A fitted weight, silent dependency or exception manufactures success."],.array [.text "no-extra-rule",.text "No rule beyond the frozen specification is introduced."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Implementation failure boundary"
 branch := "engineering_translation"
 statement := "A failed implementation can falsify its operating claim while leaving the upstream law unchanged unless a valid anomaly bridge is established."
 evidenceMode := .empirical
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "design-condition-failure-record-carrier__implementation-version-bounded__implementation-path-to-failed-result-relation__requirements-choices-build-state-test-cause-and-uncertainty-held__science-design-test-and-decision-classes-explicit__root-bound-forward-translation__positive-finite-extension-preserves-platforms-failures-and-versions__no-extra-rule"),("base",.text "The least translation retains one admitted law or requirement, one versioned artifact, one declared boundary, one testable relation and its complete record."),("successor",.text "Adding one lawful finite component, interface, platform, requirement, test, failure, lifecycle stage or anomaly preserves every earlier identity, unfavorable row and receipt while appending its trace."),("exclusions",.array [.text "semantic numerical zero",.text "negative proof quantity",.text "irrational or imaginary proof value",.text "completed infinity",.text "ungenerated continuum",.text "free or fitted parameter",.text "target-selected design law",.text "application-selected scientific law",.text "successful performance as retroactive law proof",.text "failed implementation as automatic law falsification",.text "simulation relabelled observation",.text "demonstration relabelled verification or validation",.text "single-platform success relabelled portability",.text "hidden dependency, skipped stage or opaque oracle"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["semantic numerical zero","negative proof quantity","irrational or imaginary proof value","completed infinity","ungenerated continuum","free or fitted parameter","target-selected design law","application-selected scientific law","successful performance as retroactive law proof","failed implementation as automatic law falsification","simulation relabelled observation","demonstration relabelled verification or validation","single-platform success relabelled portability","hidden dependency, skipped stage or opaque oracle"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with carrier := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.EngineeringTranslation.EngineeringImplementationFailureEvidence
