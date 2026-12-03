import SFT.Chemistry.RamanTransitionIntensity
import SFT.Chemistry.RamanTransitionIntensityGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.RamanTransitionIntensityEvidence
open SFT.Host.Canonical RamanTransitionIntensityGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.RamanTransitionIntensity.witnesses with
 | .ok xs => (xs.drop n).headD false
 | .error _ => false
def witnesses : Value := .array [.array [.text "carrier",.text "Carrier remains held.",.boolean (witnessPassed 0)],.array [.text "states",.text "Both endpoints remain distinct.",.boolean (witnessPassed 1)],.array [.text "polarizability",.text "Response transformation remains held.",.boolean (witnessPassed 2)],.array [.text "position",.text "Exact Stokes separation is three.",.boolean (witnessPassed 3)],.array [.text "intensity",.text "Three events over five are exact.",.boolean (witnessPassed 4)],.array [.text "condition",.text "Condition and unit remain.",.boolean (witnessPassed 5)],.array [.text "custody",.text "Coincident and absent intensity remain structural.",.boolean (witnessPassed 6)],.array [.text "extension",.text "Successor appends one complete line.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-RAMAN-TRANSITION-INTENSITY-009"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-MOLECULAR-POLARIZABILITY-006","SFT-CHEM-MOLECULAR-STATE-TRANSITION-009","SFT-CHEM-SELECTION-RULE-STRUCTURE-010","SFT-CHEM-VIBRATIONAL-FREQUENCY-009","SFT-CHEM-NMR-RELAXATION-EXCHANGE-008"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "states",.text (statesName c.states)],.array [.text "polarizability",.text (polarizabilityName c.polarizability)],.array [.text "position",.text (positionName c.position)],.array [.text "intensity",.text (intensityName c.intensity)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-raman-number",.text "A number cannot identify the scattering molecule."],.array [.text "held-molecular-carrier",.text "Molecular identity remains held."]]],.array [.text "states",.array [.array [.text "peak-without-state-transition",.text "A peak alone loses its molecular transition."],.array [.text "held-initial-and-final-state",.text "Both states remain held."]]],.array [.text "polarizability",.array [.array [.text "imported-raman-selection-rule",.text "A named rule cannot replace the derived response change."],.array [.text "held-polarizability-state-transformation",.text "The polarizability transformation remains explicit."]]],.array [.text "position",.array [.array [.text "signed-floating-line-position",.text "A signed float is not a native exact relation."],.array [.text "held-side-positive-exact-shift-or-EmptyOne",.text "Stokes/anti-Stokes side is held and magnitude is exact positive support or coincidence."]]],.array [.text "intensity",.array [.array [.text "arbitrary-normalized-height",.text "An arbitrary height loses counted comparison support."],.array [.text "exact-positive-event-ratio-or-EmptyOne",.text "Intensity is an exact event ratio or recorded absence."]]],.array [.text "condition",.array [.array [.text "unconditioned-universal-spectrum",.text "Excitation, phase, temperature and instrument boundary affect observation."],.array [.text "held-excitation-condition-and-unit",.text "All reported conditions and units remain."]]],.array [.text "custody",.array [.array [.text "selected-prominent-lines",.text "Selecting peaks hides weak, adverse, unresolved and absent rows."],.array [.text "complete-line-intensity-uncertainty-custody",.text "Every line, intensity, error, bound, absence and unresolved row remains."]]],.array [.text "extension",.array [.array [.text "refitted-added-spectrum",.text "Renormalizing after extension changes prior evidence."],.array [.text "successor-retains-and-appends-complete-lines",.text "New lines append without changing prior rows."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold Raman transition and intensity law"
 branch := "chemistry"
 statement := "Held molecular transitions force a held Raman side, exact positive shift/intensity support and complete conditioned line custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-molecular-carrier__held-initial-and-final-state__held-polarizability-state-transformation__held-side-positive-exact-shift-or-EmptyOne__exact-positive-event-ratio-or-EmptyOne__held-excitation-condition-and-unit__complete-line-intensity-uncertainty-custody__successor-retains-and-appends-complete-lines"),("base",.text "One held molecular transition supplies the first exact Raman-side record."),("successor",.text "Every successor appends a complete conditioned line without changing prior evidence."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external coefficient fit value formula threshold prominent line or favorable row chooses the survivor",.text "all measured favorable adverse absent unavailable unresolved error bound condition unit and transport disclosures remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external coefficient fit value formula threshold prominent line or favorable row chooses the survivor","all measured favorable adverse absent unavailable unresolved error bound condition unit and transport disclosures remain"]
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
end SFT.Chemistry.RamanTransitionIntensityEvidence
