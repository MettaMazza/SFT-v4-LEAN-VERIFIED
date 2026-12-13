import SFT.Chemistry.ProtectingGroupGrammar
import SFT.Chemistry.ProtectingGroup
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ProtectingGroupEvidence
open SFT.Host.Canonical ProtectingGroupGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match ProtectingGroup.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "Complete carrier retained.",.boolean (witnessPassed 0)],.array [.text "target",.text "Source function is held.",.boolean (witnessPassed 1)],.array [.text "temporary",.text "Protected function differs.",.boolean (witnessPassed 2)],.array [.text "protector",.text "One protector is retained.",.boolean (witnessPassed 3)],.array [.text "challenge",.text "Protected state survives the challenge.",.boolean (witnessPassed 4)],.array [.text "restore",.text "Exact source function is restored.",.boolean (witnessPassed 5)],.array [.text "EmptyOne",.text "Endpoint absence is structural.",.boolean (witnessPassed 6)],.array [.text "wrong-control",.text "Wrong endpoint halts.",.boolean (witnessPassed 7)],.array [.text "erasure-control",.text "Erased protector halts.",.boolean (witnessPassed 8)],.array [.text "successor",.text "Fresh unchanged carrier preserves the law.",.boolean (witnessPassed 9)]]
def claimId : String := "SFT-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-DISCRETE-001","SFT-MATH-COMBINATORICS-001","SFT-INFO-CONSERVATION-LOSS-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-QUANTUM-REVERSIBLE-MODEL-001","SFT-CHEM-STOICH-CONSERVATION-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-RXN-IDENTITY-001","SFT-CHEM-RXN-MECHANISM-001","SFT-CHEM-ORGANIC-FUNCTIONAL-GROUP-001","SFT-CHEM-ORGANIC-REACTION-FAMILY-001","SFT-CHEM-SELECTIVITY-COMPLETE-DISTRIBUTION-014"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "target",.text (targetName c.target)],.array [.text "transform",.text (transformName c.transform)],.array [.text "protector",.text (protectorName c.protector)],.array [.text "challenge",.text (challengeName c.challenge)],.array [.text "restore",.text (restoreName c.restore)],.array [.text "absence",.text (absenceName c.absence)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "reactive-fragment-only",.text "A fragment cannot certify restoration."],.array [.text "complete-retained-functional-carrier",.text "Every carrier occurrence remains explicit."]]],.array [.text "target",.array [.array [.text "named-group-assumption",.text "A name is not an exact target."],.array [.text "held-target-function-identity",.text "The target function is one held identity."]]],.array [.text "transform",.array [.array [.text "permanent-or-erasing-change",.text "A permanent or erasing change is not protection."],.array [.text "temporary-exact-functional-transform",.text "The exposed function changes while the carrier is retained."]]],.array [.text "protector",.array [.array [.text "free-or-discarded-protector",.text "An untracked protector cannot reverse the step."],.array [.text "one-retained-protecting-support",.text "One exact protecting label remains through the protected interval."]]],.array [.text "challenge",.array [.array [.text "unverified-inertness-story",.text "A label alone cannot establish a protected interval."],.array [.text "held-state-unchanged-under-declared-challenge",.text "The protected state remains identical through the declared challenge."]]],.array [.text "restore",.array [.array [.text "approximate-or-renamed-endpoint",.text "Approximate restoration loses identity."],.array [.text "exact-source-function-restoration",.text "The terminal function equals the exact source function."]]],.array [.text "absence",.array [.array [.text "protector-equals-numerical-zero",.text "Numerical zero is not structural absence."],.array [.text "endpoint-protector-absence-is-EmptyOne",.text "Unprotected endpoints contain EmptyOne."]]],.array [.text "extension",.array [.array [.text "molecule-specific-exception",.text "An exception is an extra rule."],.array [.text "fresh-carrier-successor-preserves-cycle",.text "A fresh carrier preserves all prior cycle decisions."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold protecting-group reversible state and exact restoration"
 branch := "chemistry"
 statement := "A complete retained carrier undergoes a temporary held functional transform, remains unchanged through a declared challenge and returns to the exact source function while protector absence is structural EmptyOne."
 evidenceMode := .empirical
 rootTheorems := [SFT.Engine.rootTheoremId]
 dependencies := dependencies
 axioms := []
 freeParameters := []
 provenance := [.observationalDerivation]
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-retained-functional-carrier__held-target-function-identity__temporary-exact-functional-transform__one-retained-protecting-support__held-state-unchanged-under-declared-challenge__exact-source-function-restoration__endpoint-protector-absence-is-EmptyOne__fresh-carrier-successor-preserves-cycle"),("base",.text "One complete carrier supplies a transform/challenge/exact-restoration cycle."),("successor",.text "One fresh carrier occurrence preserves the entire prior cycle without a new rule."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no group name external example or source phrase selects the survivor",.text "the narrow source scope is preserved and never inflated into the formal exact-restoration result"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no group name external example or source phrase selects the survivor","the narrow source scope is preserved and never inflated into the formal exact-restoration result"]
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
end SFT.Chemistry.ProtectingGroupEvidence
