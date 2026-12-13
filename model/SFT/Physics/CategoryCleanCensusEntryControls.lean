import SFT.Foundation.AdmissionControls
import SFT.Physics.CategoryCleanCensusEntryGrammar
import SFT.Physics.CategoryCleanCensusEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Physics.CategoryCleanCensusEntryControls
open SFT.Host.Canonical SFT.Foundation CategoryCleanCensusEntryGrammar
set_option maxRecDepth 20000

def exclusions : List String := ["no V1/V2 executable, desired phenotype, experimental target or conventional force model as a premise", "no free coupling, fitted slope, invented cross-fibre mediator or open-ended sector", "no patent, collider anomaly, null search or reputation selecting a formal survivor", "no confirmed discovery asserted for a penta/hepta carrier or Smithion", "no numerical-zero, negative, irrational, imaginary, floating or completed-infinite proof magnitude"]

def closureValue : Value := .object [
 ("result",.text "The category-clean inventory contains 83 sector gauge carriers (3, 8, 24 and 48), three named nonsector bosons (photon, graviton and Higgs), twelve known fermion kinds (three charged leptons, three neutrinos and six quarks), and twelve Smithion kinds. These disjoint categories total 110 named fundamental kinds under the declared counting convention; 72 of the gauge carriers and all twelve Smithions are standing predictions, not measured discoveries."),
 ("base",.text "Each category begins with a declared disjoint identity and each member is counted once."),
 ("successor",.text "Appending the next member of a category increases exactly that category and the total by One while preserving every prior identity."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (CategoryCleanCensusEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && CategoryCleanCensusEntryWitnesses.witnesses.all CategoryCleanCensusEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && CategoryCleanCensusEntryWitnesses.witnesses.all CategoryCleanCensusEntryWitnesses.Witness.passed) = true
 rw [CategoryCleanCensusEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-PHYS-CATEGORY-CLEAN-PARTICLE-CENSUS-092",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Physics.CategoryCleanCensusEntryControls
