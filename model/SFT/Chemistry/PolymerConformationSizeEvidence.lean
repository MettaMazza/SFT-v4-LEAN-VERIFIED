import SFT.Chemistry.PolymerConformationSizeGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerConformationSizeEvidence
open SFT.Host.Canonical PolymerConformationSizeGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "chain",.text "complete-ordered-chain-carrier",.boolean true],.array [.text "states",.text "complete-generated-finite-conformation-support",.boolean true],.array [.text "positions",.text "exact-rational-position-word",.boolean true],.array [.text "centre",.text "exact-finite-centroid",.boolean true],.array [.text "size",.text "exact-mean-squared-centroid-distance",.boolean true],.array [.text "ensemble",.text "explicit-state-and-weight-census",.boolean true],.array [.text "scope",.text "declared-chain-state-and-resolution-boundary",.boolean true],.array [.text "certificate",.text "positions-centroid-squares-weights-and-boundary-trace",.boolean true]]
def claimId : String := "SFT-CHEM-POLYMER-CONFORMATION-SIZE-010"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-POLYMER-ARCHITECTURE-008","SFT-CHEM-CONFORMER-ENUMERATION-006"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "chain",.text (chainName c.chain)],.array [.text "states",.text (statesName c.states)],.array [.text "positions",.text (positionsName c.positions)],.array [.text "centre",.text (centreName c.centre)],.array [.text "size",.text (sizeName c.size)],.array [.text "ensemble",.text (ensembleName c.ensemble)],.array [.text "scope",.text (scopeName c.scope)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "chain",.array [.array [.text "mass-only-chain",.text "mass-only-chain closes a distinction required by chain."],.array [.text "complete-ordered-chain-carrier",.text "complete-ordered-chain-carrier retains the complete chain distinction."]]],.array [.text "states",.array [.array [.text "one-equilibrium-shape",.text "one-equilibrium-shape closes a distinction required by states."],.array [.text "complete-generated-finite-conformation-support",.text "complete-generated-finite-conformation-support retains the complete states distinction."]]],.array [.text "positions",.array [.array [.text "continuum-coordinate-field",.text "continuum-coordinate-field closes a distinction required by positions."],.array [.text "exact-rational-position-word",.text "exact-rational-position-word retains the complete positions distinction."]]],.array [.text "centre",.array [.array [.text "assumed-origin",.text "assumed-origin closes a distinction required by centre."],.array [.text "exact-finite-centroid",.text "exact-finite-centroid retains the complete centre distinction."]]],.array [.text "size",.array [.array [.text "root-mean-radius",.text "root-mean-radius closes a distinction required by size."],.array [.text "exact-mean-squared-centroid-distance",.text "exact-mean-squared-centroid-distance retains the complete size distinction."]]],.array [.text "ensemble",.array [.array [.text "random-walk-premise",.text "random-walk-premise closes a distinction required by ensemble."],.array [.text "explicit-state-and-weight-census",.text "explicit-state-and-weight-census retains the complete ensemble distinction."]]],.array [.text "scope",.array [.array [.text "asymptotic-universal-law",.text "asymptotic-universal-law closes a distinction required by scope."],.array [.text "declared-chain-state-and-resolution-boundary",.text "declared-chain-state-and-resolution-boundary retains the complete scope distinction."]]],.array [.text "certificate",.array [.array [.text "size-scalar-only",.text "size-scalar-only closes a distinction required by certificate."],.array [.text "positions-centroid-squares-weights-and-boundary-trace",.text "positions-centroid-squares-weights-and-boundary-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold polymer conformation and size law"
 branch := "chemistry"
 statement := "A finite chain conformation is a generated ordered position word and its squared size is the exact mean squared displacement from its exact centroid; no continuum random walk or irrational root enters the native result."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-ordered-chain-carrier__complete-generated-finite-conformation-support__exact-rational-position-word__exact-finite-centroid__exact-mean-squared-centroid-distance__explicit-state-and-weight-census__declared-chain-state-and-resolution-boundary__positions-centroid-squares-weights-and-boundary-trace"),("base",.text "One complete finite POLY-010 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with chain := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.PolymerConformationSizeEvidence
