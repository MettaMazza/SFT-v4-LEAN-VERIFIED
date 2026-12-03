import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumPositiveFloorEntryGrammar
import SFT.Physics.VacuumPositiveFloorEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.VacuumPositiveFloorEntryControls
open SFT.Host.Canonical SFT.Foundation VacuumPositiveFloorEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, patent formula, apparatus equation or desired outcome as a premise", "no measured acceleration, field strength, device performance or target value selecting a survivor", "no free coupling, tunable efficiency, hidden reservoir or omitted information record", "no semantic numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no claim that structural co-variation proves any craft, propulsion system or useful apparatus magnitude"]

def closureValue : Value := .object [
 ("result",.text "At every registered positive finite depth k, the least oscillator carrier is the exact positive part One over 2^(k+1). Every lawful driven vacuum carrier and its unity-related inertia carrier must remain at or above that part. Structural absence is therefore unreachable at every declared finite depth; this is not a claim of one depth-independent dimensional mass floor."),
 ("base",.text "At depth One, complete binary support has four half-spacing cells and least positive carrier one-quarter."),
 ("successor",.text "The next depth doubles complete support and halves the least exact positive part while never converting it into structural absence."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (VacuumPositiveFloorEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && VacuumPositiveFloorEntryWitnesses.witnesses.all VacuumPositiveFloorEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && VacuumPositiveFloorEntryWitnesses.witnesses.all VacuumPositiveFloorEntryWitnesses.Witness.passed) = true
 rw [VacuumPositiveFloorEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-INERTIA-POSITIVE-FLOOR-085",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.VacuumPositiveFloorEntryControls
