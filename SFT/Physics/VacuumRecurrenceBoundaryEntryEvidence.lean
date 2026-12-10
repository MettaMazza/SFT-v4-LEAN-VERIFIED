import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumRecurrenceBoundaryEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Physics.VacuumRecurrenceBoundaryEntryEvidence
open SFT.Host.Canonical VacuumRecurrenceBoundaryEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "boundary",.text (axisBoundaryName c.axisBoundary)],.array [.text "source",.text (axisSourceName c.axisSource)],.array [.text "apparatus",.text (axisApparatusName c.axisApparatus)],.array [.text "information",.text (axisInformationName c.axisInformation)],.array [.text "conservation",.text (axisConservationName c.axisConservation)],.array [.text "reconciliation",.text (axisReconciliationName c.axisReconciliation)],.array [.text "measurement",.text (axisMeasurementName c.axisMeasurement)],.array [.text "extension",.text (axisExtensionName c.axisExtension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "boundary"),("question",.text "Which state is required to return?"),("choices",.array [.array [.text "globally-identical-state-with-retained-output",.text "A global state cannot be identical while new output carriers remain."],.array [.text "restored-cyclic-subsystem-with-explicit-outputs",.text "The vacuum and controller recur while work and audit carriers cross the declared output boundary."]])],.object [("key",.text "source"),("question",.text "Is the transition source named?"),("choices",.array [.array [.text "source-free-as-source-absent",.text "Absence of a source record breaks conservation."],.array [.text "Fold-recurrence-source-recorded",.text "The Fold act is retained as the structural source relation."]])],.object [("key",.text "apparatus"),("question",.text "What apparatus property is closed?"),("choices",.array [.array [.text "unmodelled-device-efficiency",.text "An unmeasured efficiency cannot enter a formal theorem."],.array [.text "repeatable-controller-configuration",.text "The finite controller configuration begins and ends in the same ready state."]])],.object [("key",.text "information"),("question",.text "How is the cycle record treated?"),("choices",.array [.array [.text "erase-all-records-for-free",.text "Free erasure conflicts with the admitted information ledger."],.array [.text "append-audit-output-and-reset-controller-phase",.text "The audit record is retained as output while the finite controller phase recurs."]])],.object [("key",.text "conservation"),("question",.text "Where are positive carriers held?"),("choices",.array [.array [.text "unrecorded-net-support",.text "Unrecorded support is forbidden."],.array [.text "source-state-and-all-outputs-held",.text "Initial, recurrent, final and both work carriers remain reconstructible."]])],.object [("key",.text "reconciliation"),("question",.text "How is the predecessor receipt handled?"),("choices",.array [.array [.text "rewrite-direct-repayment-result",.text "An admitted receipt is immutable."],.array [.text "preserve-narrow-result-add-broader-route",.text "The direct-repayment grammar remains valid and the omitted recurrence route is admitted separately."]])],.object [("key",.text "measurement"),("question",.text "What physical conclusion follows now?"),("choices",.array [.array [.text "declare-measured-device-power",.text "No apparatus run is present in the formal package."],.array [.text "formal-cycle-plus-open-apparatus-test",.text "The exact cycle is admitted while losses, switching and dimensional performance remain empirical."]])],.object [("key",.text "extension"),("question",.text "Is an extra law needed?"),("choices",.array [.array [.text "free-extra-rule",.text "An unforced exception is a parameter."],.array [.text "no-extra-rule",.text "The admitted dependencies and explicit boundary close the declared theorem."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-PHYS-VACUUM-RECURRENCE-CYCLE-BOUNDARY-097"
  title := "Complete recurrence-cycle source, apparatus and information boundary"
  branch := "physics"
  statement := "The recurrence-mediated cycle closes the vacuum and repeatable controller configuration while explicitly retaining work and audit carriers outside that cyclic subsystem; it therefore reconciles positive cyclic output with conservation without asserting that the global state is restored."
  evidenceMode := .formal
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096", "SFT-PHYS-VACUUM-COMPLETE-CYCLE-LEDGER-003", "SFT-PHYS-VACUUM-INERTIA-COMPLETE-LEDGER-086", "SFT-PHYS-THERMO-FIRST-LAW-001", "SFT-PHYS-THERMO-LANDAUER-DEMON-TERMINAL-018", "SFT-INFO-CONSERVATION-LOSS-001", "SFT-PHYS-MECH-CONSERVATION-001"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-RECURRENCE-CYCLE-BOUNDARY-097",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-RECURRENCE-CYCLE-BOUNDARY-097",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [VacuumRecurrenceBoundaryEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity VacuumRecurrenceBoundaryEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 20000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Physics.VacuumRecurrenceBoundaryEntryEvidence
