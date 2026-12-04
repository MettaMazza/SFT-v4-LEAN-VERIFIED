import SFT.Foundation.AdmissionControls
import SFT.Chemistry.SmithiumFamilyObservationEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.SmithiumFamilyObservationEntryEvidence
open SFT.Host.Canonical SmithiumFamilyObservationEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "coordinate",.text (coordinateName c.coordinate)],.array [.text "conservation",.text (conservationName c.conservation)],.array [.text "relation",.text (relationName c.relation)],.array [.text "enumeration",.text (enumerationName c.enumeration)],.array [.text "measurement",.text (measurementName c.measurement)],.array [.text "record",.text (recordName c.record)],.array [.text "absence",.text (absenceName c.absence)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "coordinate"),("question",.text "Which element carrier is retained?"),("choices",.array [.array [.text "selected-element-name",.text "A selected name does not reconstruct a nuclear/electronic coordinate."],.array [.text "sealed-126-184-310-coordinate",.text "The admitted Smithium predecessor fixes all three positive coordinates."]])],.object [("key",.text "conservation"),("question",.text "Which transformations are lawful?"),("choices",.array [.array [.text "outcome-only-transformation",.text "An outcome without the complete carrier ledger can hide loss or invention."],.array [.text "complete-positive-carrier-ledger",.text "Every proton, neutron, mass and electron carrier is retained or explicitly transferred."]])],.object [("key",.text "relation"),("question",.text "Which family relation survives?"),("choices",.array [.array [.text "free-or-imported-relation",.text "A free or imported relation is not forced by the dependencies."],.array [.text "sealed-seven-law-family-versus-complete-official-source-record",.text "The formal family remains fixed while each official source row and standing-prediction status is retained after seal."]])],.object [("key",.text "enumeration"),("question",.text "How are alternatives exhausted?"),("choices",.array [.array [.text "selected-favourable-example",.text "One favourable example cannot establish uniqueness."],.array [.text "complete-declared-product",.text "Every form inside the frozen grammar occurs exactly once."]])],.object [("key",.text "measurement"),("question",.text "May an observed value select the law?"),("choices",.array [.array [.text "target-before-seal",.text "Target access before the derivation seal is fitting."],.array [.text "formal-seal-before-target-access",.text "The exact law closes before any external outcome is opened."]])],.object [("key",.text "record"),("question",.text "Which external outcomes remain?"),("choices",.array [.array [.text "favourable-only-record",.text "Selective retention destroys empirical falsifiability."],.array [.text "favourable-adverse-absent-unresolved-held",.text "Every result class remains visible and separately typed."]])],.object [("key",.text "absence"),("question",.text "How is an unavailable magnitude represented?"),("choices",.array [.array [.text "invented-numerical-placeholder",.text "A placeholder turns absence into a false number."],.array [.text "structural-absence-and-explicit-halt",.text "The unavailable value is held as absence and numerical evaluation halts."]])],.object [("key",.text "extension"),("question",.text "Is an exception required?"),("choices",.array [.array [.text "free-extra-rule",.text "An exception is an unforced parameter."],.array [.text "no-extra-rule",.text "The admitted dependencies exhaust the frozen boundary."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001"
  title := "Complete post-seal Smithium external-status record"
  branch := "chemistry"
  statement := "The seven sealed Smithium consequence laws are compared after sealing with official IUPAC production, identification and current-boundary records and the NIST E1 selection-rule record."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-CHEM-SMITHIUM-JOINT-DETECTION-001", "SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001", "SFT-PHYS-MEAS-TARGET-CUSTODY-001", "SFT-PHYS-MEAS-UNCERTAINTY-001"]
  axioms := []
  freeParameters := []
  provenance := [.observationalDerivation]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [SmithiumFamilyObservationEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity SmithiumFamilyObservationEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Chemistry.SmithiumFamilyObservationEntryEvidence
