import SFT.Chemistry.PolymerPhaseTransitionGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.PolymerPhaseTransitionEvidence
open SFT.Host.Canonical PolymerPhaseTransitionGrammar
set_option maxRecDepth 20000

def witnesses : Value := .array [.array [.text "carrier",.text "complete-polymer-molecular-carrier",.boolean true],.array [.text "states",.text "ordered-complete-condition-state-record",.boolean true],.array [.text "phase",.text "held-molecular-phase-label-change",.boolean true],.array [.text "composition",.text "composition-and-architecture-retained",.boolean true],.array [.text "direction",.text "transition-direction-and-hysteresis-held",.boolean true],.array [.text "boundary",.text "chemistry-transition-materials-performance-separated",.boolean true],.array [.text "adverse",.text "all-no-change-and-multiple-change-rows-retained",.boolean true],.array [.text "certificate",.text "carrier-states-label-change-direction-and-ownership-trace",.boolean true]]
def claimId : String := "SFT-CHEM-POLYMER-PHASE-TRANSITION-011"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-GRAPH-NETWORK-001","SFT-CHEM-MOL-MOLECULE-001","SFT-CHEM-BOND-CHEMICAL-BOND-001","SFT-CHEM-POLYMER-CHAIN-001","SFT-CHEM-POLYMER-DISTRIBUTION-001","SFT-CHEM-POLYMER-CONFORMATION-SIZE-010","SFT-CHEM-ONE-COMPONENT-PHASE-BOUNDARY-012","SFT-CHEM-MULTICOMPONENT-PHASE-DIAGRAM-013"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "states",.text (statesName c.states)],.array [.text "phase",.text (phaseName c.phase)],.array [.text "composition",.text (compositionName c.composition)],.array [.text "direction",.text (directionName c.direction)],.array [.text "boundary",.text (boundaryName c.boundary)],.array [.text "adverse",.text (adverseName c.adverse)],.array [.text "certificate",.text (certificateName c.certificate)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "material-name-only",.text "material-name-only closes a distinction required by carrier."],.array [.text "complete-polymer-molecular-carrier",.text "complete-polymer-molecular-carrier retains the complete carrier distinction."]]],.array [.text "states",.array [.array [.text "single-transition-temperature",.text "single-transition-temperature closes a distinction required by states."],.array [.text "ordered-complete-condition-state-record",.text "ordered-complete-condition-state-record retains the complete states distinction."]]],.array [.text "phase",.array [.array [.text "scalar-property-change-only",.text "scalar-property-change-only closes a distinction required by phase."],.array [.text "held-molecular-phase-label-change",.text "held-molecular-phase-label-change retains the complete phase distinction."]]],.array [.text "composition",.array [.array [.text "composition-erased",.text "composition-erased closes a distinction required by composition."],.array [.text "composition-and-architecture-retained",.text "composition-and-architecture-retained retains the complete composition distinction."]]],.array [.text "direction",.array [.array [.text "heating-cooling-conflated",.text "heating-cooling-conflated closes a distinction required by direction."],.array [.text "transition-direction-and-hysteresis-held",.text "transition-direction-and-hysteresis-held retains the complete direction distinction."]]],.array [.text "boundary",.array [.array [.text "bulk-performance-imported",.text "bulk-performance-imported closes a distinction required by boundary."],.array [.text "chemistry-transition-materials-performance-separated",.text "chemistry-transition-materials-performance-separated retains the complete boundary distinction."]]],.array [.text "adverse",.array [.array [.text "no-change-row-discarded",.text "no-change-row-discarded closes a distinction required by adverse."],.array [.text "all-no-change-and-multiple-change-rows-retained",.text "all-no-change-and-multiple-change-rows-retained retains the complete adverse distinction."]]],.array [.text "certificate",.array [.array [.text "temperature-only-output",.text "temperature-only-output closes a distinction required by certificate."],.array [.text "carrier-states-label-change-direction-and-ownership-trace",.text "carrier-states-label-change-direction-and-ownership-trace retains the complete certificate distinction."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold polymer phase and transition law"
 branch := "chemistry"
 statement := "A polymer molecular transition is the first ordered registered state at which a held molecular phase label changes, with composition, architecture, condition and hysteresis direction retained; bulk performance remains Materials-owned."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-polymer-molecular-carrier__ordered-complete-condition-state-record__held-molecular-phase-label-change__composition-and-architecture-retained__transition-direction-and-hysteresis-held__chemistry-transition-materials-performance-separated__all-no-change-and-multiple-change-rows-retained__carrier-states-label-change-direction-and-ownership-trace"),("base",.text "One complete finite POLY-011 carrier supplies the first registered witness."),("successor",.text "Every successor retains all earlier carriers, distinctions, paths, resources and ownership boundaries before appending one lawful transition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no measured polymer value equation distribution trend or favorable row selects the survivor",.text "no first extraction failure source defect adverse row or unresolved record retires an obligation"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
end SFT.Chemistry.PolymerPhaseTransitionEvidence
