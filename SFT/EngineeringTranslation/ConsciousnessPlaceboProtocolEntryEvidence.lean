import SFT.Foundation.AdmissionControls
import SFT.EngineeringTranslation.ConsciousnessPlaceboProtocolEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.EngineeringTranslation.ConsciousnessPlaceboProtocolEntryEvidence
open SFT.Host.Canonical ConsciousnessPlaceboProtocolEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "authority",.text (authorityName c.authority)],.array [.text "relation",.text (relationName c.relation)],.array [.text "record",.text (recordName c.record)],.array [.text "controls",.text (controlsName c.controls)],.array [.text "outcomes",.text (outcomesName c.outcomes)],.array [.text "safety",.text (safetyName c.safety)],.array [.text "measurement",.text (measurementName c.measurement)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "authority"),("question",.text "What authorizes the protocol?"),("choices",.array [.array [.text "application-selected-law",.text "An application cannot select its scientific law."],.array [.text "sealed-upstream-receipts",.text "Every scientific premise is named by its admitted receipt dependency."]])],.object [("key",.text "relation"),("question",.text "Which translation relation survives?"),("choices",.array [.array [.text "informal-apparatus-sketch",.text "A sketch cannot force a reproducible test."],.array [.text "ethics-bound-interior-objective-cross-binding-protocol",.text "The sealed Consciousness and Medicine laws require distinct interior/objective channels, directional binding, available-state limits and complete human-participant custody."]])],.object [("key",.text "record"),("question",.text "What record is mandatory?"),("choices",.array [.array [.text "reported-outcome-only",.text "An outcome hides source, loss, uncertainty and failure."],.array [.text "complete-common-and-domain-record",.text "All common and domain-specific fields are retained."]])],.object [("key",.text "controls"),("question",.text "How are alternatives tested?"),("choices",.array [.array [.text "favourable-control-only",.text "Selective controls cannot expose confounds."],.array [.text "complete-declared-control-family",.text "Null, reversal, confound and independent controls remain distinct."]])],.object [("key",.text "outcomes"),("question",.text "Which result classes survive?"),("choices",.array [.array [.text "success-only",.text "Success-only retention is not empirical."],.array [.text "favourable-adverse-absent-unresolved",.text "Every outcome class is source-custodied."]])],.object [("key",.text "safety"),("question",.text "What happens at violation?"),("choices",.array [.array [.text "continue-after-violation",.text "Continuing destroys the declared boundary."],.array [.text "visible-halt-and-bounded-safe-state",.text "Every broken calibration, ledger, custody or safety condition halts."]])],.object [("key",.text "measurement"),("question",.text "When may outcomes be opened?"),("choices",.array [.array [.text "outcome-before-protocol-seal",.text "Opening outcomes first permits fitting."],.array [.text "protocol-seal-before-outcome",.text "Acceptance conditions seal before apparatus results."]])],.object [("key",.text "extension"),("question",.text "May implementation rewrite the law?"),("choices",.array [.array [.text "implementation-exception",.text "An exception introduces an unforced choice."],.array [.text "no-law-rewrite",.text "Implementation may test but cannot change its upstream law."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-ENG-CONSCIOUSNESS-PLACEBO-CROSS-BINDING-PROTOCOL-002"
  title := "Open consciousness, placebo and cross-binding protocol"
  branch := "engineering_translation"
  statement := "A lawful human-participant test keeps interior report, objective physiology, modality binding, expectation, blinding, available-state limits, consent, privacy and adverse events distinct while preserving every result class."
  evidenceMode := .formal
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-ENG-NOVEL-TRANSLATIONS-COMPLETE-FAMILY-002", "SFT-ENG-REQUIREMENT-001", "SFT-ENG-MEASUREMENT-001", "SFT-ENG-ACCEPTANCE-TEST-001", "SFT-ENG-SAFETY-001", "SFT-ENG-TRACEABILITY-001", "SFT-ENG-REPRODUCIBILITY-001", "SFT-MED-INFORMED-CONSENT-001", "SFT-MED-CLINICAL-PRIVACY-001", "SFT-CONSC-CROSS-MODAL-QUALIA-001", "SFT-CONSC-SYNAESTHESIA-DIRECTIONAL-LOCK-002", "SFT-CONSC-VALIDATION-NONORDINARY-COMPLETE-FAMILY-002", "SFT-MED-PLACEBO-AVAILABLE-STATE-BOUNDARY-002", "SFT-MED-PLACEBO-OBJECTIVE-REPORT-SEPARATION-002", "SFT-MED-VALIDATION-PLACEBO-NOCEBO-COMPLETE-FAMILY-002"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-ENG-CONSCIOUSNESS-PLACEBO-CROSS-BINDING-PROTOCOL-002",.text generationRule,candidateRecord c])

def censusData : SFT.Engine.CandidateCensus where
  generationRule := generationRule
  grammarBoundary := grammarBoundary
  expectedCardinality := .ofNat candidates.length
  completenessCertificateHash := SFT.Foundation.AdmissionControls.admissionIdentity completenessRecord
  candidates := candidates.map generatedCandidateData

def census : Value := SFT.Engine.censusValue censusData

def decisionData (c : Candidate) : SFT.Engine.CandidateDecision where
  candidateId := candidateId c
  survives := survives c
  reason := decisionReason c
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-ENG-CONSCIOUSNESS-PLACEBO-CROSS-BINDING-PROTOCOL-002",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

def decision (c : Candidate) : Value := SFT.Engine.decisionValue (decisionData c)

def decideCandidate (candidate : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision :=
  match candidates.find? (fun c => SFT.Host.Text.equal (candidateId c) candidate.candidateId) with
  | some c => .ok (decisionData c)
  | none => .error "StopIteration"

def closureData (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence where
  scope := .depthIndependent
  exactBoundary := grammarBoundary
  minimalityPassed := true
  namedShapeUniquenessPassed := true
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [ConsciousnessPlaceboProtocolEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity ConsciousnessPlaceboProtocolEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.EngineeringTranslation.ConsciousnessPlaceboProtocolEntryEvidence
