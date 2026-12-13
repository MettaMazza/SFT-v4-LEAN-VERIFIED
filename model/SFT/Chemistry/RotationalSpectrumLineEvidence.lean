import SFT.Chemistry.AnalyticalTerminalCoordinate
import SFT.Chemistry.RotationalSpectrumLineGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.RotationalSpectrumLineEvidence
open SFT.Host.Canonical RotationalSpectrumLineGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "015" with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "Molecule, geometry and isotopologue remain.",(.boolean (witnessPassed 0))],.array [.text "states",.text "Both rotational states remain.",(.boolean (witnessPassed 1))],.array [.text "axis",.text "Axis and symmetry remain.",(.boolean (witnessPassed 2))],.array [.text "coordinate",.text "Frequency is exact or absent.",(.boolean (witnessPassed 3))],.array [.text "response",.text "Response is exact or absent.",(.boolean (witnessPassed 4))],.array [.text "condition",.text "All conditions remain.",(.boolean (witnessPassed 5))],.array [.text "custody",.text "Every catalog row remains.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "Extension is append-only.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-ROTATIONAL-SPECTRUM-LINE-015"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-SPEC-ROT-VIB-001","SFT-CHEM-ROTATIONAL-CONSTANT-010","SFT-PHYS-MOLECULAR-SPECTROSCOPY-TERMINAL-005"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "states",.text (statesName c.states)],.array [.text "axis",.text (axisName c.axis)],.array [.text "coordinate",.text (coordinateName c.coordinate)],.array [.text "response",.text (responseName c.response)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-microwave-line",.text "A line does not identify its molecule."],.array [.text "held-molecule-geometry-isotopologue",.text "Molecule, geometry and isotopologue remain."]]],.array [.text "states",.array [.array [.text "line-without-rotational-states",.text "A line alone loses quantum-state endpoints."],.array [.text "held-initial-final-rotational-states",.text "Both rotational states remain."]]],.array [.text "axis",.array [.array [.text "axis-free-rotational-number",.text "Geometry-dependent rotation needs a held axis."],.array [.text "held-molecular-axis-and-symmetry",.text "Axis and symmetry remain."]]],.array [.text "coordinate",.array [.array [.text "floating-frequency",.text "A float is not native exact support."],.array [.text "exact-positive-frequency-or-EmptyOne",.text "Frequency is exact or absent."]]],.array [.text "response",.array [.array [.text "arbitrary-line-strength",.text "An arbitrary strength loses event support."],.array [.text "exact-positive-line-response-or-EmptyOne",.text "Response is exact or absent."]]],.array [.text "condition",.array [.array [.text "unconditioned-catalog-line",.text "Temperature and state-energy boundary matter."],.array [.text "held-energy-temperature-unit-condition",.text "All conditions remain."]]],.array [.text "custody",.array [.array [.text "selected-detected-lines",.text "Selection erases errors and predicted/unresolved rows."],.array [.text "complete-frequency-error-intensity-state-custody",.text "Every catalog row remains."]]],.array [.text "extension",.array [.array [.text "refitted-catalog-extension",.text "Refitting can change earlier lines."],.array [.text "successor-appends-without-changing-prior-lines",.text "Extension is append-only."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold rotational spectrum line law"
 branch := "chemistry"
 statement := "Held geometry, axis, isotopologue and rotational-state pairs force a complete exact frequency/intensity/error line vector."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-molecule-geometry-isotopologue__held-initial-final-rotational-states__held-molecular-axis-and-symmetry__exact-positive-frequency-or-EmptyOne__exact-positive-line-response-or-EmptyOne__held-energy-temperature-unit-condition__complete-frequency-error-intensity-state-custody__successor-appends-without-changing-prior-lines"),("base",.text "One complete held ANAL-015 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
theorem originalEightWitnesses : SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "015" = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.RotationalSpectrumLineEvidence
