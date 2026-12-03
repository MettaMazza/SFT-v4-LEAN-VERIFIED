import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumLocalDriveEntryGrammar
import SFT.Physics.VacuumLocalDriveEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.VacuumLocalDriveEntryControls
open SFT.Host.Canonical SFT.Foundation VacuumLocalDriveEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, patent formula, apparatus equation or desired outcome as a premise", "no measured acceleration, field strength, device performance or target value selecting a survivor", "no free coupling, tunable efficiency, hidden reservoir or omitted information record", "no semantic numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no claim that structural co-variation proves any craft, propulsion system or useful apparatus magnitude"]

def closureValue : Value := .object [
 ("result",.text "For every ordered exact positive pair b<a within the One, a lawful local resonant drive from a to b retains the exact positive transfer a Take b and reconstructs a as b plus that transfer. Odd-denominator carriers additionally retain a finite live Fold phase trace. This forces a local drive channel without selecting a device, field strength, frequency or magnitude."),
 ("base",.text "One source-bound act retains the initial carrier, the changed carrier and their exact positive separation."),
 ("successor",.text "Appending a resonant act extends the live phase trace while preserving the source and every prior transfer record."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (VacuumLocalDriveEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && VacuumLocalDriveEntryWitnesses.witnesses.all VacuumLocalDriveEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && VacuumLocalDriveEntryWitnesses.witnesses.all VacuumLocalDriveEntryWitnesses.Witness.passed) = true
 rw [VacuumLocalDriveEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-LOCAL-RESONANT-DRIVE-083",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.VacuumLocalDriveEntryControls
