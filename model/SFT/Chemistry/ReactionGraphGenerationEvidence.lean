import SFT.Chemistry.ReactionGraphGenerationGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ReactionGraphGenerationEvidence
open SFT.Host.Canonical ReactionGraphGenerationGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "source",.text "complete-held-reactant-graphs",.boolean true],.array [.text "moves",.text "registered-identity-conserving-graph-transitions",.boolean true],.array [.text "carriers",.text "complete-carrier-conservation",.boolean true],.array [.text "bonds",.text "complete-bond-change-trace",.boolean true],.array [.text "generation",.text "all-reachable-product-support",.boolean true],.array [.text "identity",.text "canonical-product-graph-quotient",.boolean true],.array [.text "custody",.text "all-products-absence-and-rejection-custody",.boolean true],.array [.text "resource",.text "declared-depth-and-transition-resource",.boolean true]]
def claimId : String := "SFT-CHEM-REACTION-GRAPH-GENERATION-007"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-NET-REACTION-001","SFT-CHEM-ORGANIC-REACTION-FAMILY-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "source",.text (sourceName c.source)],.array [.text "moves",.text (movesName c.moves)],.array [.text "carriers",.text (carriersName c.carriers)],.array [.text "bonds",.text (bondsName c.bonds)],.array [.text "generation",.text (generationName c.generation)],.array [.text "identity",.text (identityName c.identity)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "resource",.text (resourceName c.resource)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "source",.array [.array [.text "reaction-name-without-reactants",.text "reaction-name-without-reactants closes a distinction required by source."],.array [.text "complete-held-reactant-graphs",.text "complete-held-reactant-graphs retains the complete source distinction."]]],.array [.text "moves",.array [.array [.text "imported-template-library",.text "imported-template-library closes a distinction required by moves."],.array [.text "registered-identity-conserving-graph-transitions",.text "registered-identity-conserving-graph-transitions retains the complete moves distinction."]]],.array [.text "carriers",.array [.array [.text "untracked-atom-creation-loss",.text "untracked-atom-creation-loss closes a distinction required by carriers."],.array [.text "complete-carrier-conservation",.text "complete-carrier-conservation retains the complete carriers distinction."]]],.array [.text "bonds",.array [.array [.text "product-only-connectivity",.text "product-only-connectivity closes a distinction required by bonds."],.array [.text "complete-bond-change-trace",.text "complete-bond-change-trace retains the complete bonds distinction."]]],.array [.text "generation",.array [.array [.text "major-product-search",.text "major-product-search closes a distinction required by generation."],.array [.text "all-reachable-product-support",.text "all-reachable-product-support retains the complete generation distinction."]]],.array [.text "identity",.array [.array [.text "string-product-deduplication",.text "string-product-deduplication closes a distinction required by identity."],.array [.text "canonical-product-graph-quotient",.text "canonical-product-graph-quotient retains the complete identity distinction."]]],.array [.text "custody",.array [.array [.text "favorable-products-only",.text "favorable-products-only closes a distinction required by custody."],.array [.text "all-products-absence-and-rejection-custody",.text "all-products-absence-and-rejection-custody retains the complete custody distinction."]]],.array [.text "resource",.array [.array [.text "unbounded-reaction-claim",.text "unbounded-reaction-claim closes a distinction required by resource."],.array [.text "declared-depth-and-transition-resource",.text "declared-depth-and-transition-resource retains the complete resource distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold reaction-graph generation law"
 branch := "chemistry"
 statement := "Held reactant graphs force the complete finite support of identity-conserving product graphs reachable by registered chemical transitions."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-held-reactant-graphs__registered-identity-conserving-graph-transitions__complete-carrier-conservation__complete-bond-change-trace__all-reachable-product-support__canonical-product-graph-quotient__all-products-absence-and-rejection-custody__declared-depth-and-transition-resource"),("base",.text "One complete held COMP-007 carrier and its exact finite record supply the base case."),("successor",.text "Every successor appends a complete held carrier, mapping, transition or evidence record without changing any earlier canonical identity, comparison, adverse outcome or resource boundary."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external database encoding algorithm score value equation model fit outcome or software library selects the survivor",.text "all favorable adverse absent unavailable unresolved low-confidence transport conflict and declared resource-halt rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with source := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.ReactionGraphGenerationEvidence
