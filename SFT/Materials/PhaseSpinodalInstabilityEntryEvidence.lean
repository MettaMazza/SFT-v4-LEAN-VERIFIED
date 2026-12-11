import SFT.Foundation.AdmissionControls
import SFT.Materials.PhaseSpinodalInstabilityEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Materials.PhaseSpinodalInstabilityEntryEvidence
open SFT.Host.Canonical PhaseSpinodalInstabilityEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "carrier",.text (carrierAxisName c.carrierAxis)],.array [.text "relation",.text (relationAxisName c.relationAxis)],.array [.text "organization",.text (organizationAxisName c.organizationAxis)],.array [.text "observation",.text (observationAxisName c.observationAxis)],.array [.text "record",.text (recordAxisName c.recordAxis)],.array [.text "provenance",.text (provenanceAxisName c.provenanceAxis)],.array [.text "generality",.text (generalityAxisName c.generalityAxis)],.array [.text "extension",.text (extensionAxisName c.extensionAxis)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "carrier"),("question",.text "What carries the phase distinction?"),("choices",.array [.array [.text "phase-name-or-answer-only",.text "A phase name without its specimen carrier cannot reconstruct the state."],.array [.text "complete-positive-specimen-and-phase-carrier",.text "Every constituent and phase label remains held."]])],.object [("key",.text "relation"),("question",.text "Which generated relation survives?"),("choices",.array [.array [.text "imported-continuum-fit-or-lookup",.text "An imported equation, fit or lookup does not force a Fold law."],.array [.text "three-site-separation-amplifying-or-restoring-instability-ledger",.text "The exact finite relation uniquely retains all required distinctions."]])],.object [("key",.text "organization"),("question",.text "What phase organization remains?"),("choices",.array [.array [.text "single-average-or-endpoint-erasure",.text "A single average erases coexistence, paths and transformation histories."],.array [.text "complete-phase-component-path-organization",.text "All phases, components, sites and path records remain recoverable."]])],.object [("key",.text "observation"),("question",.text "What defines the observation class?"),("choices",.array [.array [.text "specimen-method-condition-scale-erased",.text "An unrecorded boundary does not identify the observation."],.array [.text "specimen-method-condition-scale-uncertainty-held",.text "The complete observation boundary is retained."]])],.object [("key",.text "record"),("question",.text "What proof record is emitted?"),("choices",.array [.array [.text "headline-only",.text "A headline has no reproducible candidate or transition trace."],.array [.text "complete-state-transition-resource-trace",.text "Candidates, eliminations, transitions and resources are recorded."]])],.object [("key",.text "provenance"),("question",.text "What selects the law?"),("choices",.array [.array [.text "target-authority-or-prior-model",.text "External authority tests the result but cannot select it."],.array [.text "root-bound-forward-forcing",.text "Every choice traces to the root theorem through admitted dependencies."]])],.object [("key",.text "generality"),("question",.text "What closes the class?"),("choices",.array [.array [.text "selected-specimen-or-finite-lookup",.text "One favourable specimen does not establish the successor."],.array [.text "positive-finite-successor-closure",.text "Every lawful positive successor preserves the relation."]])],.object [("key",.text "extension"),("question",.text "May an extra selector enter?"),("choices",.array [.array [.text "free-fit-exception-or-extra-rule",.text "An extra choice can manufacture a result."],.array [.text "no-extra-rule",.text "No axiom, fit, exception or target-derived selector is admitted."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-MAT-PHASE-SPINODAL-INSTABILITY-005"
  title := "Spinodal-equivalent instability organization"
  branch := "materials"
  statement := "A finite composition neighbourhood is separation-amplifying exactly when the doubled centre energy count exceeds the two-neighbour sum; the opposed orientation and equality boundary remain labels, never negative curvature."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-MATH-EXACT-ARITHMETIC-001", "SFT-MATH-DISCRETE-001", "SFT-MATH-COMBINATORICS-001", "SFT-MATH-GRAPH-NETWORK-001", "SFT-MATH-ORDER-LATTICE-001", "SFT-MATH-GEOMETRY-TOPOLOGY-001", "SFT-MATH-DYNAMICAL-SYSTEMS-001", "SFT-MATH-LOGIC-PROOF-001", "SFT-INFO-SYMBOL-DISTINCTION-001", "SFT-INFO-CONSERVATION-LOSS-001", "SFT-CHEM-PHASE-RULE-STRUCTURAL-011", "SFT-CHEM-ONE-COMPONENT-PHASE-BOUNDARY-012", "SFT-CHEM-MULTICOMPONENT-PHASE-DIAGRAM-013", "SFT-MAT-MEAS-MATERIAL-001", "SFT-MAT-MEAS-SPECIMEN-001", "SFT-MAT-MEAS-PHASE-001", "SFT-MAT-MEAS-TRACEABILITY-001", "SFT-MAT-MICRO-MULTISCALE-CORRESPONDENCE-009", "SFT-MAT-PHASE-METASTABLE-RETENTION-004"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-PHASE-SPINODAL-INSTABILITY-005",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-PHASE-SPINODAL-INSTABILITY-005",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [PhaseSpinodalInstabilityEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity PhaseSpinodalInstabilityEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Materials.PhaseSpinodalInstabilityEntryEvidence
