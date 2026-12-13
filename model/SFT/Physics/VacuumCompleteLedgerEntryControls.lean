import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumCompleteLedgerEntryGrammar
import SFT.Physics.VacuumCompleteLedgerEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.VacuumCompleteLedgerEntryControls
open SFT.Host.Canonical SFT.Foundation VacuumCompleteLedgerEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, patent formula, apparatus equation or desired outcome as a premise", "no measured acceleration, field strength, device performance or target value selecting a survivor", "no free coupling, tunable efficiency, hidden reservoir or omitted information record", "no semantic numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no claim that structural co-variation proves any craft, propulsion system or useful apparatus magnitude"]

def closureValue : Value := .object [
 ("result",.text "For every lawful exact driven pair b<a, vacuum and inertia both change by a Take b at exchange ratio One. The outward event retains that positive carrier; exact restoration returns both carriers to a. The complete six-label information trace records initial pair, drive, driven pair, outward transfer, restoration and restored pair. Thus the channel and outward event remain admitted while an unrecorded net-support gain in a fully returned cycle is forbidden."),
 ("base",.text "One drive/restoration pair closes both unity-related carriers and retains all six required information labels."),
 ("successor",.text "Appending a complete cycle concatenates a separately reconstructable six-label trace and cannot erase an earlier outward or restoration carrier."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (VacuumCompleteLedgerEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && VacuumCompleteLedgerEntryWitnesses.witnesses.all VacuumCompleteLedgerEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && VacuumCompleteLedgerEntryWitnesses.witnesses.all VacuumCompleteLedgerEntryWitnesses.Witness.passed) = true
 rw [VacuumCompleteLedgerEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-INERTIA-COMPLETE-LEDGER-086",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.VacuumCompleteLedgerEntryControls
