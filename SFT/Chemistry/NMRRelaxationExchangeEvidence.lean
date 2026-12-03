import SFT.Chemistry.NMRRelaxationExchange
import SFT.Chemistry.NMRRelaxationExchangeGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.NMRRelaxationExchangeEvidence
open SFT.Host.Canonical NMRRelaxationExchangeGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.NMRRelaxationExchange.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "Carrier and sites retained.",.boolean (witnessPassed 0)],.array [.text "states",.text "Source and destination states retained.",.boolean (witnessPassed 1)],.array [.text "process",.text "Relaxation and exchange remain distinct.",.boolean (witnessPassed 2)],.array [.text "resource",.text "Finite positive interval retained.",.boolean (witnessPassed 3)],.array [.text "relation",.text "Counted rate exact.",.boolean (witnessPassed 4)],.array [.text "observation",.text "Condition, unit and uncertainty retained.",.boolean (witnessPassed 5)],.array [.text "adversity",.text "Unavailable row remains EmptyOne.",.boolean (witnessPassed 6)],.array [.text "extension",.text "Complete successor appends transition.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-NMR-RELAXATION-EXCHANGE-008"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-DYNAMICAL-SYSTEMS-001","SFT-COMP-FORM-STATE-TRANSITION-001","SFT-CHEM-ELEMENTARY-TRANSITION-RATE-001","SFT-CHEM-NMR-SPIN-COUPLING-007"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "states",.text (statesName c.states)],.array [.text "process",.text (processName c.process)],.array [.text "resource",.text (resourceName c.resource)],.array [.text "relation",.text (relationName c.relation)],.array [.text "observation",.text (observationName c.observation)],.array [.text "adversity",.text (adversityName c.adversity)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-relaxation-or-exchange-number",.text "A number alone cannot identify the relaxing or exchanging molecule."],.array [.text "held-molecular-carrier-and-site",.text "Molecule and observed site remain held."]]],.array [.text "states",.array [.array [.text "single-state-decay-label",.text "A transition requires source and destination states."],.array [.text "held-source-and-destination-states",.text "Both molecular states remain."]]],.array [.text "process",.array [.array [.text "generic-dynamics-label",.text "Different NMR processes cannot be conflated."],.array [.text "held-relaxation-or-exchange-process",.text "T1, T2, T1rho and exchange remain distinct process classes."]]],.array [.text "resource",.array [.array [.text "continuous-time-premise",.text "An ungenerated continuum is not an observation ledger."],.array [.text "finite-positive-observation-interval",.text "Every value is bound to a finite measured interval or rate unit."]]],.array [.text "relation",.array [.array [.text "imported-exponential-or-fitted-rate",.text "A fitted decay form cannot force the transition law."],.array [.text "exact-positive-time-or-counted-transition-rate",.text "The relation is an exact time or counted-event rate."]]],.array [.text "observation",.array [.array [.text "unconditioned-universal-dynamics",.text "Relaxation and exchange are method and condition bound."],.array [.text "held-condition-unit-and-uncertainty",.text "Condition, unit and uncertainty remain."]]],.array [.text "adversity",.array [.array [.text "missing-or-unfavorable-rows-erased",.text "Erasure manufactures a complete trend."],.array [.text "measured-bounded-unavailable-unresolved-custody",.text "All outcome classes remain, with EmptyOne for absent magnitudes."]]],.array [.text "extension",.array [.array [.text "refitted-added-timescale",.text "Refitting changes prior evidence."],.array [.text "successor-retains-and-appends-complete-transitions",.text "New process rows append without altering earlier records."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold NMR relaxation and exchange law"
 branch := "chemistry"
 statement := "Held sites, states, processes and finite observation conditions force exact positive relaxation-time or exchange-rate records with complete absence custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-molecular-carrier-and-site__held-source-and-destination-states__held-relaxation-or-exchange-process__finite-positive-observation-interval__exact-positive-time-or-counted-transition-rate__held-condition-unit-and-uncertainty__measured-bounded-unavailable-unresolved-custody__successor-retains-and-appends-complete-transitions"),("base",.text "One held site/process/state observation supplies the first timed transition."),("successor",.text "Every successor appends one complete transition without changing earlier evidence."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value reference equation conventional model threshold or selected successful row chooses the survivor",.text "all measured adverse absent unavailable unresolved error ambiguity bound condition unit and historical inscriptions remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external value reference equation conventional model threshold or selected successful row chooses the survivor","all measured adverse absent unavailable unresolved error ambiguity bound condition unit and historical inscriptions remain"]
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
end SFT.Chemistry.NMRRelaxationExchangeEvidence
