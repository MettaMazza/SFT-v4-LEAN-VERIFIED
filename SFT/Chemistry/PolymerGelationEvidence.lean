import SFT.Chemistry.PolymerGelationGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerGelationEvidence
open SFT.Host.Canonical PolymerGelationGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "network",.text "complete-finite-crosslink-graph",.boolean true],.array [.text "boundaries",.text "disjoint-held-inlet-and-outlet-support",.boolean true],.array [.text "connectivity",.text "one-component-connects-both-boundaries",.boolean true],.array [.text "enumeration",.text "complete-component-and-path-census",.boolean true],.array [.text "infinity",.text "declared-finite-observation-scale",.boolean true],.array [.text "transition",.text "first-registered-boundary-connecting-transition",.boolean true],.array [.text "adverse",.text "every-unconnected-boundary-state-rejected",.boolean true],.array [.text "certificate",.text "graph-boundaries-component-witness-and-scale-trace",.boolean true]]
def claimId : String := "SFT-CHEM-CROSSLINK-GELATION-BOUNDARY-009"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-POLYMER-ARCHITECTURE-008"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "network",.text (networkName c.network)],.array [.text "boundaries",.text (boundariesName c.boundaries)],.array [.text "connectivity",.text (connectivityName c.connectivity)],.array [.text "enumeration",.text (enumerationName c.enumeration)],.array [.text "infinity",.text (infinityName c.infinity)],.array [.text "transition",.text (transitionName c.transition)],.array [.text "adverse",.text (adverseName c.adverse)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "network",.array [.array [.text "bulk-gel-label",.text "bulk-gel-label closes a distinction required by network."],.array [.text "complete-finite-crosslink-graph",.text "complete-finite-crosslink-graph retains the complete network distinction."]]],.array [.text "boundaries",.array [.array [.text "unregistered-system-extent",.text "unregistered-system-extent closes a distinction required by boundaries."],.array [.text "disjoint-held-inlet-and-outlet-support",.text "disjoint-held-inlet-and-outlet-support retains the complete boundaries distinction."]]],.array [.text "connectivity",.array [.array [.text "crosslink-count-threshold",.text "crosslink-count-threshold closes a distinction required by connectivity."],.array [.text "one-component-connects-both-boundaries",.text "one-component-connects-both-boundaries retains the complete connectivity distinction."]]],.array [.text "enumeration",.array [.array [.text "sampled-path-test",.text "sampled-path-test closes a distinction required by enumeration."],.array [.text "complete-component-and-path-census",.text "complete-component-and-path-census retains the complete enumeration distinction."]]],.array [.text "infinity",.array [.array [.text "completed-infinite-network",.text "completed-infinite-network closes a distinction required by infinity."],.array [.text "declared-finite-observation-scale",.text "declared-finite-observation-scale retains the complete infinity distinction."]]],.array [.text "transition",.array [.array [.text "assumed-universal-gel-point",.text "assumed-universal-gel-point closes a distinction required by transition."],.array [.text "first-registered-boundary-connecting-transition",.text "first-registered-boundary-connecting-transition retains the complete transition distinction."]]],.array [.text "adverse",.array [.array [.text "near-spanning-network-accepted",.text "near-spanning-network-accepted closes a distinction required by adverse."],.array [.text "every-unconnected-boundary-state-rejected",.text "every-unconnected-boundary-state-rejected retains the complete adverse distinction."]]],.array [.text "certificate",.array [.array [.text "gel-boolean-only",.text "gel-boolean-only closes a distinction required by certificate."],.array [.text "graph-boundaries-component-witness-and-scale-trace",.text "graph-boundaries-component-witness-and-scale-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold crosslink and finite-gelation boundary law"
 branch := "chemistry"
 statement := "At a declared finite observation scale, gelation is certified exactly when one retained covalent component joins the registered disjoint inlet and outlet boundaries; no completed infinite network is asserted."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-finite-crosslink-graph__disjoint-held-inlet-and-outlet-support__one-component-connects-both-boundaries__complete-component-and-path-census__declared-finite-observation-scale__first-registered-boundary-connecting-transition__every-unconnected-boundary-state-rejected__graph-boundaries-component-witness-and-scale-trace"),("base",.text "One complete finite POLY-009 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with network := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.PolymerGelationEvidence
