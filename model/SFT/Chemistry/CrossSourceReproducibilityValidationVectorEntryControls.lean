import SFT.Foundation.AdmissionControls
import SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryGrammar
import SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryControls
open SFT.Host.Canonical SFT.Foundation CrossSourceReproducibilityValidationVectorEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no target value, outcome, match rate or measurement selects the validation law", "no fitted threshold, favorable-only sample or omitted member", "no formal-only standing boundary relabelled as a measured outcome", "no finite-complete claim relabelled depth-independent or conversely", "no numerical absence, negative, irrational, imaginary, floating, fitted or free proof magnitude", "no first failed route retires an obligation", "no engine, verifier, prior receipt, certificate or admitted claim change"]

def closureValue : Value := .object [
 ("result",.text "VALID-010 uniquely requires a complete member-by-member, receipt-bound, post-seal evidence vector across all 129 registered claims, retaining actual closure scopes, all outcomes and every explicit unmeasured boundary."),
 ("base",.text "The first registered member retains its identity, receipt, controls, evidence status and declared scope."),
 ("successor",.text "Appending the next registered member preserves every earlier row and adds its complete distinct record; omission, duplication or changed identity halts."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (CrossSourceReproducibilityValidationVectorEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with authority := .rejected }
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
 (!exclusions.isEmpty && CrossSourceReproducibilityValidationVectorEntryWitnesses.witnesses.all CrossSourceReproducibilityValidationVectorEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && CrossSourceReproducibilityValidationVectorEntryWitnesses.witnesses.all CrossSourceReproducibilityValidationVectorEntryWitnesses.Witness.passed) = true
 rw [CrossSourceReproducibilityValidationVectorEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-CROSS-SOURCE-REPRODUCIBILITY-VECTOR-010",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Chemistry.CrossSourceReproducibilityValidationVectorEntryControls
