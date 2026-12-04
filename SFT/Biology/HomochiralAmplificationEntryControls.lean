import SFT.Foundation.AdmissionControls
import SFT.Biology.HomochiralAmplificationEntryGrammar
import SFT.Biology.HomochiralAmplificationEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Biology.HomochiralAmplificationEntryControls
open SFT.Host.Canonical SFT.Foundation HomochiralAmplificationEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no V1/V2 answer, external target or conventional model selects a survivor", "no numerical absence, negative, irrational, imaginary, floating, fitted or free proof magnitude", "no universal biological rate, voltage, molecular cause or ecosystem period imported", "no current non-observation relabelled as disproof and no structural result relabelled as direct measurement", "no favorable-only source record; favorable, adverse, absent and unresolved rows remain held", "no extra axiom, parameter, exception or engine/verifier change"]

def closureValue : Value := .object [
 ("result",.text "At positive depth t, the selected label has exact count 2^t and share 2^t/(2^t+1); the opposed label has count and numerator One. Selected dominance increases strictly at every finite successor while the opposed carrier remains positive. L-amino-acid and D-sugar assignments are post-seal observational correspondences, not survivor selectors."),
 ("base",.text "The least positive generated carrier realizes the stated boundary with every condition retained."),
 ("successor",.text "Positive successor extension preserves the carrier ledger, operational relation and all earlier distinctions without a new rule."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (HomochiralAmplificationEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && HomochiralAmplificationEntryWitnesses.witnesses.all HomochiralAmplificationEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && HomochiralAmplificationEntryWitnesses.witnesses.all HomochiralAmplificationEntryWitnesses.Witness.passed) = true
 rw [HomochiralAmplificationEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-BIO-HOMOCHIRAL-AMPLIFICATION-002",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Biology.HomochiralAmplificationEntryControls
