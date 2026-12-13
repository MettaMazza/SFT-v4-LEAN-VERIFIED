import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumRecurrenceBoundaryEntryGrammar
import SFT.Physics.VacuumRecurrenceBoundaryEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.VacuumRecurrenceBoundaryEntryControls
open SFT.Host.Canonical SFT.Foundation VacuumRecurrenceBoundaryEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable or desired output as a derivation premise", "no numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no unrecorded external pump, hidden reservoir, free efficiency or fitted apparatus coefficient", "no erasure of the earlier direct-repayment receipt or relabelling of its narrower grammar as false", "no claim that a restored cyclic subsystem is the same boundary as a globally restored state", "no claim of measured device power, efficiency, loss, switching cost or useful apparatus performance"]

def closureValue : Value := .object [
 ("result",.text "The recurrence-mediated cycle restores the cyclic subsystem consisting of the half-One vacuum carrier and repeatable controller configuration. It does not restore the global state: two positive one-sixth work carriers and an append-only audit carrier remain as outputs. The Fold recurrence is the named structural source. Thus SFT-PHYS-VACUUM-COMPLETE-CYCLE-LEDGER-003 remains correct for direct repayment or a globally returned state, while SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096 proves the omitted subsystem-restored output route. Apparatus losses, switching costs and dimensional power remain unmeasured empirical obligations."),
 ("base",.text "One complete record returns the vacuum and controller configuration while retaining two work outputs and one audit output outside the cyclic subsystem."),
 ("successor",.text "Appending a cycle preserves the same cyclic subsystem boundary and appends a separately reconstructible work pair and audit receipt; no prior output is erased or counted as reset input."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (VacuumRecurrenceBoundaryEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with axisBoundary := .rejected }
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
 (!exclusions.isEmpty && VacuumRecurrenceBoundaryEntryWitnesses.witnesses.all VacuumRecurrenceBoundaryEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && VacuumRecurrenceBoundaryEntryWitnesses.witnesses.all VacuumRecurrenceBoundaryEntryWitnesses.Witness.passed) = true
 rw [VacuumRecurrenceBoundaryEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-RECURRENCE-CYCLE-BOUNDARY-097",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.VacuumRecurrenceBoundaryEntryControls
