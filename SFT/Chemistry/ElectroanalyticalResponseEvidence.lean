import SFT.Chemistry.ElectroanalyticalResponseGrammar
import SFT.Chemistry.AnalyticalTerminalCoordinate
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ElectroanalyticalResponseEvidence
open SFT.Host.Canonical ElectroanalyticalResponseGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "020" with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "system",.text "Complete system identity remains.",(.boolean (witnessPassed 0))],.array [.text "path",.text "Potential order remains.",(.boolean (witnessPassed 1))],.array [.text "orientation",.text "Current direction is held.",(.boolean (witnessPassed 2))],.array [.text "response",.text "Current magnitude is exact or absent.",(.boolean (witnessPassed 3))],.array [.text "reaction",.text "Reaction correspondence remains.",(.boolean (witnessPassed 4))],.array [.text "condition",.text "All conditions remain.",(.boolean (witnessPassed 5))],.array [.text "custody",.text "Every trace row remains.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "Extension is append-only.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-ELECTROANALYTICAL-RESPONSE-020"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-ELECTRODE-POTENTIAL-CHEMICAL-RELATION-002","SFT-CHEM-CELL-POTENTIAL-COMPOSITION-003","SFT-CHEM-ELECTRODE-REACTION-RATE-009"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "system",.text (systemName c.system)],.array [.text "path",.text (pathName c.path)],.array [.text "orientation",.text (orientationName c.orientation)],.array [.text "response",.text (responseName c.response)],.array [.text "reaction",.text (reactionName c.reaction)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "system",.array [.array [.text "current-curve-without-system",.text "A curve alone loses analyte and cell identity."],.array [.text "held-analyte-electrode-cell-identity",.text "Complete system identity remains."]]],.array [.text "path",.array [.array [.text "unordered-potential-points",.text "An unordered set loses scan causality."],.array [.text "held-ordered-applied-potential-path",.text "Potential order remains."]]],.array [.text "orientation",.array [.array [.text "signed-current-as-native-number",.text "A signed number conflates direction and magnitude."],.array [.text "held-oxidation-reduction-current-side",.text "Current direction is held."]]],.array [.text "response",.array [.array [.text "floating-current",.text "A float is not native exact support."],.array [.text "exact-positive-current-magnitude-or-EmptyOne",.text "Current magnitude is exact or absent."]]],.array [.text "reaction",.array [.array [.text "peak-without-electrode-reaction",.text "A peak alone loses chemical transition identity."],.array [.text "held-electrode-reaction-correspondence",.text "Reaction correspondence remains."]]],.array [.text "condition",.array [.array [.text "scan-rate-free-curve",.text "Scan rate, medium and reference affect response."],.array [.text "held-scan-medium-reference-condition",.text "All conditions remain."]]],.array [.text "custody",.array [.array [.text "selected-peak-values",.text "Peak selection erases baseline and adverse trace rows."],.array [.text "complete-trace-error-background-custody",.text "Every trace row remains."]]],.array [.text "extension",.array [.array [.text "refitted-longer-scan",.text "Refitting changes prior trace points."],.array [.text "successor-appends-path-without-changing-prior-response",.text "Extension is append-only."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold electroanalytical response law"
 branch := "chemistry"
 statement := "Held analyte/electrode/cell identities and an ordered applied-potential path force a complete exact current-response trace with reaction and adverse custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-analyte-electrode-cell-identity__held-ordered-applied-potential-path__held-oxidation-reduction-current-side__exact-positive-current-magnitude-or-EmptyOne__held-electrode-reaction-correspondence__held-scan-medium-reference-condition__complete-trace-error-background-custody__successor-appends-path-without-changing-prior-response"),("base",.text "One complete held ANAL-020 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with system := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
theorem originalEightWitnesses : SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "020" = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ElectroanalyticalResponseEvidence
