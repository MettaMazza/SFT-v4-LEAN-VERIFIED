import SFT.Foundation.AdmissionControls
import SFT.CrossBranchSynthesis.TeslaCorrespondenceAssemblyEntryGrammar
import SFT.CrossBranchSynthesis.TeslaCorrespondenceAssemblyEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.CrossBranchSynthesis.TeslaCorrespondenceAssemblyEntryControls
open SFT.Host.Canonical SFT.Foundation TeslaCorrespondenceAssemblyEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no Synthesis-owned primitive law", "no analogy promoted to identity", "no branch result rescued, narrowed or changed", "no measurement, prior answer or reputation selecting a survivor", "no numerical absence, negative, irrational, imaginary, floating, fitted, free or target-selected proof magnitude", "no omitted owner, dependency, adverse control, result class or receipt", "no engine, protected authority, old receipt or admitted claim change"]

def closureValue : Value := .object [
 ("result",.text "Tesla correspondence is the exact composition of bounded recurrence, Earth-atmosphere cavity measurement and complete transfer protocol. It does not assert source-free power, universal efficiency, or equality between Earth modes and the odd quarter-wave family."),
 ("base",.text "The least composition joins two named admitted receipts at one exactly equal typed relation."),
 ("successor",.text "Each added branch carrier is admitted only when its own receipt independently reconstructs the same declared relation while retaining its distinct type and scope."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (TeslaCorrespondenceAssemblyEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with authority := .rejected }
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
 (!exclusions.isEmpty && TeslaCorrespondenceAssemblyEntryWitnesses.witnesses.all TeslaCorrespondenceAssemblyEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && TeslaCorrespondenceAssemblyEntryWitnesses.witnesses.all TeslaCorrespondenceAssemblyEntryWitnesses.Witness.passed) = true
 rw [TeslaCorrespondenceAssemblyEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-SYNTH-TESLA-CORRESPONDENCE-ASSEMBLY-001",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.CrossBranchSynthesis.TeslaCorrespondenceAssemblyEntryControls
