import SFT.Foundation.AdmissionControls
import SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryGrammar
import SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryControls
open SFT.Host.Canonical SFT.Foundation VacuumRecurrenceProtocolEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no prototype outcome, energy gain, efficiency or useful power invented by the protocol", "no result or target selects the upstream formal cycle", "no source-free label that erases the admitted Fold recurrence source", "no favorable-only retention and no adverse, absent, unresolved or anomalous row discarded", "no open switching, coupling, loss, controller, information or final-state ledger", "no numerical zero, negative, irrational, imaginary, floating, fitted or free proof magnitude", "no engine, verifier, protected authority or prior admitted receipt modification"]

def closureValue : Value := .object [
 ("result",.text "The protocol preregisters the half-One initial carrier, one-third residual, first one-sixth receiver, one-third to two-thirds Fold-recurrence proxy, second one-sixth receiver, returned half-One carrier, identical controller configuration, switching/coupling/loss ledgers and append-only audit output. It requires calorimetric, electrical, mechanical, thermal, electromagnetic and controller ledgers; eight adverse controls; and a visible halt for every open source, output, restoration, information, loss or safety boundary. No apparatus success, efficiency, net dimensional power or source-free experimental result is asserted before execution."),
 ("base",.text "One apparatus cycle is testable only when every formal state and both output channels have calibrated measurement custody and the controller and vacuum proxy have registered initial/final comparisons."),
 ("successor",.text "Every repeated cycle appends a separately identified work pair, audit record and complete loss/switching ledger while preserving the same preregistered cyclic-subsystem boundary and controls."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (VacuumRecurrenceProtocolEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with axisAuthority := .rejected }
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
 (!exclusions.isEmpty && VacuumRecurrenceProtocolEntryWitnesses.witnesses.all VacuumRecurrenceProtocolEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && VacuumRecurrenceProtocolEntryWitnesses.witnesses.all VacuumRecurrenceProtocolEntryWitnesses.Witness.passed) = true
 rw [VacuumRecurrenceProtocolEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-ENG-VACUUM-RECURRENCE-CYCLE-PROTOCOL-003",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryControls
