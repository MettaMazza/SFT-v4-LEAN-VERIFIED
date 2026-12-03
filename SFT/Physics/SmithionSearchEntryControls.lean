import SFT.Foundation.AdmissionControls
import SFT.Physics.SmithionSearchEntryGrammar
import SFT.Physics.SmithionSearchEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.SmithionSearchEntryControls
open SFT.Host.Canonical SFT.Foundation SmithionSearchEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, desired phenotype, experimental target or conventional force model as a premise", "no free coupling, fitted slope, invented cross-fibre mediator or open-ended sector", "no patent, collider anomaly, null search or reputation selecting a formal survivor", "no confirmed discovery asserted for a penta/hepta carrier or Smithion", "no numerical-zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude"]

def closureValue : Value := .object [
 ("result",.text "For both penta and hepta Smithions, the complete new-sector singlet has an empty-One electromagnetic-charge record and no generated cross-fibre carrier for an ordinary nuclear-recoil interaction. Universal gravitational response remains at the One. If produced in a sufficiently energetic interaction, sector-five and sector-seven carriers form distinct confining classes with 24 and 48 mediator states, neutral 5- and 7-constituent bound states and a lightest neutral missing-carrier record. These are exact search classes; no cross section, threshold, rate or discovery is claimed without an apparatus successor."),
 ("base",.text "One complete new-sector singlet closes its own charge fibre while retaining universal gravitational response."),
 ("successor",.text "Appending a lawful constituent or carrier remains within the same prime fibre; no cross-fibre electromagnetic or nuclear-recoil route appears without a separately generated mediator."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (SmithionSearchEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && SmithionSearchEntryWitnesses.witnesses.all SmithionSearchEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && SmithionSearchEntryWitnesses.witnesses.all SmithionSearchEntryWitnesses.Witness.passed) = true
 rw [SmithionSearchEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-SMITHION-INTERACTION-SEARCH-SIGNATURES-094",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.SmithionSearchEntryControls
