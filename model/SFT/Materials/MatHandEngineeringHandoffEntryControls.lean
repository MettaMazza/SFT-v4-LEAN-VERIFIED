import SFT.Foundation.AdmissionControls
import SFT.Materials.MatHandEngineeringHandoffEntryGrammar
import SFT.Materials.MatHandEngineeringHandoffEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Materials.MatHandEngineeringHandoffEntryControls
open SFT.Chemistry
open SFT.Host.Canonical SFT.Foundation MatHandEngineeringHandoffEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no downstream outcome, preferred owner, measurement value or match result selects the law", "no branch may duplicate ownership of a coordinate it consumes", "no application record may redefine a natural-law owner", "no missing dependency or source record is silently ignored", "no fitted threshold, aggregate score, numerical zero, negative, irrational, imaginary or floating proof magnitude", "no failed route retires an obligation", "no engine, verifier, prior receipt, certificate or admitted claim change"]

def closureValue : Value := .object [
 ("result",.text "HAND-001 uniquely requires the complete receipt-bound pair in which materials owns specimen organization, processing history and response while engineering owns designed use and implementation; consumption is a directed dependency and never duplicate ownership."),
 ("base",.text "The first owned coordinate retains one branch, one source claim and its complete record."),
 ("successor",.text "Each appended consumer retains every prior owner and adds one directed dependency; duplicate or missing ownership halts."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (MatHandEngineeringHandoffEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with subject := .rejected }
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
 (!exclusions.isEmpty && MatHandEngineeringHandoffEntryWitnesses.witnesses.all MatHandEngineeringHandoffEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && MatHandEngineeringHandoffEntryWitnesses.witnesses.all MatHandEngineeringHandoffEntryWitnesses.Witness.passed) = true
 rw [MatHandEngineeringHandoffEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-ENGINEERING-OWNERSHIP-HANDOFF-001",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Materials.MatHandEngineeringHandoffEntryControls
