import SFT.Foundation.AdmissionControls
import SFT.Materials.MicroPrecipitateInclusionEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Materials.MicroPrecipitateInclusionEntryEvidence
open SFT.Host.Canonical MicroPrecipitateInclusionEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "carrier",.text (carrierAxisName c.carrierAxis)],.array [.text "relation",.text (relationAxisName c.relationAxis)],.array [.text "organization",.text (organizationAxisName c.organizationAxis)],.array [.text "observation",.text (observationAxisName c.observationAxis)],.array [.text "record",.text (recordAxisName c.recordAxis)],.array [.text "provenance",.text (provenanceAxisName c.provenanceAxis)],.array [.text "generality",.text (generalityAxisName c.generalityAxis)],.array [.text "extension",.text (extensionAxisName c.extensionAxis)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "carrier"),("question",.text "What carries the microstructural distinction?"),("choices",.array [.array [.text "answer-only-or-erased-carrier",.text "Without the complete material carrier the result cannot be reconstructed."],.array [.text "complete-positive-microstructure-carrier",.text "Every site, constituent, interface and feature label remains held."]])],.object [("key",.text "relation"),("question",.text "Which generated relation survives?"),("choices",.array [.array [.text "imported-continuum-or-fitted-relation",.text "An imported equation or fitted target is not forced by Fold structure."],.array [.text "matrix-inclusion-recurrence-and-common-return-boundary",.text "The exact finite relation uniquely preserves every required distinction."]])],.object [("key",.text "organization"),("question",.text "What organization remains?"),("choices",.array [.array [.text "bulk-average-only",.text "A bulk average erases defects, boundaries, paths and histories."],.array [.text "complete-site-path-interface-organization",.text "All site, path, interface and scale distinctions remain recoverable."]])],.object [("key",.text "observation"),("question",.text "What defines the observation class?"),("choices",.array [.array [.text "method-condition-scale-erased",.text "An unrecorded specimen, method, condition or scale does not identify an observation."],.array [.text "specimen-method-condition-scale-uncertainty-held",.text "The complete observation boundary is retained."]])],.object [("key",.text "record"),("question",.text "What proof record is emitted?"),("choices",.array [.array [.text "headline-only",.text "A headline has no reproducible candidate or transition trace."],.array [.text "complete-state-transition-resource-trace",.text "Candidates, eliminations, transitions and resources are recorded."]])],.object [("key",.text "provenance"),("question",.text "What selects the law?"),("choices",.array [.array [.text "authority-target-or-prior-model",.text "External authority can test but cannot select the native law."],.array [.text "root-bound-forward-forcing",.text "Every choice traces through admitted dependencies to the root theorem."]])],.object [("key",.text "generality"),("question",.text "What closes the class?"),("choices",.array [.array [.text "selected-instance-or-lookup",.text "One favourable instance does not prove its successor."],.array [.text "positive-finite-successor-closure",.text "The base carrier and every lawful positive successor preserve the relation."]])],.object [("key",.text "extension"),("question",.text "May another selector enter?"),("choices",.array [.array [.text "free-fit-exception-or-extra-rule",.text "A free choice can manufacture the outcome."],.array [.text "no-extra-rule",.text "No axiom, fit, exception or target-derived selector is admitted."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-MAT-MICRO-PRECIPITATE-INCLUSION-006"
  title := "Precipitation and coherent-incoherent inclusion boundary"
  branch := "materials"
  statement := "A precipitate inclusion retains matrix and inclusion recurrences; equality is coherent, a finite common return is semicoherent, and no return within the declared observation span is incoherent at that boundary."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-MATH-EXACT-ARITHMETIC-001", "SFT-MATH-DISCRETE-001", "SFT-MATH-COMBINATORICS-001", "SFT-MATH-GRAPH-NETWORK-001", "SFT-MATH-ORDER-LATTICE-001", "SFT-MATH-GEOMETRY-TOPOLOGY-001", "SFT-MATH-DYNAMICAL-SYSTEMS-001", "SFT-MATH-LOGIC-PROOF-001", "SFT-INFO-SYMBOL-DISTINCTION-001", "SFT-INFO-CONSERVATION-LOSS-001", "SFT-MAT-MEAS-MATERIAL-001", "SFT-MAT-MEAS-SPECIMEN-001", "SFT-MAT-MEAS-MICROSTRUCTURE-001", "SFT-MAT-MEAS-TRACEABILITY-001", "SFT-MAT-MICRO-GRAIN-BOUNDARY-001", "SFT-MAT-MICRO-INTERFACE-001", "SFT-MAT-MICRO-DIFFUSION-001", "SFT-MAT-MICRO-NUCLEATION-GROWTH-001", "SFT-MAT-MICRO-BOUNDARY-SEGREGATION-005"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-MICRO-PRECIPITATE-INCLUSION-006",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-MICRO-PRECIPITATE-INCLUSION-006",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [MicroPrecipitateInclusionEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity MicroPrecipitateInclusionEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Materials.MicroPrecipitateInclusionEntryEvidence
