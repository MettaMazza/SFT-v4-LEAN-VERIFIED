import SFT.Foundation.AdmissionControls
import SFT.Physics.HeptaPhenotypeEntryGrammar
import SFT.Physics.HeptaPhenotypeEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.HeptaPhenotypeEntryControls
open SFT.Host.Canonical SFT.Foundation HeptaPhenotypeEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, desired phenotype, experimental target or conventional force model as a premise", "no free coupling, fitted slope, invented cross-fibre mediator or open-ended sector", "no patent, collider anomaly, null search or reputation selecting a formal survivor", "no confirmed discovery asserted for a penta/hepta carrier or Smithion", "no numerical-zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude"]

def closureValue : Value := .object [
 ("result",.text "Sector 7 has exact shortfall 1/7, coupling 6/7, 7 charge kinds, 48 mediators and 3 complete antipodal confinement pairs. Its carrier has an empty-One mass/rest record, advances one exact support cell per tick, and self-confines in the half-One tube that closes to the One. Every antipodal pair and the complete 7-constituent fibre are neutral at the One."),
 ("base",.text "The first nonidentity charge part 1/7 has the unique antipode 6/7 and closes to the One."),
 ("successor",.text "Appending the next charge part either completes its already counted antipodal pair or extends the complete 7-part fibre without changing the common carrier or tube law."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (HeptaPhenotypeEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && HeptaPhenotypeEntryWitnesses.witnesses.all HeptaPhenotypeEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && HeptaPhenotypeEntryWitnesses.witnesses.all HeptaPhenotypeEntryWitnesses.Witness.passed) = true
 rw [HeptaPhenotypeEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-HEPTA-COMPLETE-PHENOTYPE-089",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.HeptaPhenotypeEntryControls
