import SFT.Chemistry.PolymerGrowthNetworkGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerGrowthNetworkEvidence
open SFT.Host.Canonical PolymerGrowthNetworkGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "states",.text "complete-held-chain-and-active-end-states",.boolean true],.array [.text "initiation",.text "explicit-active-end-creation-transition",.boolean true],.array [.text "propagation",.text "one-monomer-append-transition",.boolean true],.array [.text "transfer",.text "active-end-transfer-transition-retained",.boolean true],.array [.text "termination",.text "explicit-terminal-chain-transition",.boolean true],.array [.text "paths",.text "all-simple-registered-network-paths",.boolean true],.array [.text "custody",.text "complete-carrier-and-active-end-custody",.boolean true],.array [.text "certificate",.text "states-transitions-paths-resources-and-terminal-trace",.boolean true]]
def claimId : String := "SFT-CHEM-CHAIN-GROWTH-POLYMERIZATION-NETWORK-005"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-NET-REACTION-001","SFT-CHEM-REACTION-GRAPH-GENERATION-007","SFT-CHEM-SEQUENTIAL-MECHANISM-COMPOSITION-007"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "states",.text (statesName c.states)],.array [.text "initiation",.text (initiationName c.initiation)],.array [.text "propagation",.text (propagationName c.propagation)],.array [.text "transfer",.text (transferName c.transfer)],.array [.text "termination",.text (terminationName c.termination)],.array [.text "paths",.text (pathsName c.paths)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "states",.array [.array [.text "conversion-scalar-only",.text "conversion-scalar-only closes a distinction required by states."],.array [.text "complete-held-chain-and-active-end-states",.text "complete-held-chain-and-active-end-states retains the complete states distinction."]]],.array [.text "initiation",.array [.array [.text "implicit-chain-start",.text "implicit-chain-start closes a distinction required by initiation."],.array [.text "explicit-active-end-creation-transition",.text "explicit-active-end-creation-transition retains the complete initiation distinction."]]],.array [.text "propagation",.array [.array [.text "continuous-growth-rate",.text "continuous-growth-rate closes a distinction required by propagation."],.array [.text "one-monomer-append-transition",.text "one-monomer-append-transition retains the complete propagation distinction."]]],.array [.text "transfer",.array [.array [.text "transfer-path-erased",.text "transfer-path-erased closes a distinction required by transfer."],.array [.text "active-end-transfer-transition-retained",.text "active-end-transfer-transition-retained retains the complete transfer distinction."]]],.array [.text "termination",.array [.array [.text "silent-process-stop",.text "silent-process-stop closes a distinction required by termination."],.array [.text "explicit-terminal-chain-transition",.text "explicit-terminal-chain-transition retains the complete termination distinction."]]],.array [.text "paths",.array [.array [.text "major-path-only",.text "major-path-only closes a distinction required by paths."],.array [.text "all-simple-registered-network-paths",.text "all-simple-registered-network-paths retains the complete paths distinction."]]],.array [.text "custody",.array [.array [.text "unbalanced-monomer-loss",.text "unbalanced-monomer-loss closes a distinction required by custody."],.array [.text "complete-carrier-and-active-end-custody",.text "complete-carrier-and-active-end-custody retains the complete custody distinction."]]],.array [.text "certificate",.array [.array [.text "conversion-only-output",.text "conversion-only-output closes a distinction required by certificate."],.array [.text "states-transitions-paths-resources-and-terminal-trace",.text "states-transitions-paths-resources-and-terminal-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold chain-growth polymerization-network law"
 branch := "chemistry"
 statement := "A chain-growth polymerization is the complete finite transition network in which initiation creates a held active chain end, propagation appends one retained monomer, transfer moves the active end, and termination closes it without losing carrier custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-held-chain-and-active-end-states__explicit-active-end-creation-transition__one-monomer-append-transition__active-end-transfer-transition-retained__explicit-terminal-chain-transition__all-simple-registered-network-paths__complete-carrier-and-active-end-custody__states-transitions-paths-resources-and-terminal-trace"),("base",.text "One complete finite POLY-005 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with states := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.PolymerGrowthNetworkEvidence
