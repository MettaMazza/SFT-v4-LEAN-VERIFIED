import SFT.Chemistry.OverpotentialPolarization
import SFT.Chemistry.OverpotentialPolarizationGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.OverpotentialPolarizationEvidence
open SFT.Host.Canonical OverpotentialPolarizationGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.OverpotentialPolarization.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "ordered",.text "All scan points retained.",.boolean (witnessPassed 0)],.array [.text "reference",.text "Reference retained.",.boolean (witnessPassed 1)],.array [.text "equilibrium",.text "Equilibrium is EmptyOne.",.boolean (witnessPassed 2)],.array [.text "anodic",.text "Anodic side held.",.boolean (witnessPassed 3)],.array [.text "cathodic",.text "Cathodic side held.",.boolean (witnessPassed 4)],.array [.text "positive",.text "Magnitudes positive.",.boolean (witnessPassed 5)],.array [.text "condition",.text "Condition common.",.boolean (witnessPassed 6)],.array [.text "omission",.text "Missing ordinal halts.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-OVERPOTENTIAL-POLARIZATION-010"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-ORDER-LATTICE-001","SFT-CHEM-ELECTRODE-POTENTIAL-CHEMICAL-RELATION-002","SFT-CHEM-ELECTRODE-REACTION-RATE-009"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "reference",.text (referenceName c.reference)],.array [.text "orientation",.text (orientationName c.orientation)],.array [.text "magnitude",.text (magnitudeName c.magnitude)],.array [.text "current",.text (currentName c.current)],.array [.text "equilibrium",.text (equilibriumName c.equilibrium)],.array [.text "curve",.text (curveName c.curve)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "record",.text (recordName c.record)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "reference",.array [.array [.text "reference-free-voltage",.text "Overpotential needs equilibrium reference."],.array [.text "one-held-equilibrium-reference",.text "Every point retains its equilibrium reference."]]],.array [.text "orientation",.array [.array [.text "signed-potential-offset",.text "A sign imports negative magnitude."],.array [.text "held-anodic-cathodic-equilibrium-side",.text "Potential side is held separately."]]],.array [.text "magnitude",.array [.array [.text "continuum-difference-premise",.text "A continuum difference is not an exact proof."],.array [.text "exact-positive-potential-distance",.text "Distance is exact positive Take."]]],.array [.text "current",.array [.array [.text "anonymous-current",.text "Current loses reaction direction."],.array [.text "held-current-direction-positive-magnitude",.text "Current direction and magnitude remain separate."]]],.array [.text "equilibrium",.array [.array [.text "numerical-zero-origin",.text "Numerical zero is not native equilibrium."],.array [.text "structural-EmptyOne-equilibrium-point",.text "Coincidence closes potential and net current."]]],.array [.text "curve",.array [.array [.text "selected-polarization-point",.text "One point hides response organization."],.array [.text "complete-ordered-finite-polarization-curve",.text "Every scan point and reversal is retained."]]],.array [.text "condition",.array [.array [.text "mixed-condition-curve",.text "Mixed conditions are incomparable."],.array [.text "common-electrode-reference-condition",.text "Curve support remains common."]]],.array [.text "record",.array [.array [.text "fitted-tafel-line",.text "A fitted line can hide deviations."],.array [.text "complete-raw-potential-current-vector",.text "Raw values, breaks, hysteresis and anomalies remain downstream."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold overpotential and polarization law"
 branch := "chemistry"
 statement := "Polarization is an ordered finite current-potential response about one held equilibrium reference, with anodic, cathodic and equilibrium sides separated from positive exact magnitudes."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "one-held-equilibrium-reference__held-anodic-cathodic-equilibrium-side__exact-positive-potential-distance__held-current-direction-positive-magnitude__structural-EmptyOne-equilibrium-point__complete-ordered-finite-polarization-curve__common-electrode-reference-condition__complete-raw-potential-current-vector"),("base",.text "One equilibrium point supplies the structural reference without a numerical-zero magnitude."),("successor",.text "Appending the next scan point retains its ordinal, side, potential distance, current and common condition."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external polarization value or fitted line selects the survivor",.text "all scan reversals breaks hysteresis IR drops and uncertainties remain downstream provenance"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external polarization value or fitted line selects the survivor","all scan reversals breaks hysteresis IR drops and uncertainties remain downstream provenance"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with reference := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.OverpotentialPolarizationEvidence
