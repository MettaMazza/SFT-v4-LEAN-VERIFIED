import SFT.Foundation.AdmissionControls
import SFT.AstronomyCosmology.PriorReturnFamilyEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.AstronomyCosmology.PriorReturnFamilyEntryEvidence
open SFT.Host.Canonical PriorReturnFamilyEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "relation",.text (relationName c.relation)],.array [.text "scope",.text (scopeName c.scope)],.array [.text "records",.text (recordsName c.records)],.array [.text "enumeration",.text (enumerationName c.enumeration)],.array [.text "target",.text (targetName c.target)],.array [.text "outcomes",.text (outcomesName c.outcomes)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "carrier"),("question",.text "Which carrier survives?"),("choices",.array [.array [.text "continuum-or-signed-carrier",.text "It imports a prohibited grammar."],.array [.text "exact-positive-fold-parts-and-counts",.text "Only exact positive Fold parts and counts occur."]])],.object [("key",.text "relation"),("question",.text "Which mechanism survives?"),("choices",.array [.array [.text "name-or-fit-only",.text "A label or fit is not a derivation."],.array [.text "sealed-earth-astronomy-family-versus-registered-observations",.text "Only identity-first, post-seal source reconstruction may establish correspondence."]])],.object [("key",.text "scope"),("question",.text "Which scope survives?"),("choices",.array [.array [.text "universal-dimensional-overreach",.text "Normalized structure cannot set every dimensional target."],.array [.text "normalized-law-measured-correspondence-separate",.text "The exact structure and measured translation remain distinct."]])],.object [("key",.text "records"),("question",.text "Which records survive?"),("choices",.array [.array [.text "selected-favorable-record",.text "Selection destroys empirical force."],.array [.text "complete-source-and-adverse-record",.text "All target and control rows remain held."]])],.object [("key",.text "enumeration"),("question",.text "How are alternatives exhausted?"),("choices",.array [.array [.text "selected-example",.text "One example cannot force uniqueness."],.array [.text "complete-declared-product",.text "Every registered form occurs once."]])],.object [("key",.text "target"),("question",.text "When is target content opened?"),("choices",.array [.array [.text "target-before-seal",.text "Pre-seal access is fitting."],.array [.text "derivation-seal-before-target",.text "Targets remain inaccessible until closure."]])],.object [("key",.text "outcomes"),("question",.text "Which outcomes survive?"),("choices",.array [.array [.text "favorable-only",.text "Unfavorable evidence cannot be discarded."],.array [.text "favorable-adverse-absent-heterogeneous-unresolved",.text "Every result class remains distinct."]])],.object [("key",.text "extension"),("question",.text "Is an extra rule needed?"),("choices",.array [.array [.text "free-exception",.text "A free exception is an unforced parameter."],.array [.text "no-extra-rule",.text "Dependencies close the frozen boundary."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-ASTRO-VALIDATION-PRIOR-COMPLETE-FAMILY-002"
  title := "Complete post-seal Earth/Astronomy prior comparison"
  branch := "astronomy_cosmology"
  statement := "The sealed five-law family and five protected exact dependencies are compared with separately registered Earth, solar, planetary, galactic, abundance and transient observations while preserving every result class."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-ASTRO-LITHIUM-SEVEN-ONE-FOLD-DEPLETION-002", "SFT-PHYS-PARKER-PROTON-ENERGY-TERMINAL-028", "SFT-ASTRO-TULLY-FISHER-001", "SFT-PHYS-VALIDATION-GRAVITATIONAL-WAVE-CHIRP-RINGDOWN-074", "SFT-PHYS-MEAS-TARGET-CUSTODY-001"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-ASTRO-VALIDATION-PRIOR-COMPLETE-FAMILY-002",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-ASTRO-VALIDATION-PRIOR-COMPLETE-FAMILY-002",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [PriorReturnFamilyEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity PriorReturnFamilyEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.AstronomyCosmology.PriorReturnFamilyEntryEvidence
