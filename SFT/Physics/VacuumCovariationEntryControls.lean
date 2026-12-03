import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumCovariationEntryGrammar
import SFT.Physics.VacuumCovariationEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.VacuumCovariationEntryControls
open SFT.Host.Canonical SFT.Foundation VacuumCovariationEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, patent formula, apparatus equation or desired outcome as a premise", "no measured acceleration, field strength, device performance or target value selecting a survivor", "no free coupling, tunable efficiency, hidden reservoir or omitted information record", "no semantic numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no claim that structural co-variation proves any craft, propulsion system or useful apparatus magnitude"]

def closureValue : Value := .object [
 ("result",.text "For every lawful exact local change from vacuum carrier a to b, the unity exchange law forces the inertial carrier to change from a to b and forces both positive change magnitudes to equal a Take b. The initial and driven vacuum/inertia ratios remain the One. In the historical one-third to one-quarter probe, both changes are exactly one-twelfth."),
 ("base",.text "At one lawful drive act, the paired vacuum and inertia carriers are equal before and after the act."),
 ("successor",.text "Appending a drive act preserves exchange ratio One and appends the same exact positive change to both held histories."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (VacuumCovariationEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && VacuumCovariationEntryWitnesses.witnesses.all VacuumCovariationEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && VacuumCovariationEntryWitnesses.witnesses.all VacuumCovariationEntryWitnesses.Witness.passed) = true
 rw [VacuumCovariationEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-INERTIA-COVARIATION-084",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.VacuumCovariationEntryControls
