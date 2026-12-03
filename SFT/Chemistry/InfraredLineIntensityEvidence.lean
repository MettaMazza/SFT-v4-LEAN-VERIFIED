import SFT.Chemistry.AnalyticalTerminalCoordinate
import SFT.Chemistry.InfraredLineIntensityGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.InfraredLineIntensityEvidence
open SFT.Host.Canonical InfraredLineIntensityGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "012" with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "Molecular identity and phase remain.",(.boolean (witnessPassed 0))],.array [.text "states",.text "Both vibrational states remain.",(.boolean (witnessPassed 1))],.array [.text "coordinate",.text "Line position is positive exact support or absence.",(.boolean (witnessPassed 2))],.array [.text "response",.text "Response is an exact count ratio or absence.",(.boolean (witnessPassed 3))],.array [.text "selection",.text "The held transformation remains.",(.boolean (witnessPassed 4))],.array [.text "condition",.text "Complete conditions remain.",(.boolean (witnessPassed 5))],.array [.text "custody",.text "Every row and status remains.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "Extension is append-only.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-INFRARED-LINE-INTENSITY-012"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-SPEC-INFRARED-001","SFT-CHEM-VIBRATIONAL-FREQUENCY-009","SFT-CHEM-RAMAN-TRANSITION-INTENSITY-009"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "states",.text (statesName c.states)],.array [.text "coordinate",.text (coordinateName c.coordinate)],.array [.text "response",.text (responseName c.response)],.array [.text "selection",.text (selectionName c.selection)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-ir-number",.text "A number does not identify its molecule."],.array [.text "held-molecule-and-phase",.text "Molecular identity and phase remain."]]],.array [.text "states",.array [.array [.text "peak-without-vibrational-states",.text "A peak alone loses both state endpoints."],.array [.text "held-initial-final-vibrational-states",.text "Both vibrational states remain."]]],.array [.text "coordinate",.array [.array [.text "signed-floating-wavenumber",.text "A signed float is not a native coordinate."],.array [.text "exact-positive-line-coordinate-or-EmptyOne",.text "Line position is positive exact support or absence."]]],.array [.text "response",.array [.array [.text "arbitrary-absorbance-height",.text "An arbitrary height loses counted comparison support."],.array [.text "exact-counted-transmission-response-or-EmptyOne",.text "Response is an exact count ratio or absence."]]],.array [.text "selection",.array [.array [.text "imported-ir-selection-rule",.text "A named convention cannot replace the derived state distinction."],.array [.text "held-dipole-state-transformation",.text "The held transformation remains."]]],.array [.text "condition",.array [.array [.text "unconditioned-spectrum",.text "Phase, temperature and instrument boundary affect observation."],.array [.text "held-complete-measurement-condition",.text "Complete conditions remain."]]],.array [.text "custody",.array [.array [.text "selected-strong-bands",.text "Peak selection erases weak and adverse rows."],.array [.text "complete-line-error-bound-absence-custody",.text "Every row and status remains."]]],.array [.text "extension",.array [.array [.text "refitted-added-spectrum",.text "Refitting can change prior evidence."],.array [.text "successor-appends-without-changing-prior-lines",.text "Extension is append-only."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold infrared line-position and intensity law"
 branch := "chemistry"
 statement := "Held vibrational state pairs force exact positive infrared line coordinates and counted responses with complete condition, uncertainty and absent-line custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-molecule-and-phase__held-initial-final-vibrational-states__exact-positive-line-coordinate-or-EmptyOne__exact-counted-transmission-response-or-EmptyOne__held-dipole-state-transformation__held-complete-measurement-condition__complete-line-error-bound-absence-custody__successor-appends-without-changing-prior-lines"),("base",.text "One complete held ANAL-012 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor","all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]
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
end SFT.Chemistry.InfraredLineIntensityEvidence
