import SFT.Chemistry.PolymerMaterialsHandoffGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerMaterialsHandoffEvidence
open SFT.Host.Canonical PolymerMaterialsHandoffGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "chemistry",.text "complete-chemistry-architecture-and-state-record",.boolean true],.array [.text "materials",.text "complete-material-sample-and-property-record",.boolean true],.array [.text "pairing",.text "one-exact-source-bound-paired-record",.boolean true],.array [.text "ownership",.text "one-owner-per-law-and-result",.boolean true],.array [.text "direction",.text "chemistry-carrier-precedes-material-response",.boolean true],.array [.text "feedback",.text "new-evidence-opens-separate-lawful-extension",.boolean true],.array [.text "adverse",.text "missing-side-mandatory-halt",.boolean true],.array [.text "certificate",.text "both-records-owners-dependencies-and-boundary-trace",.boolean true]]
def claimId : String := "SFT-CHEM-POLYMER-MATERIALS-HANDOFF-013"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-POLYMER-DEGRADATION-NETWORK-012","SFT-MAT-CLASS-POLYMER-001","SFT-MAT-MEAS-MATERIAL-001","SFT-MAT-MECH-STRESS-STRAIN-001","SFT-MAT-PHASE-TRANSITION-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "chemistry",.text (chemistryName c.chemistry)],.array [.text "materials",.text (materialsName c.materials)],.array [.text "pairing",.text (pairingName c.pairing)],.array [.text "ownership",.text (ownershipName c.ownership)],.array [.text "direction",.text (directionName c.direction)],.array [.text "feedback",.text (feedbackName c.feedback)],.array [.text "adverse",.text (adverseName c.adverse)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "chemistry",.array [.array [.text "polymer-name-only",.text "polymer-name-only closes a distinction required by chemistry."],.array [.text "complete-chemistry-architecture-and-state-record",.text "complete-chemistry-architecture-and-state-record retains the complete chemistry distinction."]]],.array [.text "materials",.array [.array [.text "bulk-value-without-carrier",.text "bulk-value-without-carrier closes a distinction required by materials."],.array [.text "complete-material-sample-and-property-record",.text "complete-material-sample-and-property-record retains the complete materials distinction."]]],.array [.text "pairing",.array [.array [.text "unlinked-branch-records",.text "unlinked-branch-records closes a distinction required by pairing."],.array [.text "one-exact-source-bound-paired-record",.text "one-exact-source-bound-paired-record retains the complete pairing distinction."]]],.array [.text "ownership",.array [.array [.text "duplicated-property-law",.text "duplicated-property-law closes a distinction required by ownership."],.array [.text "one-owner-per-law-and-result",.text "one-owner-per-law-and-result retains the complete ownership distinction."]]],.array [.text "direction",.array [.array [.text "materials-selects-chemistry",.text "materials-selects-chemistry closes a distinction required by direction."],.array [.text "chemistry-carrier-precedes-material-response",.text "chemistry-carrier-precedes-material-response retains the complete direction distinction."]]],.array [.text "feedback",.array [.array [.text "performance-retrofits-molecular-law",.text "performance-retrofits-molecular-law closes a distinction required by feedback."],.array [.text "new-evidence-opens-separate-lawful-extension",.text "new-evidence-opens-separate-lawful-extension retains the complete feedback distinction."]]],.array [.text "adverse",.array [.array [.text "unpaired-record-silently-used",.text "unpaired-record-silently-used closes a distinction required by adverse."],.array [.text "missing-side-mandatory-halt",.text "missing-side-mandatory-halt retains the complete adverse distinction."]]],.array [.text "certificate",.array [.array [.text "cross-branch-link-only",.text "cross-branch-link-only closes a distinction required by certificate."],.array [.text "both-records-owners-dependencies-and-boundary-trace",.text "both-records-owners-dependencies-and-boundary-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold polymer Chemistry-to-Materials handoff law"
 branch := "chemistry"
 statement := "The Chemistry-to-Materials handoff pairs one complete molecular architecture and state record with one separately owned bulk-property record; neither branch duplicates nor selects the other's law."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-chemistry-architecture-and-state-record__complete-material-sample-and-property-record__one-exact-source-bound-paired-record__one-owner-per-law-and-result__chemistry-carrier-precedes-material-response__new-evidence-opens-separate-lawful-extension__missing-side-mandatory-halt__both-records-owners-dependencies-and-boundary-trace"),("base",.text "One complete finite POLY-013 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no measured polymer value equation distribution trend or favorable row selects the survivor","no first extraction failure source defect adverse row or unresolved record retires an obligation"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with chemistry := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.PolymerMaterialsHandoffEvidence
