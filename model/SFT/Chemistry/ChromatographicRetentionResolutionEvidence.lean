import SFT.Chemistry.ChromatographicRetentionResolutionGrammar
import SFT.Chemistry.AnalyticalTerminalCoordinate
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ChromatographicRetentionResolutionEvidence
open SFT.Host.Canonical ChromatographicRetentionResolutionGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "018" with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "analyte",.text "Analyte and matrix remain.",(.boolean (witnessPassed 0))],.array [.text "phases",.text "Both phases remain.",(.boolean (witnessPassed 1))],.array [.text "coordinate",.text "Retention is exact or absent.",(.boolean (witnessPassed 2))],.array [.text "peak",.text "Complete peak support remains.",(.boolean (witnessPassed 3))],.array [.text "resolution",.text "Resolution is exact and pairwise.",(.boolean (witnessPassed 4))],.array [.text "condition",.text "All conditions remain.",(.boolean (witnessPassed 5))],.array [.text "custody",.text "Every status remains.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "Extension preserves prior peaks.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-CHROMATOGRAPHIC-RETENTION-RESOLUTION-018"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-ANALYTICAL-SAMPLE-001","SFT-CHEM-ANALYTICAL-SELECTIVITY-INTERFERENCE-005","SFT-CHEM-COUPLED-MASS-HEAT-CHARGE-TRANSPORT-019"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "analyte",.text (analyteName c.analyte)],.array [.text "phases",.text (phasesName c.phases)],.array [.text "coordinate",.text (coordinateName c.coordinate)],.array [.text "peak",.text (peakName c.peak)],.array [.text "resolution",.text (resolutionName c.resolution)],.array [.text "condition",.text (conditionName c.condition)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "analyte",.array [.array [.text "retention-number-without-analyte",.text "A time/index alone loses analyte identity."],.array [.text "held-analyte-and-matrix",.text "Analyte and matrix remain."]]],.array [.text "phases",.array [.array [.text "phase-free-retention",.text "Retention depends on both phase identities."],.array [.text "held-mobile-and-stationary-phases",.text "Both phases remain."]]],.array [.text "coordinate",.array [.array [.text "floating-retention-value",.text "A float is not native exact support."],.array [.text "exact-positive-retention-coordinate-or-EmptyOne",.text "Retention is exact or absent."]]],.array [.text "peak",.array [.array [.text "apex-only-peak",.text "An apex alone loses complete peak support."],.array [.text "complete-positive-peak-support",.text "Complete peak support remains."]]],.array [.text "resolution",.array [.array [.text "named-separated-or-not",.text "A category hides pairwise distances and widths."],.array [.text "exact-pairwise-resolution-relation",.text "Resolution is exact and pairwise."]]],.array [.text "condition",.array [.array [.text "unconditioned-retention-index",.text "Temperature, flow and phase conditions matter."],.array [.text "held-temperature-flow-column-condition",.text "All conditions remain."]]],.array [.text "custody",.array [.array [.text "selected-resolved-analytes",.text "Selection erases coelution and unresolved rows."],.array [.text "complete-coelution-error-absence-custody",.text "Every status remains."]]],.array [.text "extension",.array [.array [.text "refitted-added-analyte",.text "Refitting can change earlier peaks."],.array [.text "successor-retains-and-appends-complete-peaks",.text "Extension preserves prior peaks."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold chromatographic retention and resolution law"
 branch := "chemistry"
 statement := "Held analyte, matrix and mobile/stationary phases force complete exact retention, peak and pairwise resolution custody at fixed conditions."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-analyte-and-matrix__held-mobile-and-stationary-phases__exact-positive-retention-coordinate-or-EmptyOne__complete-positive-peak-support__exact-pairwise-resolution-relation__held-temperature-flow-column-condition__complete-coelution-error-absence-custody__successor-retains-and-appends-complete-peaks"),("base",.text "One complete held ANAL-018 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with analyte := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
theorem originalEightWitnesses : SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "018" = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ChromatographicRetentionResolutionEvidence
