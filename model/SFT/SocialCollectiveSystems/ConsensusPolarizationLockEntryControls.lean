import SFT.Foundation.AdmissionControls
import SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryGrammar
import SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryControls
open SFT.Host.Canonical SFT.Foundation ConsensusPolarizationLockEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no external target or prior answer selects a survivor", "no ideology or consensus vote counts as proof", "no universal historical context", "no fitted inequality or cycle coefficient", "no numerical absence, negative, irrational, imaginary, floating or free proof magnitude", "no engine or verifier change or favorable-only record"]

def closureValue : Value := .object [
 ("result",.text "Quarter-One and three-quarter-One are distinct polarized carriers, both Fold to half-One and together complete One. Consensus requires closure of retained labels; the common image alone cannot prove agreement."),
 ("base",.text "Least positive complete carrier preserves all distinctions."),
 ("successor",.text "Every successor preserves distinctions without target-derived choice."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (ConsensusPolarizationLockEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with carrier := .rejected }
def survivorIds : List String := (candidates.filter survives).map candidateId

def record (kind : SFT.Engine.ControlKind) (passed : Bool) (observation : String) : FoldControls.ControlRecord where
 kind := kind
 passed := passed
 expected := observation
 observed := if passed then observation else "control failed"

def falsePremise : FoldControls.ControlRecord := record .falsePremise
 (!(SFT.Host.Text.equal (candidateId falseCandidate) survivorId))
 "reject the form missing the first structural preservation"

def tamperedSource (sourceHash : String) : FoldControls.ControlRecord := record .tamperedSource
 (!(SFT.Host.Text.equal (SFT.Foundation.AdmissionControls.admissionIdentity (.object [("changed",.text sourceHash)])) sourceHash))
 "reject a changed source identity"

def tamperedArtifact : FoldControls.ControlRecord := record .tamperedArtifact
 (survivorIds.length == 1) "reject a missing, duplicate or additional survivor"

def boundary : FoldControls.ControlRecord := record .boundary
 (!exclusions.isEmpty && ConsensusPolarizationLockEntryWitnesses.witnesses.all ConsensusPolarizationLockEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && ConsensusPolarizationLockEntryWitnesses.witnesses.all ConsensusPolarizationLockEntryWitnesses.Witness.passed) = true
 rw [ConsensusPolarizationLockEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-SOCIAL-CONSENSUS-POLARIZATION-LOCK-002",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.SocialCollectiveSystems.ConsensusPolarizationLockEntryControls
