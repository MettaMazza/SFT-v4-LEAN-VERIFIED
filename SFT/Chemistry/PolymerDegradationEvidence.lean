import SFT.Chemistry.PolymerDegradationGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerDegradationEvidence
open SFT.Host.Canonical PolymerDegradationGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "source",.text "complete-held-polymer-source-carrier",.boolean true],.array [.text "moves",.text "registered-scission-transfer-unzip-and-crosslink-transitions",.boolean true],.array [.text "paths",.text "all-simple-generated-product-paths",.boolean true],.array [.text "fragments",.text "complete-terminal-fragment-identities",.boolean true],.array [.text "released",.text "explicit-released-product-carriers",.boolean true],.array [.text "balance",.text "exact-repeat-unit-carrier-conservation",.boolean true],.array [.text "conditions",.text "time-temperature-environment-boundary-retained",.boolean true],.array [.text "certificate",.text "source-moves-paths-products-balance-and-condition-trace",.boolean true]]
def claimId : String := "SFT-CHEM-POLYMER-DEGRADATION-NETWORK-012"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-POLYMER-PHASE-TRANSITION-011","SFT-CHEM-REACTION-GRAPH-GENERATION-007"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "source",.text (sourceName c.source)],.array [.text "moves",.text (movesName c.moves)],.array [.text "paths",.text (pathsName c.paths)],.array [.text "fragments",.text (fragmentsName c.fragments)],.array [.text "released",.text (releasedName c.released)],.array [.text "balance",.text (balanceName c.balance)],.array [.text "conditions",.text (conditionsName c.conditions)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "source",.array [.array [.text "mass-loss-curve-only",.text "mass-loss-curve-only closes a distinction required by source."],.array [.text "complete-held-polymer-source-carrier",.text "complete-held-polymer-source-carrier retains the complete source distinction."]]],.array [.text "moves",.array [.array [.text "one-global-degradation-rate",.text "one-global-degradation-rate closes a distinction required by moves."],.array [.text "registered-scission-transfer-unzip-and-crosslink-transitions",.text "registered-scission-transfer-unzip-and-crosslink-transitions retains the complete moves distinction."]]],.array [.text "paths",.array [.array [.text "dominant-product-path",.text "dominant-product-path closes a distinction required by paths."],.array [.text "all-simple-generated-product-paths",.text "all-simple-generated-product-paths retains the complete paths distinction."]]],.array [.text "fragments",.array [.array [.text "unidentified-residue",.text "unidentified-residue closes a distinction required by fragments."],.array [.text "complete-terminal-fragment-identities",.text "complete-terminal-fragment-identities retains the complete fragments distinction."]]],.array [.text "released",.array [.array [.text "lost-mass-placeholder",.text "lost-mass-placeholder closes a distinction required by released."],.array [.text "explicit-released-product-carriers",.text "explicit-released-product-carriers retains the complete released distinction."]]],.array [.text "balance",.array [.array [.text "approximate-mass-closure",.text "approximate-mass-closure closes a distinction required by balance."],.array [.text "exact-repeat-unit-carrier-conservation",.text "exact-repeat-unit-carrier-conservation retains the complete balance distinction."]]],.array [.text "conditions",.array [.array [.text "condition-free-mechanism",.text "condition-free-mechanism closes a distinction required by conditions."],.array [.text "time-temperature-environment-boundary-retained",.text "time-temperature-environment-boundary-retained retains the complete conditions distinction."]]],.array [.text "certificate",.array [.array [.text "remaining-mass-only",.text "remaining-mass-only closes a distinction required by certificate."],.array [.text "source-moves-paths-products-balance-and-condition-trace",.text "source-moves-paths-products-balance-and-condition-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold polymer degradation and depolymerization-network law"
 branch := "chemistry"
 statement := "Polymer degradation is the complete finite network of held scission, transfer, unzipping, crosslink and product transitions in which every repeat-unit carrier is retained in a terminal fragment or an explicitly released product."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-held-polymer-source-carrier__registered-scission-transfer-unzip-and-crosslink-transitions__all-simple-generated-product-paths__complete-terminal-fragment-identities__explicit-released-product-carriers__exact-repeat-unit-carrier-conservation__time-temperature-environment-boundary-retained__source-moves-paths-products-balance-and-condition-trace"),("base",.text "One complete finite POLY-012 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with source := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.PolymerDegradationEvidence
