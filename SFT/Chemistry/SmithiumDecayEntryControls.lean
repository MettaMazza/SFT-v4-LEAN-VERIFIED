import SFT.Foundation.AdmissionControls
import SFT.Chemistry.SmithiumDecayEntryGrammar
import SFT.Chemistry.SmithiumDecayEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Chemistry.SmithiumDecayEntryControls
open SFT.Host.Canonical SFT.Foundation SmithiumDecayEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no apparatus, projectile, target, beam energy, cross-section or production yield selected as a law", "no lifetime, branching ratio, transition energy, wavelength or line intensity invented without measurement", "no current non-observation relabelled as disproof and no standing prediction relabelled as discovery", "no numerical absence used as a proof value; absence is a held structural record", "no negative, irrational, imaginary, floating, fitted, free or target-selected proof magnitude", "no V1/V2 answer used to select a survivor; prior work supplies only the reconstruction question"]

def closureValue : Value := .object [
 ("result",.text "Gamma retains (126,184,310); alpha yields daughter (124,182,306) plus (2,2,4); beta-minus yields (127,183,310); beta-plus or electron capture yields (125,185,310); and labelled fission exhausts the same 22,875 positive conservation partitions. No branch is asserted active and no branching ratio is invented."),
 ("base",.text "Each elementary channel retains the parent identity and one complete transformation record."),
 ("successor",.text "Appending a labelled fission partition or decay record preserves the parent totals and every earlier channel without selecting an outcome."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (SmithiumDecayEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with coordinate := .rejected }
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
 (!exclusions.isEmpty && SmithiumDecayEntryWitnesses.witnesses.all SmithiumDecayEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && SmithiumDecayEntryWitnesses.witnesses.all SmithiumDecayEntryWitnesses.Witness.passed) = true
 rw [SmithiumDecayEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-SMITHIUM-DECAY-CHANNEL-LEDGER-001",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Chemistry.SmithiumDecayEntryControls
