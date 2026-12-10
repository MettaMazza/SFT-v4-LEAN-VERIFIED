import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumRecurrenceWorkEntryControls
import SFT.Engine.RegistrationGate
namespace SFT.Physics.VacuumRecurrenceWorkEntryEvidence
open SFT.Host.Canonical VacuumRecurrenceWorkEntryGrammar

def candidateRecord (c : Candidate) : Value := .object [
 ("candidate_id",.text (candidateId c)),
 ("coordinates",.array [.array [.text "source",.text (axisSourceName c.axisSource)],.array [.text "outward",.text (axisOutwardName c.axisOutward)],.array [.text "return",.text (axisReturnName c.axisReturn)],.array [.text "outputs",.text (axisOutputsName c.axisOutputs)],.array [.text "subsystem",.text (axisSubsystemName c.axisSubsystem)],.array [.text "record",.text (axisRecordName c.axisRecord)],.array [.text "repetition",.text (axisRepetitionName c.axisRepetition)],.array [.text "extension",.text (axisExtensionName c.axisExtension)]]),
 ("exact_form",.text (exactForm c))]

def completenessRecord : Value := .object [
 ("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),
 ("axes",.array [.object [("key",.text "source"),("question",.text "What advances the depleted carrier?"),("choices",.array [.array [.text "unrecorded-external-source",.text "An unnamed source cannot close a conservation ledger."],.array [.text "admitted-Fold-recurrence",.text "The sealed one-third orbit supplies the exact one-third to two-thirds transition."]])],.object [("key",.text "outward"),("question",.text "Which outward split is retained?"),("choices",.array [.array [.text "work-only-without-residual",.text "Omitting the residual carrier prevents reconstruction."],.array [.text "half-equals-third-plus-sixth",.text "The half-One carrier is reconstructed exactly from one-third and one-sixth."]])],.object [("key",.text "return"),("question",.text "How is the vacuum restored?"),("choices",.array [.array [.text "repay-first-work-directly",.text "Direct repayment is the already admitted narrower route and does not enumerate Fold recurrence."],.array [.text "Fold-third-to-two-thirds-then-take-half",.text "The admitted Fold maps one-third to two-thirds, whose exact excess over half-One is a second one-sixth."]])],.object [("key",.text "outputs"),("question",.text "Which work carriers remain?"),("choices",.array [.array [.text "merge-or-discard-one-leg",.text "Discarding either leg changes the complete cycle."],.array [.text "two-distinct-positive-sixths",.text "Both positive one-sixth transfers remain separately reconstructible."]])],.object [("key",.text "subsystem"),("question",.text "What returns to its initial state?"),("choices",.array [.array [.text "vacuum-state-left-open",.text "An open final vacuum state is not cyclic."],.array [.text "vacuum-half-One-restored",.text "The second take returns the local vacuum exactly to one-half."]])],.object [("key",.text "record"),("question",.text "How is the source and sequence held?"),("choices",.array [.array [.text "outcome-only-record",.text "An outcome-only record hides the Fold act and transfer boundary."],.array [.text "complete-source-transition-output-record",.text "Every state, act and output carrier remains named."]])],.object [("key",.text "repetition"),("question",.text "What supports repeated operation?"),("choices",.array [.array [.text "completed-infinite-total",.text "A completed infinity is outside the admitted finite grammar."],.array [.text "every-positive-finite-cycle-count",.text "Successor repetition retains one exact work pair per finite cycle."]])],.object [("key",.text "extension"),("question",.text "Is an extra physical rule inserted?"),("choices",.array [.array [.text "free-extra-rule",.text "An added selector is a free parameter."],.array [.text "no-extra-rule",.text "The admitted half floor, recurrence, take and local drive exhaust the structural cycle."]])]]),
 ("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),
 ("product_exhaustion",.text "Every registered choice occurs once with every choice on every other axis.")]

def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
  claimId := "SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096"
  title := "Fold-recurrence-mediated half-One vacuum-work cycle"
  branch := "physics"
  statement := "The admitted half-One floor, one-third odd recurrence and exact Take relation compose a vacuum-restoring cycle with two retained positive one-sixth work carriers."
  evidenceMode := .formal
  rootTheorems := [SFT.Engine.rootTheoremId]
  dependencies := ["SFT-PHYS-VACUUM-HALF-ONE-FLOOR-003", "SFT-PHYS-VACUUM-ODD-RECURRENCE-003", "SFT-PHYS-VACUUM-ASYMMETRIC-BEAT-EXTRACTION-003", "SFT-PHYS-VACUUM-LOCAL-RESONANT-DRIVE-083", "SFT-PHYS-MECH-WORK-ENERGY-001", "SFT-PHYS-MECH-CONSERVATION-001", "SFT-MATH-EXACT-ARITHMETIC-001"]
  axioms := []
  freeParameters := []
  provenance := [.forwardForcing]
  sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)

def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
  candidateId := candidateId c
  exactForm := exactForm c
  traceHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096",.text generationRule,candidateRecord c])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096",.array ((registrationData "").dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])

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
  proofHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [VacuumRecurrenceWorkEntryControls.closureValue,.array (decisions.map SFT.Engine.decisionValue)])
  generalityCertificateHash := some (SFT.Foundation.AdmissionControls.admissionIdentity VacuumRecurrenceWorkEntryControls.closureValue)

def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

theorem nativeDecisionPreservesSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl

theorem nativeDecisionPreservesReason (c : Candidate) : (decisionData c).reason = decisionReason c := rfl

theorem registrationHasNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl

theorem registrationHasNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl

set_option maxRecDepth 20000 in
theorem lookupDependsOnlyOnIdentifier (id formA formB hashA hashB : String) :
    decideCandidate ⟨id,formA,hashA⟩ = decideCandidate ⟨id,formB,hashB⟩ := rfl

end SFT.Physics.VacuumRecurrenceWorkEntryEvidence
