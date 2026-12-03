import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumCompleteLedgerEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Physics.VacuumCompleteLedgerEntryEvidence
open SFT.Host.Canonical VacuumCompleteLedgerEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "carrier",.text (carrierName c.carrier)],.array [.text "drive",.text (driveName c.drive)],.array [.text "relation",.text (relationName c.relation)],.array [.text "floor",.text (floorName c.floor)],.array [.text "ledger",.text (ledgerName c.ledger)],.array [.text "measurement",.text (measurementName c.measurement)],.array [.text "record",.text (recordName c.record)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "carrier"),("question",.text "What carries the local state?"),("choices",.array [.array [.text "inert-empty-background",.text "An inert empty background has no generated state to drive."],.array [.text "live-exact-positive-vacuum-carrier",.text "The admitted vacuum has exact positive live support."]])],.object [("key",.text "drive"),("question",.text "What constitutes a drive?"),("choices",.array [.array [.text "unrecorded-field-assertion",.text "An unrecorded assertion supplies no transition or conservation trace."],.array [.text "resonant-source-bound-transition",.text "A resonant act is a source-bound exact state transition."]])],.object [("key",.text "relation"),("question",.text "Which response relation survives?"),("choices",.array [.array [.text "free-response-coefficient",.text "A free coefficient is an unforced parameter."],.array [.text "complete-paired-drive-response-restoration-and-information-ledger",.text "Conservation and information retention force every drive, paired response, outward transfer and restoration carrier into one reconstructable trace."]])],.object [("key",.text "floor"),("question",.text "How is absence treated?"),("choices",.array [.array [.text "drive-to-numerical-nothing",.text "Numerical nothing is not an admitted physical carrier."],.array [.text "positive-finite-depth-floor",.text "Every registered finite depth retains an exact positive least carrier."]])],.object [("key",.text "ledger"),("question",.text "Which transfers remain?"),("choices",.array [.array [.text "outcome-only-ledger",.text "An outcome-only record hides source, loss or restoration cost."],.array [.text "complete-drive-response-restoration-ledger",.text "Every source, response, transfer, restoration and information carrier remains held."]])],.object [("key",.text "measurement"),("question",.text "Can an apparatus select the law?"),("choices",.array [.array [.text "target-selected-channel",.text "Target selection is fitting."],.array [.text "formal-seal-before-apparatus-comparison",.text "The structural channel seals before apparatus evidence is compared."]])],.object [("key",.text "record"),("question",.text "Which results remain?"),("choices",.array [.array [.text "favourable-only-record",.text "Selective retention cannot test a controversial claim."],.array [.text "complete-favourable-adverse-unresolved-record",.text "Every favorable, adverse and unresolved row remains visible."]])],.object [("key",.text "extension"),("question",.text "Is an extra rule required?"),("choices",.array [.array [.text "free-extra-rule",.text "An exception or hidden interaction is a parameter."],.array [.text "no-extra-rule",.text "The admitted dependency chain exhausts the declared structural boundary."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-PHYS-VACUUM-INERTIA-COMPLETE-LEDGER-086"
  title := "Complete vacuum-drive, inertial-response and restoration ledger"
  branch := "physics"
  statement := "A lawful local vacuum/inertia drive retains the source, paired response, outward transfer, restoration transfer and information trace, forbidding unrecorded cyclic gain while preserving the outward event."
  evidenceMode := .formal
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-PHYS-VACUUM-INERTIA-POSITIVE-FLOOR-085", "SFT-PHYS-VACUUM-ASYMMETRIC-BEAT-EXTRACTION-003", "SFT-PHYS-VACUUM-COMPLETE-CYCLE-LEDGER-003", "SFT-PHYS-THERMO-FIRST-LAW-001", "SFT-INFO-CONSERVATION-LOSS-001"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-INERTIA-COMPLETE-LEDGER-086",.text generationRule,candidateRecord c])

def censusData : SFT.Engine.CandidateCensus where
  generationRule := generationRule
  grammarBoundary := grammarBoundary
  expectedCardinality := .ofNat candidates.length
  completenessCertificateHash := SFT.Foundation.AdmissionControls.admissionIdentity completenessRecord
  candidates := candidates.map generatedCandidateData

def census : Value := SFT.Engine.censusValue censusData

def decisionData (c : Candidate) : SFT.Engine.CandidateDecision where
  candidateId := candidateId c
  survives := survives c
  reason := decisionReason c
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-INERTIA-COMPLETE-LEDGER-086",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

def decision (c : Candidate) : Value := SFT.Engine.decisionValue (decisionData c)

def decideCandidate (candidate : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision :=
  match candidates.find? (fun c => SFT.Host.Text.equal (candidateId c) candidate.candidateId) with
  | some c => .ok (decisionData c)
  | none => .error "StopIteration"

def closureData (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence where
  scope := .depthIndependent
  exactBoundary := grammarBoundary
  minimalityPassed := true
  namedShapeUniquenessPassed := true
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [VacuumCompleteLedgerEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity VacuumCompleteLedgerEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 20000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Physics.VacuumCompleteLedgerEntryEvidence
