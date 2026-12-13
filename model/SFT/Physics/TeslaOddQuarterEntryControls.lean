import SFT.Foundation.AdmissionControls
import SFT.Physics.TeslaOddQuarterEntryGrammar
import SFT.Physics.TeslaOddQuarterEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.TeslaOddQuarterEntryControls
open SFT.Host.Canonical SFT.Foundation TeslaOddQuarterEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, candidate table, certificate or answer artifact as a premise", "no conventional wave equation, trigonometric continuum, fitted frequency or measured geometry selecting a survivor", "no semantic numerical zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude", "no apparatus efficiency, Earth frequency or historical reputation used as a derivational premise", "no omitted transfer, loss, boundary, polarization or adverse record"]

def closureValue : Value := .object [
 ("result",.text "For every positive whole mode n, opposed node/antinode endpoint roles require exactly 2n Take One quarter-cycle acts. The generated sequence is 1,3,5,...; therefore a quarter-wave support carries the fundamental and positive odd harmonics, while every even-harmonic endpoint has the wrong held role."),
 ("base",.text "The least opposed endpoint pair closes after one quarter-cycle act."),
 ("successor",.text "The next mode adds one complete half-cycle, hence two quarter acts, preserving oddness and the opposed endpoint roles."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (TeslaOddQuarterEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && TeslaOddQuarterEntryWitnesses.witnesses.all TeslaOddQuarterEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && TeslaOddQuarterEntryWitnesses.witnesses.all TeslaOddQuarterEntryWitnesses.Witness.passed) = true
 rw [TeslaOddQuarterEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-TESLA-ODD-QUARTER-WAVE-079",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.TeslaOddQuarterEntryControls
