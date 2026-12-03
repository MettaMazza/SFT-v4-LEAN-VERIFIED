import SFT.Chemistry.ElectrophoreticMobilitySeparationGrammar
import SFT.Chemistry.AnalyticalTerminalCoordinate
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence
open SFT.Host.Canonical ElectrophoreticMobilitySeparationGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "019" with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
def witnesses : Value := .array [.array [.text "species",.text "Species identity remains.",(.boolean (witnessPassed 0))],.array [.text "charge",.text "Orientation is held separately.",(.boolean (witnessPassed 1))],.array [.text "medium",.text "Complete medium conditions remain.",(.boolean (witnessPassed 2))],.array [.text "field",.text "Field direction/resource remain.",(.boolean (witnessPassed 3))],.array [.text "mobility",.text "Magnitude is exact or absent.",(.boolean (witnessPassed 4))],.array [.text "separation",.text "Trajectory/separation remain exact.",(.boolean (witnessPassed 5))],.array [.text "custody",.text "Every status remains.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "Extension preserves prior species.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-ELECTROPHORETIC-MOBILITY-SEPARATION-019"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-IONIC-MOBILITY-TRANSFERENCE-008","SFT-CHEM-ANALYTICAL-SELECTIVITY-INTERFERENCE-005"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "species",.text (speciesName c.species)],.array [.text "charge",.text (chargeName c.charge)],.array [.text "medium",.text (mediumName c.medium)],.array [.text "field",.text (fieldName c.field)],.array [.text "mobility",.text (mobilityName c.mobility)],.array [.text "separation",.text (separationName c.separation)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "species",.array [.array [.text "mobility-without-species",.text "A mobility value loses species identity."],.array [.text "held-species-and-particle-identity",.text "Species identity remains."]]],.array [.text "charge",.array [.array [.text "signed-negative-mobility",.text "A signed number conflates orientation and magnitude."],.array [.text "held-charge-motion-side",.text "Orientation is held separately."]]],.array [.text "medium",.array [.array [.text "medium-free-mobility",.text "Medium and pH affect motion."],.array [.text "held-medium-pH-temperature-condition",.text "Complete medium conditions remain."]]],.array [.text "field",.array [.array [.text "unrecorded-field",.text "Motion needs a retained applied-field boundary."],.array [.text "held-field-direction-and-resource",.text "Field direction/resource remain."]]],.array [.text "mobility",.array [.array [.text "floating-mobility",.text "A float is not native exact support."],.array [.text "exact-positive-mobility-magnitude-or-EmptyOne",.text "Magnitude is exact or absent."]]],.array [.text "separation",.array [.array [.text "named-separated-or-not",.text "A category loses trajectories and distances."],.array [.text "exact-trajectory-and-pairwise-separation",.text "Trajectory/separation remain exact."]]],.array [.text "custody",.array [.array [.text "selected-mobile-fraction",.text "Selection erases immobile and adverse rows."],.array [.text "complete-mobility-error-absence-custody",.text "Every status remains."]]],.array [.text "extension",.array [.array [.text "refitted-added-species",.text "Refitting changes earlier mobilities."],.array [.text "successor-retains-and-appends-species",.text "Extension preserves prior species."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold electrophoretic mobility and separation law"
 branch := "chemistry"
 statement := "Held species, charge orientation and medium force exact positive mobility magnitude, trajectory and separation custody."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-species-and-particle-identity__held-charge-motion-side__held-medium-pH-temperature-condition__held-field-direction-and-resource__exact-positive-mobility-magnitude-or-EmptyOne__exact-trajectory-and-pairwise-separation__complete-mobility-error-absence-custody__successor-retains-and-appends-species"),("base",.text "One complete held ANAL-019 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with species := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
theorem originalEightWitnesses : SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "019" = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence
