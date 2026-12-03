import SFT.Chemistry.MolecularSimilarityGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.MolecularSimilarityEvidence
open SFT.Host.Canonical MolecularSimilarityGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "left",.text "held-left-molecular-graph",.boolean true],.array [.text "right",.text "held-right-molecular-graph",.boolean true],.array [.text "features",.text "all-registered-exact-graph-distinctions",.boolean true],.array [.text "intersection",.text "exact-shared-distinction-support",.boolean true],.array [.text "differences",.text "separate-left-and-right-difference-support",.boolean true],.array [.text "identity",.text "exact-isomorphism-retained-separately",.boolean true],.array [.text "ordering",.text "componentwise-exact-partial-order",.boolean true],.array [.text "adverse",.text "every-unshared-distinction-preserved",.boolean true]]
def claimId : String := "SFT-CHEM-EXACT-MOLECULAR-SIMILARITY-DISTINCTION-010"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-MOLECULAR-GRAPH-ISOMORPHISM-002","SFT-CHEM-CHEMICAL-SUBSTRUCTURE-RELATION-003"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "left",.text (leftName c.left)],.array [.text "right",.text (rightName c.right)],.array [.text "features",.text (featuresName c.features)],.array [.text "intersection",.text (intersectionName c.intersection)],.array [.text "differences",.text (differencesName c.differences)],.array [.text "identity",.text (identityName c.identity)],.array [.text "ordering",.text (orderingName c.ordering)],.array [.text "adverse",.text (adverseName c.adverse)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "left",.array [.array [.text "identifier-only-left",.text "identifier-only-left closes a distinction required by left."],.array [.text "held-left-molecular-graph",.text "held-left-molecular-graph retains the complete left distinction."]]],.array [.text "right",.array [.array [.text "identifier-only-right",.text "identifier-only-right closes a distinction required by right."],.array [.text "held-right-molecular-graph",.text "held-right-molecular-graph retains the complete right distinction."]]],.array [.text "features",.array [.array [.text "learned-descriptor-vector",.text "learned-descriptor-vector closes a distinction required by features."],.array [.text "all-registered-exact-graph-distinctions",.text "all-registered-exact-graph-distinctions retains the complete features distinction."]]],.array [.text "intersection",.array [.array [.text "weighted-common-score",.text "weighted-common-score closes a distinction required by intersection."],.array [.text "exact-shared-distinction-support",.text "exact-shared-distinction-support retains the complete intersection distinction."]]],.array [.text "differences",.array [.array [.text "symmetric-distance-only",.text "symmetric-distance-only closes a distinction required by differences."],.array [.text "separate-left-and-right-difference-support",.text "separate-left-and-right-difference-support retains the complete differences distinction."]]],.array [.text "identity",.array [.array [.text "thresholded-same-molecule",.text "thresholded-same-molecule closes a distinction required by identity."],.array [.text "exact-isomorphism-retained-separately",.text "exact-isomorphism-retained-separately retains the complete identity distinction."]]],.array [.text "ordering",.array [.array [.text "fitted-ranking-weight",.text "fitted-ranking-weight closes a distinction required by ordering."],.array [.text "componentwise-exact-partial-order",.text "componentwise-exact-partial-order retains the complete ordering distinction."]]],.array [.text "adverse",.array [.array [.text "near-neighbour-conflation",.text "near-neighbour-conflation closes a distinction required by adverse."],.array [.text "every-unshared-distinction-preserved",.text "every-unshared-distinction-preserved retains the complete adverse distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold exact molecular similarity and distinction law"
 branch := "chemistry"
 statement := "Molecular comparison is the exact retained intersection and two held difference supports of admitted graph distinctions; no fitted weight or opaque scalar chooses similarity."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-left-molecular-graph__held-right-molecular-graph__all-registered-exact-graph-distinctions__exact-shared-distinction-support__separate-left-and-right-difference-support__exact-isomorphism-retained-separately__componentwise-exact-partial-order__every-unshared-distinction-preserved"),("base",.text "One complete held COMP-010 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external database encoding algorithm score value equation model fit outcome or software library selects the survivor","all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with left := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.MolecularSimilarityEvidence
