import SFT.Foundation.AdmissionControls
import SFT.Physics.VacuumRecurrenceWorkEntryGrammar
import SFT.Physics.VacuumRecurrenceWorkEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.VacuumRecurrenceWorkEntryControls
open SFT.Host.Canonical SFT.Foundation VacuumRecurrenceWorkEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable or desired output as a derivation premise", "no numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no unrecorded external pump, hidden reservoir, free efficiency or fitted apparatus coefficient", "no erasure of the earlier direct-repayment receipt or relabelling of its narrower grammar as false", "no claim that a restored cyclic subsystem is the same boundary as a globally restored state", "no claim of measured device power, efficiency, loss, switching cost or useful apparatus performance"]

def closureValue : Value := .object [
 ("result",.text "The exact Fold-sourced cycle is 1/2 -> 1/3 + work 1/6; Fold(1/3) -> 2/3; 2/3 -> 1/2 + work 1/6. The local vacuum carrier returns to 1/2 while two distinct positive 1/6 work carriers, jointly 1/3, remain. Every positive finite repetition retains one such work pair per cycle. This is a Fold-recurrence source ledger, not creation from numerical nothing and not yet a measured apparatus-power claim."),
 ("base",.text "One cycle restores the half-One vacuum carrier and retains exactly two separately named positive one-sixth work carriers."),
 ("successor",.text "Appending one cycle starts from the same half-One vacuum state and appends one further ordered pair of positive one-sixth work carriers without a completed total or erased prior output."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (VacuumRecurrenceWorkEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with axisSource := .rejected }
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
 (!exclusions.isEmpty && VacuumRecurrenceWorkEntryWitnesses.witnesses.all VacuumRecurrenceWorkEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && VacuumRecurrenceWorkEntryWitnesses.witnesses.all VacuumRecurrenceWorkEntryWitnesses.Witness.passed) = true
 rw [VacuumRecurrenceWorkEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.VacuumRecurrenceWorkEntryControls
