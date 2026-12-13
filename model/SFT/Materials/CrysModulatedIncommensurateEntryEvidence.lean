import SFT.Foundation.AdmissionControls
import SFT.Materials.CrysModulatedIncommensurateEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Materials.CrysModulatedIncommensurateEntryEvidence
open SFT.Host.Canonical CrysModulatedIncommensurateEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "carrier",.text (carrierAxisName c.carrierAxis)],.array [.text "relation",.text (relationAxisName c.relationAxis)],.array [.text "organization",.text (organizationAxisName c.organizationAxis)],.array [.text "observation",.text (observationAxisName c.observationAxis)],.array [.text "record",.text (recordAxisName c.recordAxis)],.array [.text "provenance",.text (provenanceAxisName c.provenanceAxis)],.array [.text "generality",.text (generalityAxisName c.generalityAxis)],.array [.text "extension",.text (extensionAxisName c.extensionAxis)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "carrier"),("question",.text "What carries the crystallographic distinction?"),("choices",.array [.array [.text "answer-only-or-erased-carrier",.text "An answer without its specimen and constituent carrier cannot be reconstructed."],.array [.text "complete-positive-material-carrier",.text "Every constituent, path and specimen label remains held."]])],.object [("key",.text "relation"),("question",.text "Which relation survives?"),("choices",.array [.array [.text "imported-continuum-or-fitted-relation",.text "An imported equation or fitted target relation does not follow from Fold structure."],.array [.text "independent-modulation-successor-and-compound-index-ledger",.text "The exact generated relation is the sole distinction-preserving form."]])],.object [("key",.text "organization"),("question",.text "What organization is retained?"),("choices",.array [.array [.text "average-structure-only",.text "Averages merge phase, disorder and domain distinctions required by the claim."],.array [.text "complete-local-and-reciprocal-organization",.text "Local, reciprocal, domain and history distinctions remain separately recoverable."]])],.object [("key",.text "observation"),("question",.text "What defines the observation class?"),("choices",.array [.array [.text "method-condition-boundary-erased",.text "An unrecorded probe, condition or scale cannot identify the observation."],.array [.text "probe-condition-scale-and-uncertainty-held",.text "The specimen, probe, condition, scale and uncertainty boundary remain explicit."]])],.object [("key",.text "record"),("question",.text "What proof record is required?"),("choices",.array [.array [.text "headline-value-only",.text "A headline cannot reproduce the state transition or eliminated alternatives."],.array [.text "complete-state-transition-resource-trace",.text "The complete candidate, transition, result and retained/lost distinction trace is recorded."]])],.object [("key",.text "provenance"),("question",.text "What selects the law?"),("choices",.array [.array [.text "authority-measurement-or-prior-model",.text "Authority and target data can test but cannot select a Fold law."],.array [.text "root-bound-forward-forcing",.text "Every decision traces through admitted dependencies to the root theorem."]])],.object [("key",.text "generality"),("question",.text "What closes the generated class?"),("choices",.array [.array [.text "selected-example-or-finite-lookup",.text "A favourable instance has no successor certificate."],.array [.text "positive-finite-successor-closure",.text "The base carrier and every lawful positive successor preserve the relation."]])],.object [("key",.text "extension"),("question",.text "May an extra selector be added?"),("choices",.array [.array [.text "free-fit-exception-or-extra-rule",.text "A free choice can manufacture the target answer."],.array [.text "no-extra-rule",.text "No axiom, fit, target-derived constant or exception is present."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-MAT-CRYS-MODULATED-INCOMMENSURATE-007"
  title := "Incommensurate and modulated structure organization"
  branch := "materials"
  statement := "An incommensurate modulation is an independent nonclosing successor fibre over the base lattice, forcing compound main/satellite indices without irrational proof coordinates."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001", "SFT-MATH-EXACT-ARITHMETIC-001", "SFT-MATH-DISCRETE-001", "SFT-MATH-COMBINATORICS-001", "SFT-MATH-GRAPH-NETWORK-001", "SFT-MATH-ORDER-LATTICE-001", "SFT-MATH-GEOMETRY-TOPOLOGY-001", "SFT-MATH-LOGIC-PROOF-001", "SFT-INFO-SYMBOL-DISTINCTION-001", "SFT-INFO-CONSERVATION-LOSS-001", "SFT-MAT-MEAS-MATERIAL-001", "SFT-MAT-MEAS-SPECIMEN-001", "SFT-MAT-MEAS-MICROSTRUCTURE-001", "SFT-MAT-MEAS-TRACEABILITY-001", "SFT-MAT-CRYST-LATTICE-001", "SFT-MAT-CRYST-UNIT-CELL-001", "SFT-MAT-CRYST-RECIPROCAL-001", "SFT-CHEM-XRAY-DIFFRACTION-STRUCTURE-016", "SFT-MAT-CRYST-QUASICRYSTAL-001", "SFT-MAT-CRYS-TWIN-DOMAIN-006"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-CRYS-MODULATED-INCOMMENSURATE-007",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-CRYS-MODULATED-INCOMMENSURATE-007",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [CrysModulatedIncommensurateEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity CrysModulatedIncommensurateEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Materials.CrysModulatedIncommensurateEntryEvidence
