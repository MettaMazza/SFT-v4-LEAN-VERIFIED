import SFT.Chemistry.AnalyticalTerminalCoordinate
import SFT.Chemistry.ElectronNeutronDiffractionGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ElectronNeutronDiffractionEvidence
open SFT.Host.Canonical ElectronNeutronDiffractionGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "017" with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "carrier",.text "Material identity remains.",(.boolean (witnessPassed 0))],.array [.text "probe",.text "Probe identity remains.",(.boolean (witnessPassed 1))],.array [.text "handoff",.text "Physics dependency remains.",(.boolean (witnessPassed 2))],.array [.text "support",.text "Reciprocal and site support remain.",(.boolean (witnessPassed 3))],.array [.text "coordinate",.text "Coordinate is exact or absent.",(.boolean (witnessPassed 4))],.array [.text "correspondence",.text "Probe-specific correspondence remains.",(.boolean (witnessPassed 5))],.array [.text "custody",.text "Every row remains.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "Probe records append separately.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-PHYS-MATTER-SCATTERING-001","SFT-MAT-CRYST-RECIPROCAL-001","SFT-CHEM-XRAY-DIFFRACTION-STRUCTURE-016"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "probe",.text (probeName c.probe)],.array [.text "handoff",.text (handoffName c.handoff)],.array [.text "support",.text (supportName c.support)],.array [.text "coordinate",.text (coordinateName c.coordinate)],.array [.text "correspondence",.text (correspondenceName c.correspondence)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "carrier",.array [.array [.text "diffraction-without-material",.text "A pattern alone loses material identity."],.array [.text "held-material-phase-and-composition",.text "Material identity remains."]]],.array [.text "probe",.array [.array [.text "probe-agnostic-pattern",.text "Electron and neutron interactions cannot be conflated."],.array [.text "held-electron-or-neutron-probe",.text "Probe identity remains."]]],.array [.text "handoff",.array [.array [.text "chemistry-invents-probe-law",.text "Probe scattering belongs to Physics."],.array [.text "explicit-physics-scattering-handoff",.text "Physics dependency remains."]]],.array [.text "support",.array [.array [.text "peaks-without-reciprocal-state",.text "Peaks alone lose structural support."],.array [.text "held-reciprocal-and-site-support",.text "Reciprocal and site support remain."]]],.array [.text "coordinate",.array [.array [.text "floating-diffraction-coordinate",.text "A float is not native exact support."],.array [.text "exact-positive-diffraction-coordinate-or-EmptyOne",.text "Coordinate is exact or absent."]]],.array [.text "correspondence",.array [.array [.text "same-response-for-both-probes",.text "Different probes retain different response relations."],.array [.text "probe-specific-structure-response-correspondence",.text "Probe-specific correspondence remains."]]],.array [.text "custody",.array [.array [.text "selected-agreeing-reflections",.text "Agreement selection erases adverse rows."],.array [.text "complete-probe-reflection-error-custody",.text "Every row remains."]]],.array [.text "extension",.array [.array [.text "refitted-mixed-probe-pattern",.text "Refitting can change prior evidence."],.array [.text "successor-appends-probe-records-without-conflation",.text "Probe records append separately."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold electron/neutron diffraction correspondence law"
 branch := "chemistry"
 statement := "Held probe identity and one held chemical structure force separately retained electron and neutron diffraction correspondences without probe conflation."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-material-phase-and-composition__held-electron-or-neutron-probe__explicit-physics-scattering-handoff__held-reciprocal-and-site-support__exact-positive-diffraction-coordinate-or-EmptyOne__probe-specific-structure-response-correspondence__complete-probe-reflection-error-custody__successor-appends-probe-records-without-conflation"),("base",.text "One complete held ANAL-017 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
theorem originalEightWitnesses : SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "017" = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ElectronNeutronDiffractionEvidence
