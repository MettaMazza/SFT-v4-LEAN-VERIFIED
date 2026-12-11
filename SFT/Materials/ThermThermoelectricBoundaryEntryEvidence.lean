import SFT.Foundation.AdmissionControls
import SFT.Materials.ThermThermoelectricBoundaryEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Materials.ThermThermoelectricBoundaryEntryEvidence
open SFT.Host.Canonical ThermThermoelectricBoundaryEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "carrier",.text (carrierAxisName c.carrierAxis)],.array [.text "relation",.text (relationAxisName c.relationAxis)],.array [.text "path",.text (pathAxisName c.pathAxis)],.array [.text "observation",.text (observationAxisName c.observationAxis)],.array [.text "record",.text (recordAxisName c.recordAxis)],.array [.text "provenance",.text (provenanceAxisName c.provenanceAxis)],.array [.text "generality",.text (generalityAxisName c.generalityAxis)],.array [.text "extension",.text (extensionAxisName c.extensionAxis)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "carrier"),("question",.text "carrier?"),("choices",.array [.array [.text "answer-only",.text "thermal carrier erased"],.array [.text "complete-positive-thermal-carrier",.text "all carriers retained"]])],.object [("key",.text "relation"),("question",.text "relation?"),("choices",.array [.array [.text "imported-fit-or-continuum",.text "not forced"],.array [.text "seebeck-squared-temperature-over-resistivity-conductivity-boundary",.text "exact relation"]])],.object [("key",.text "path"),("question",.text "path?"),("choices",.array [.array [.text "endpoint-only",.text "transition erased"],.array [.text "complete-interface-scattering-phase-cycle-path",.text "path retained"]])],.object [("key",.text "observation"),("question",.text "conditions?"),("choices",.array [.array [.text "condition-erased",.text "not reproducible"],.array [.text "specimen-method-temperature-scale-uncertainty-held",.text "conditions retained"]])],.object [("key",.text "record"),("question",.text "record?"),("choices",.array [.array [.text "headline-only",.text "not reproducible"],.array [.text "complete-state-transition-resource-trace",.text "trace retained"]])],.object [("key",.text "provenance"),("question",.text "selector?"),("choices",.array [.array [.text "target-authority-or-prior-model",.text "external selector"],.array [.text "root-bound-forward-forcing",.text "root forced"]])],.object [("key",.text "generality"),("question",.text "closure?"),("choices",.array [.array [.text "selected-instance",.text "no successor"],.array [.text "positive-finite-successor-closure",.text "successor preserved"]])],.object [("key",.text "extension"),("question",.text "extra rule?"),("choices",.array [.array [.text "free-fit-exception-or-extra-rule",.text "manufactured"],.array [.text "no-extra-rule",.text "no selector"]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-MAT-THERM-THERMOELECTRIC-BOUNDARY-005"
  title := "Thermoelectric coupled-response performance boundary"
  branch := "materials"
  statement := "Thermoelectric performance is the exact coupled rational relation of the Seebeck carrier squared and temperature carrier to retained resistivity and thermal-conductivity carriers."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-MATH-EXACT-ARITHMETIC-001", "SFT-MATH-DISCRETE-001", "SFT-MATH-GEOMETRY-TOPOLOGY-001", "SFT-MATH-DYNAMICAL-SYSTEMS-001", "SFT-INFO-CONSERVATION-LOSS-001", "SFT-MAT-MEAS-MATERIAL-001", "SFT-MAT-MEAS-SPECIMEN-001", "SFT-MAT-MEAS-PROPERTY-001", "SFT-MAT-MEAS-TRACEABILITY-001", "SFT-MAT-THERM-HEAT-CAPACITY-001", "SFT-MAT-THERM-CONDUCTION-001", "SFT-MAT-THERM-EXPANSION-001", "SFT-MAT-CRYST-PHONON-THERMAL-LIMITS-002", "SFT-MAT-PHASE-TIME-TEMPERATURE-010", "SFT-MAT-MECH-FATIGUE-009", "SFT-MAT-MECH-FRACTURE-ENERGY-007", "SFT-MAT-THERM-RADIATIVE-TRANSPORT-004"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-THERM-THERMOELECTRIC-BOUNDARY-005",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-THERM-THERMOELECTRIC-BOUNDARY-005",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [ThermThermoelectricBoundaryEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity ThermThermoelectricBoundaryEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Materials.ThermThermoelectricBoundaryEntryEvidence
