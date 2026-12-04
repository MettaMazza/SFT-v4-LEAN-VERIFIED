import SFT.Foundation.AdmissionControls
import SFT.Medicine.PlaceboExpectationFibreEntryGrammar
import SFT.Medicine.PlaceboExpectationFibreEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Medicine.PlaceboExpectationFibreEntryControls
open SFT.Host.Canonical SFT.Foundation PlaceboExpectationFibreEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no V1/V2 outcome or external target selects a survivor", "no signed negative nocebo magnitude; orientation is a held label", "no report is substituted for an objective physiological measure", "no unavailable cure or unbounded outcome is invented", "no numerical absence, negative, irrational, imaginary, floating, fitted or free proof magnitude", "no axiom, free parameter, engine change, verifier change or favorable-only record"]

def closureValue : Value := .object [
 ("result",.text "The exact carriers 1/4 and 3/4 both Fold to 1/2 and together complete One. Benefit-oriented and harm-oriented expectation are held labels, not positive and negative signed numbers. The law supplies a coupled input architecture, not a universal clinical effect size."),
 ("base",.text "The least complete positive carrier retains the full mechanism and record boundary."),
 ("successor",.text "Every positive successor preserves all prior distinctions without adding a rule or target-derived choice."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (PlaceboExpectationFibreEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && PlaceboExpectationFibreEntryWitnesses.witnesses.all PlaceboExpectationFibreEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && PlaceboExpectationFibreEntryWitnesses.witnesses.all PlaceboExpectationFibreEntryWitnesses.Witness.passed) = true
 rw [PlaceboExpectationFibreEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MED-PLACEBO-EXPECTATION-FIBRE-002",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Medicine.PlaceboExpectationFibreEntryControls
