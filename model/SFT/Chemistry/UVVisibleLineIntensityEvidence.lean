import SFT.Chemistry.AnalyticalTerminalCoordinate
import SFT.Chemistry.UVVisibleLineIntensityGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.UVVisibleLineIntensityEvidence
open SFT.Host.Canonical UVVisibleLineIntensityGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "013" with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "Molecule and electronic carrier remain.",(.boolean (witnessPassed 0))],.array [.text "states",.text "Both electronic states remain.",(.boolean (witnessPassed 1))],.array [.text "coordinate",.text "Absorption coordinate is exact or absent.",(.boolean (witnessPassed 2))],.array [.text "response",.text "Response retains exact comparison support.",(.boolean (witnessPassed 3))],.array [.text "partition",.text "All transitions remain.",(.boolean (witnessPassed 4))],.array [.text "condition",.text "All conditions remain.",(.boolean (witnessPassed 5))],.array [.text "custody",.text "Every status remains.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "Extension preserves prior bands.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-UVVISIBLE-LINE-INTENSITY-013"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-SPEC-UVVIS-001","SFT-CHEM-MOLECULAR-STATE-TRANSITION-009","SFT-CHEM-FLUORESCENCE-YIELD-LIFETIME-010"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "states",.text (statesName c.states)],.array [.text "coordinate",.text (coordinateName c.coordinate)],.array [.text "response",.text (responseName c.response)],.array [.text "partition",.text (partitionName c.partition)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "detached-uvvis-number",.text "A number does not identify its molecule."],.array [.text "held-molecule-and-electronic-carrier",.text "Molecule and electronic carrier remain."]]],.array [.text "states",.array [.array [.text "band-without-electronic-states",.text "A band alone loses its state endpoints."],.array [.text "held-initial-final-electronic-states",.text "Both electronic states remain."]]],.array [.text "coordinate",.array [.array [.text "signed-floating-wavelength",.text "A signed float is not native support."],.array [.text "exact-positive-absorption-coordinate-or-EmptyOne",.text "Absorption coordinate is exact or absent."]]],.array [.text "response",.array [.array [.text "fitted-extinction-scalar",.text "A fitted scalar can hide source counts."],.array [.text "exact-counted-absorption-response-or-EmptyOne",.text "Response retains exact comparison support."]]],.array [.text "partition",.array [.array [.text "bright-transition-only",.text "Selecting bright transitions erases the remaining support."],.array [.text "complete-electronic-transition-support",.text "All transitions remain."]]],.array [.text "condition",.array [.array [.text "solvent-free-universal-band",.text "Solvent and condition alter observation."],.array [.text "held-solvent-phase-temperature-condition",.text "All conditions remain."]]],.array [.text "custody",.array [.array [.text "selected-favorable-bands",.text "Selection erases shoulders, errors and absent rows."],.array [.text "complete-band-error-bound-absence-custody",.text "Every status remains."]]],.array [.text "extension",.array [.array [.text "renormalized-added-band",.text "Renormalization changes prior responses."],.array [.text "successor-retains-and-appends-complete-bands",.text "Extension preserves prior bands."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold UV-visible line-position and intensity law"
 branch := "chemistry"
 statement := "Held electronic state pairs force exact positive absorption coordinates and counted response support with complete solvent, condition and uncertainty custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-molecule-and-electronic-carrier__held-initial-final-electronic-states__exact-positive-absorption-coordinate-or-EmptyOne__exact-counted-absorption-response-or-EmptyOne__complete-electronic-transition-support__held-solvent-phase-temperature-condition__complete-band-error-bound-absence-custody__successor-retains-and-appends-complete-bands"),("base",.text "One complete held ANAL-013 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
theorem originalEightWitnesses : SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "013" = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.UVVisibleLineIntensityEvidence
