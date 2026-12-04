import SFT.Foundation.AdmissionControls
import SFT.SocialCollectiveSystems.ExactSocialFamilyEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.SocialCollectiveSystems.ExactSocialFamilyEntryEvidence
open SFT.Host.Canonical ExactSocialFamilyEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "relation",.text (relationName c.relation)],.array [.text "context",.text (contextName c.context)],.array [.text "records",.text (recordsName c.records)],.array [.text "enumeration",.text (enumerationName c.enumeration)],.array [.text "target",.text (targetName c.target)],.array [.text "outcomes",.text (outcomesName c.outcomes)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "carrier"),("question",.text "carrier?"),("choices",.array [.array [.text "signed-continuum",.text "prohibited grammar"],.array [.text "exact-positive-parts-and-labels",.text "exact carriers only"]])],.object [("key",.text "relation"),("question",.text "mechanism?"),("choices",.array [.array [.text "name-or-fit",.text "not a derivation"],.array [.text "sealed-social-family-versus-cross-context-observations",.text "Only post-seal source-bound reconstruction establishes correspondence."]])],.object [("key",.text "context"),("question",.text "scope?"),("choices",.array [.array [.text "universalized-context",.text "historical overreach"],.array [.text "declared-context",.text "context retained"]])],.object [("key",.text "records"),("question",.text "records?"),("choices",.array [.array [.text "aggregate-only",.text "hides distinctions"],.array [.text "complete-agent-institution-time-record",.text "distinctions retained"]])],.object [("key",.text "enumeration"),("question",.text "alternatives?"),("choices",.array [.array [.text "selected-example",.text "incomplete"],.array [.text "complete-product",.text "all forms"]])],.object [("key",.text "target"),("question",.text "target access?"),("choices",.array [.array [.text "before-seal",.text "fitting"],.array [.text "after-seal",.text "one-way custody"]])],.object [("key",.text "outcomes"),("question",.text "outcomes?"),("choices",.array [.array [.text "favorable-only",.text "selection"],.array [.text "favorable-adverse-broken-reversed-unresolved",.text "all held"]])],.object [("key",.text "extension"),("question",.text "extra rule?"),("choices",.array [.array [.text "free-exception",.text "unforced"],.array [.text "no-extra-rule",.text "closed"]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-SOCIAL-VALIDATION-EXACT-COMPLETE-FAMILY-002"
  title := "Complete post-seal exact Social comparison"
  branch := "social_collective"
  statement := "The sealed three-law family is compared across separately registered inequality, polarization/consensus and cycle observations with full context retention."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-SOCIAL-DISSIPATIVE-PERIOD-TWO-CYCLE-002", "SFT-SOCIAL-CAUSAL-INFERENCE-001", "SFT-SOCIAL-CONTINGENCY-001", "SFT-PHYS-MEAS-TARGET-CUSTODY-001"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-SOCIAL-VALIDATION-EXACT-COMPLETE-FAMILY-002",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-SOCIAL-VALIDATION-EXACT-COMPLETE-FAMILY-002",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [ExactSocialFamilyEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity ExactSocialFamilyEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.SocialCollectiveSystems.ExactSocialFamilyEntryEvidence
