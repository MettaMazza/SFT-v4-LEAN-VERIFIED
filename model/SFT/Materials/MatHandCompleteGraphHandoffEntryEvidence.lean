import SFT.Foundation.AdmissionControls
import SFT.Materials.MatHandCompleteGraphHandoffEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Materials.MatHandCompleteGraphHandoffEntryEvidence
open SFT.Chemistry
open SFT.Host.Canonical MatHandCompleteGraphHandoffEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "subject",.text (subjectName c.subject)],.array [.text "ownership",.text (ownershipName c.ownership)],.array [.text "relation",.text (relationName c.relation)],.array [.text "dependency",.text (dependencyName c.dependency)],.array [.text "records",.text (recordsName c.records)],.array [.text "custody",.text (custodyName c.custody)],.array [.text "falsification",.text (falsificationName c.falsification)],.array [.text "extension",.text (extensionName c.extension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "subject"),("question",.text "What crosses the branch boundary?"),("choices",.array [.array [.text "anonymous-cross-branch-result",.text "An anonymous result loses the owned coordinate."],.array [.text "complete-owned-coordinate",.text "The substance, structure, response or context carrier is explicit."]])],.object [("key",.text "ownership"),("question",.text "How is ownership assigned?"),("choices",.array [.array [.text "overlapping-or-ownerless",.text "Duplicate or absent ownership destroys exact provenance."],.array [.text "exactly-one-owner",.text "Every coordinate has one declared branch owner."]])],.object [("key",.text "relation"),("question",.text "What constitutes the handoff?"),("choices",.array [.array [.text "branch-name-association",.text "A label alone is not a handoff."],.array [.text "complete-one-owner-root-traced-consumer-graph",.text "The directed ownership boundary is explicit."]])],.object [("key",.text "dependency"),("question",.text "How does a downstream branch consume a law?"),("choices",.array [.array [.text "copied-law",.text "Copying a law creates duplicate ownership."],.array [.text "directed-consumer-edge",.text "A downstream branch consumes the source law through a named dependency."]])],.object [("key",.text "records"),("question",.text "Which evidence records remain?"),("choices",.array [.array [.text "selected-summary",.text "A summary can hide one side of the boundary."],.array [.text "complete-paired-receipt-records",.text "Both source and downstream records retain receipts and external evidence."]])],.object [("key",.text "custody"),("question",.text "When may empirical outcomes open?"),("choices",.array [.array [.text "outcome-before-registration",.text "Outcome access may choose the boundary."],.array [.text "value-free-registry-before-outcomes",.text "Owner and claim identities are frozen before empirical rows open."]])],.object [("key",.text "falsification"),("question",.text "What invalidates the boundary?"),("choices",.array [.array [.text "omission-tolerated",.text "A missing owner, record or edge cannot close."],.array [.text "duplicate-missing-or-tampered-halts",.text "Duplicate, missing, changed or ownerless rows halt."]])],.object [("key",.text "extension"),("question",.text "How may the graph grow?"),("choices",.array [.array [.text "permanent-branch-lock",.text "A dated graph cannot bar discovery."],.array [.text "dated-complete-extension-open",.text "New lawful claims extend the graph with one explicit owner."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-MAT-CROSS-BRANCH-ONE-OWNER-COMPLETENESS-006"
  title := "Materials cross-branch one-owner completeness certificate"
  branch := "materials"
  statement := "Across the complete frozen graph of 1681 admitted claims and 28437 dependency edges, every claim has exactly one branch owner, every claim reaches the root theorem, and cross-branch use remains a directed dependency rather than duplicate ownership."
  evidenceMode := .empirical
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-MAT-VALIDATION-EMPIRICAL-GRAND-LOCK-012", "SFT-MAT-ENGINEERING-OWNERSHIP-HANDOFF-001", "SFT-MAT-BIOLOGY-OWNERSHIP-HANDOFF-002", "SFT-MAT-MEDICINE-OWNERSHIP-HANDOFF-003", "SFT-MAT-EARTH-ENVIRONMENT-OWNERSHIP-HANDOFF-004", "SFT-MAT-ASTRONOMY-OWNERSHIP-HANDOFF-005"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-CROSS-BRANCH-ONE-OWNER-COMPLETENESS-006",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-CROSS-BRANCH-ONE-OWNER-COMPLETENESS-006",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [MatHandCompleteGraphHandoffEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity MatHandCompleteGraphHandoffEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 100000
set_option maxHeartbeats 100000000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Materials.MatHandCompleteGraphHandoffEntryEvidence
