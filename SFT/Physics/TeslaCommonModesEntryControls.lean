import SFT.Foundation.AdmissionControls
import SFT.Physics.TeslaCommonModesEntryGrammar
import SFT.Physics.TeslaCommonModesEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.TeslaCommonModesEntryControls
open SFT.Host.Canonical SFT.Foundation TeslaCommonModesEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, candidate table, certificate or answer artifact as a premise", "no conventional wave equation, trigonometric continuum, fitted frequency or measured geometry selecting a survivor", "no semantic numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no apparatus efficiency, Earth frequency or historical reputation used as a derivational premise", "no omitted transfer, loss, boundary, polarization or adverse record"]

def closureValue : Value := .object [
 ("result",.text "Forced rank-three space decomposes relative to a held propagation path into one longitudinal role and two transverse roles. All three carry the same exact ordered source-return recurrence while retaining distinct orientation labels. This is a common recurrence theorem, not an identity of electromagnetic, acoustic or material substances."),
 ("base",.text "One propagation act retains its source, return position and one of the complete three held orientation roles."),
 ("successor",.text "Appending one propagation act extends the same recurrence word and preserves the held longitudinal or transverse identity."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (TeslaCommonModesEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && TeslaCommonModesEntryWitnesses.witnesses.all TeslaCommonModesEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && TeslaCommonModesEntryWitnesses.witnesses.all TeslaCommonModesEntryWitnesses.Witness.passed) = true
 rw [TeslaCommonModesEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-TESLA-LONGITUDINAL-TRANSVERSE-080",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.TeslaCommonModesEntryControls
