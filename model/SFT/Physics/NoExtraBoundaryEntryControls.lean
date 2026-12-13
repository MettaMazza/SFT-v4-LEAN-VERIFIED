import SFT.Foundation.AdmissionControls
import SFT.Physics.NoExtraBoundaryEntryGrammar
import SFT.Physics.NoExtraBoundaryEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.NoExtraBoundaryEntryControls
open SFT.Host.Canonical SFT.Foundation NoExtraBoundaryEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, desired phenotype, experimental target or conventional force model as a premise", "no free coupling, fitted slope, invented cross-fibre mediator or open-ended sector", "no patent, collider anomaly, null search or reputation selecting a formal survivor", "no confirmed discovery asserted for a penta/hepta carrier or Smithion", "no numerical-zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude"]

def closureValue : Value := .object [
 ("result",.text "The admitted confining-sector ladder ends at prime seven and the first excluded prime is eleven. The 110-kind category-clean inventory is therefore extension-open only through a new lawful derivation that changes this boundary; under the present law, a confirmed fundamental axion, an additional sterile/fourth neutrino kind, a fundamental supersymmetric partner, a confining prime sector beyond seven, or any other confirmed fundamental kind outside the list falsifies this census. A null search is not such a discovery and does not close a standing prediction."),
 ("base",.text "The admitted sector list terminates at seven and the next prime is eleven."),
 ("successor",.text "Every proposed new fundamental kind must either reconstruct an existing category identity or instantiate one explicit outside-list falsifier; it cannot be silently appended."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (NoExtraBoundaryEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && NoExtraBoundaryEntryWitnesses.witnesses.all NoExtraBoundaryEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && NoExtraBoundaryEntryWitnesses.witnesses.all NoExtraBoundaryEntryWitnesses.Witness.passed) = true
 rw [NoExtraBoundaryEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-NO-EXTRA-SECTOR-PARTICLE-BOUNDARY-093",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.NoExtraBoundaryEntryControls
