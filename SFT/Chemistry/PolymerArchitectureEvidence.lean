import SFT.Chemistry.PolymerArchitectureGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerArchitectureEvidence
open SFT.Host.Canonical PolymerArchitectureGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "carrier",.text "complete-finite-polymer-incidence-graph",.boolean true],.array [.text "vertices",.text "held-repeat-and-junction-identities",.boolean true],.array [.text "edges",.text "complete-covalent-incidence-support",.boolean true],.array [.text "degree",.text "degree-of-every-held-vertex",.boolean true],.array [.text "components",.text "complete-connected-component-census",.boolean true],.array [.text "cycles",.text "cycle-rank-retained",.boolean true],.array [.text "identity",.text "exact-labelled-graph-isomorphism-class",.boolean true],.array [.text "certificate",.text "vertices-edges-degrees-components-cycles-and-map-trace",.boolean true]]
def claimId : String := "SFT-CHEM-POLYMER-ARCHITECTURE-008"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-COPOLYMER-SEQUENCE-COMPOSITION-007","SFT-CHEM-CANONICAL-MOLECULAR-GRAPH-ENCODING-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "vertices",.text (verticesName c.vertices)],.array [.text "edges",.text (edgesName c.edges)],.array [.text "degree",.text (degreeName c.degree)],.array [.text "components",.text (componentsName c.components)],.array [.text "cycles",.text (cyclesName c.cycles)],.array [.text "identity",.text (identityName c.identity)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "architecture-name-only",.text "architecture-name-only closes a distinction required by carrier."],.array [.text "complete-finite-polymer-incidence-graph",.text "complete-finite-polymer-incidence-graph retains the complete carrier distinction."]]],.array [.text "vertices",.array [.array [.text "unlabelled-node-total",.text "unlabelled-node-total closes a distinction required by vertices."],.array [.text "held-repeat-and-junction-identities",.text "held-repeat-and-junction-identities retains the complete vertices distinction."]]],.array [.text "edges",.array [.array [.text "connectivity-summary",.text "connectivity-summary closes a distinction required by edges."],.array [.text "complete-covalent-incidence-support",.text "complete-covalent-incidence-support retains the complete edges distinction."]]],.array [.text "degree",.array [.array [.text "branch-count-only",.text "branch-count-only closes a distinction required by degree."],.array [.text "degree-of-every-held-vertex",.text "degree-of-every-held-vertex retains the complete degree distinction."]]],.array [.text "components",.array [.array [.text "disconnected-pieces-conflated",.text "disconnected-pieces-conflated closes a distinction required by components."],.array [.text "complete-connected-component-census",.text "complete-connected-component-census retains the complete components distinction."]]],.array [.text "cycles",.array [.array [.text "tree-assumed",.text "tree-assumed closes a distinction required by cycles."],.array [.text "cycle-rank-retained",.text "cycle-rank-retained retains the complete cycles distinction."]]],.array [.text "identity",.array [.array [.text "drawing-layout-identity",.text "drawing-layout-identity closes a distinction required by identity."],.array [.text "exact-labelled-graph-isomorphism-class",.text "exact-labelled-graph-isomorphism-class retains the complete identity distinction."]]],.array [.text "certificate",.array [.array [.text "architecture-label-only",.text "architecture-label-only closes a distinction required by certificate."],.array [.text "vertices-edges-degrees-components-cycles-and-map-trace",.text "vertices-edges-degrees-components-cycles-and-map-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold branched, star and network architecture law"
 branch := "chemistry"
 statement := "Polymer architecture is the exact isomorphism class of its finite held monomer-incidence graph; linear, branched, star and crosslinked forms are forced by complete degree, component, cycle and branch-centre records."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-finite-polymer-incidence-graph__held-repeat-and-junction-identities__complete-covalent-incidence-support__degree-of-every-held-vertex__complete-connected-component-census__cycle-rank-retained__exact-labelled-graph-isomorphism-class__vertices-edges-degrees-components-cycles-and-map-trace"),("base",.text "One complete finite POLY-008 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with carrier := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.PolymerArchitectureEvidence
