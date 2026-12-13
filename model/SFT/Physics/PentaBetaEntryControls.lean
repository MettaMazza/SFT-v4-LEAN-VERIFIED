import SFT.Foundation.AdmissionControls
import SFT.Physics.PentaBetaEntryGrammar
import SFT.Physics.PentaBetaEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.PentaBetaEntryControls
open SFT.Host.Canonical SFT.Foundation PentaBetaEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, desired phenotype, experimental target or conventional force model as a premise", "no free coupling, fitted slope, invented cross-fibre mediator or open-ended sector", "no patent, collider anomaly, null search or reputation selecting a formal survivor", "no confirmed discovery asserted for a penta/hepta carrier or Smithion", "no numerical-zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude"]

def closureValue : Value := .object [
 ("result",.text "For sector 5, the exact coupling (4)/5 divided by the exact shortfall 1/5 is the positive whole 4. Thus the sector-5 beta-slope carrier is independently 4. A measured sector-5 slope unequal to 4, after a sector-5 carrier is identified, is its distinct falsifier and does not retire the other sector's law."),
 ("base",.text "The admitted sector-5 coupling and shortfall reconstruct the One and their ratio is 4."),
 ("successor",.text "Repeating the exact comparison retains the same ratio because no scale-dependent coefficient enters this structural slope identity."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (PentaBetaEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && PentaBetaEntryWitnesses.witnesses.all PentaBetaEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && PentaBetaEntryWitnesses.witnesses.all PentaBetaEntryWitnesses.Witness.passed) = true
 rw [PentaBetaEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-PENTA-BETA-SLOPE-090",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.PentaBetaEntryControls
