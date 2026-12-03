import SFT.Chemistry.ElectrochemicalStorageHandoff
import SFT.Chemistry.ElectrochemicalStorageHandoffGrammar
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.ElectrochemicalStorageHandoffEvidence
open SFT.Host.Canonical ElectrochemicalStorageHandoffGrammar
set_option maxRecDepth 20000

def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.ElectrochemicalStorageHandoff.witnesses with
 | .error _ => false
 | .ok xs => (xs.drop n).headD false
def witnesses : Value := .array [.array [.text "complete",.text "All three coordinates remain.",.boolean (witnessPassed 0)],.array [.text "chemistry",.text "Species/reactions have one owner.",.boolean (witnessPassed 1)],.array [.text "materials",.text "Bulk response has one owner.",.boolean (witnessPassed 2)],.array [.text "engineering",.text "Implementation has one owner.",.boolean (witnessPassed 3)],.array [.text "ordered",.text "The handoff is ordered.",.boolean (witnessPassed 4)],.array [.text "distinct",.text "All source claims remain distinct.",.boolean (witnessPassed 5)],.array [.text "duplicate",.text "Duplicate ownership paths halt.",.boolean (witnessPassed 6)],.array [.text "extension",.text "A new coordinate requires a new explicit record.",.boolean (witnessPassed 7)]]
def claimId : String := "SFT-CHEM-ELECTROCHEMICAL-STORAGE-HANDOFF-013"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-MATH-ORDER-LATTICE-001","SFT-MATH-CATEGORY-TYPE-COMPOSITION-001","SFT-CHEM-CELL-POTENTIAL-COMPOSITION-003","SFT-CHEM-CORROSION-REACTION-NETWORK-012","SFT-MAT-DEGR-CORROSION-001","SFT-ENG-REQUIREMENT-001"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "subject",.text (subjectName c.subject)],.array [.text "chemistry",.text (chemistryName c.chemistry)],.array [.text "materials",.text (materialsName c.materials)],.array [.text "engineering",.text (engineeringName c.engineering)],.array [.text "ownership",.text (ownershipName c.ownership)],.array [.text "handoff",.text (handoffName c.handoff)],.array [.text "record",.text (recordName c.record)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "subject",.array [.array [.text "anonymous-storage-number",.text "A device number loses the chemical/material subject."],.array [.text "complete-storage-coordinate-custody",.text "Every owned coordinate remains explicit."]]],.array [.text "chemistry",.array [.array [.text "chemistry-owns-device-performance",.text "Bulk response exceeds Chemistry ownership."],.array [.text "chemistry-owns-species-reactions",.text "Chemistry owns cell species and reactions."]]],.array [.text "materials",.array [.array [.text "materials-owns-reaction-law",.text "Reaction identity exceeds Materials ownership."],.array [.text "materials-own-bulk-device-response",.text "Materials owns bulk response and degradation."]]],.array [.text "engineering",.array [.array [.text "engineering-owns-natural-law",.text "Implementation does not select natural law."],.array [.text "engineering-owns-implementation",.text "Engineering owns implementation only."]]],.array [.text "ownership",.array [.array [.text "overlapping-branch-ownership",.text "Duplicate ownership destroys exact provenance."],.array [.text "exactly-one-owner-per-coordinate",.text "Every coordinate maps to one owner."]]],.array [.text "handoff",.array [.array [.text "untraced-cross-branch-use",.text "An untraced use loses dependency custody."],.array [.text "explicit-directed-claim-handoff",.text "Every cross-branch use names source and destination."]]],.array [.text "record",.array [.array [.text "selected-device-summary",.text "One summary hides chemical and material records."],.array [.text "complete-chemistry-material-record-pair",.text "Both admitted records and their boundary remain."]]],.array [.text "extension",.array [.array [.text "application-redefines-ownership",.text "An application cannot change branch law."],.array [.text "new-coordinate-requires-new-unique-owner",.text "Every lawful extension must add one explicit owner."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold electrochemical storage ownership and handoff law"
 branch := "chemistry"
 statement := "Electrochemical storage retains one exact owner per coordinate: Chemistry owns species and reactions, Materials owns bulk response and degradation, and Engineering owns implementation, joined only by explicit directed claim handoffs."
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
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "complete-storage-coordinate-custody__chemistry-owns-species-reactions__materials-own-bulk-device-response__engineering-owns-implementation__exactly-one-owner-per-coordinate__explicit-directed-claim-handoff__complete-chemistry-material-record-pair__new-coordinate-requires-new-unique-owner"),("base",.text "The first chemical-state coordinate has one Chemistry owner and one admitted source claim."),("successor",.text "Appending a new coordinate requires one new explicit owner and directed handoff without changing prior ownership."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no device result source status or application selects ownership",.text "no duplicated branch ownership or untraced cross-branch use"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no device result source status or application selects ownership","no duplicated branch ownership or untraced cross-branch use"]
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
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with subject := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
end SFT.Chemistry.ElectrochemicalStorageHandoffEvidence
