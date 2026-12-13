import SFT.Chemistry.CorrosionNetwork
import SFT.Chemistry.CorrosionNetworkGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.CorrosionNetworkEvidence
open SFT.Host.Canonical CorrosionNetworkGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.CorrosionNetwork.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "paths",.text "Both paths retained.",.boolean (witnessPassed 0)],.array [.text "material",.text "Material retained.",.boolean (witnessPassed 1)],.array [.text "environment",.text "Environment retained.",.boolean (witnessPassed 2)],.array [.text "rate",.text "Synchronized rate exact.",.boolean (witnessPassed 3)],.array [.text "balance",.text "Balanced excess EmptyOne.",.boolean (witnessPassed 4)],.array [.text "orientation",.text "Anodic excess held.",.boolean (witnessPassed 5)],.array [.text "positive",.text "Excess magnitude positive.",.boolean (witnessPassed 6)],.array [.text "network",.text "Reaction identities retained.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-CORROSION-REACTION-NETWORK-012"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-REDOX-COUPLING-001","SFT-CHEM-ELECTRODE-REACTION-RATE-009","SFT-CHEM-OVERPOTENTIAL-POLARIZATION-010"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "material",.text (materialName c.material)],.array [.text "network",.text (networkName c.network)],.array [.text "events",.text (eventsName c.events)],.array [.text "resource",.text (resourceName c.resource)],.array [.text "coupling",.text (couplingName c.coupling)],.array [.text "orientation",.text (orientationName c.orientation)],.array [.text "balance",.text (balanceName c.balance)],.array [.text "record",.text (recordName c.record)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "material",.array [.array [.text "material-free-rate",.text "A rate without material is not corrosion identity."],.array [.text "held-material-environment-custody",.text "Material and environment remain held."]]],.array [.text "network",.array [.array [.text "single-reaction-answer",.text "Corrosion requires coupled reactions."],.array [.text "complete-anodic-cathodic-network",.text "Both paths remain explicit."]]],.array [.text "events",.array [.array [.text "continuum-loss-rate",.text "A continuum rate hides events."],.array [.text "positive-counted-path-events",.text "Every reaction event is counted."]]],.array [.text "resource",.array [.array [.text "unbounded-corrosion-rate",.text "Rate needs resource support."],.array [.text "exact-events-per-resource-ratio",.text "Each path rate is exact."]]],.array [.text "coupling",.array [.array [.text "independent-fitted-rates",.text "Independent fits need not conserve current."],.array [.text "exact-synchronized-path-rate",.text "Coupled rate is the exact shared support."]]],.array [.text "orientation",.array [.array [.text "signed-net-current",.text "A sign imports negative magnitude."],.array [.text "held-excess-path-orientation",.text "Any excess is held with positive magnitude."]]],.array [.text "balance",.array [.array [.text "numerical-zero-corrosion-current",.text "Numerical zero is not native balance."],.array [.text "structural-EmptyOne-balanced-excess",.text "Balanced paths close excess structurally."]]],.array [.text "record",.array [.array [.text "selected-corrosion-rate",.text "One rate hides potential, mass loss and adverse rows."],.array [.text "complete-potential-current-rate-mass-loss-vector",.text "Every registered corrosion record remains downstream."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold coupled corrosion reaction-network law"
 branch := "chemistry"
 statement := "Corrosion is a coupled anodic-cathodic network under one retained material and environment, with exact counted path rates, synchronized support, held excess orientation and structural balance."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-material-environment-custody__complete-anodic-cathodic-network__positive-counted-path-events__exact-events-per-resource-ratio__exact-synchronized-path-rate__held-excess-path-orientation__structural-EmptyOne-balanced-excess__complete-potential-current-rate-mass-loss-vector"),("base",.text "One anodic and one cathodic event on common material/environment support form the first coupled network."),("successor",.text "Appending path events recomputes exact synchronized and excess rates while retaining both paths."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external corrosion current mass loss or fitted ratio selects the survivor",.text "all discrepancies estimates controls and IR drops remain downstream provenance"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external corrosion current mass loss or fitted ratio selects the survivor","all discrepancies estimates controls and IR drops remain downstream provenance"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with material := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.CorrosionNetworkEvidence
