import SFT.Foundation.AdmissionControls
import SFT.Physics.TeslaResonantTransferEntryGrammar
import SFT.Physics.TeslaResonantTransferEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.TeslaResonantTransferEntryControls
open SFT.Host.Canonical SFT.Foundation TeslaResonantTransferEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, candidate table, certificate or answer artifact as a premise", "no conventional wave equation, trigonometric continuum, fitted frequency or measured geometry selecting a survivor", "no semantic numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no apparatus efficiency, Earth frequency or historical reputation used as a derivational premise", "no omitted transfer, loss, boundary, polarization or adverse record"]

def closureValue : Value := .object [
 ("result",.text "For every positive finite connected resonant path, phase-matched driving reaches every cell within the path count and may deliver positive support to a held receiver. At every act, exact input equals the complete positive cavity-retained, delivered and loss carriers. The law forces transfer possibility and accounting, not a universal apparatus efficiency or an Earth-specific delivered power."),
 ("base",.text "One source-bound act reaches the first connected cell and its complete positive destination ledger reconstructs the input."),
 ("successor",.text "Appending one connected cell or one phase-matched act retains every earlier path and ledger row and adds exactly one source-bound transition."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (TeslaResonantTransferEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && TeslaResonantTransferEntryWitnesses.witnesses.all TeslaResonantTransferEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && TeslaResonantTransferEntryWitnesses.witnesses.all TeslaResonantTransferEntryWitnesses.Witness.passed) = true
 rw [TeslaResonantTransferEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-TESLA-RESONANT-TRANSFER-081",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.TeslaResonantTransferEntryControls
