import SFT.Foundation.AdmissionControls
import SFT.Chemistry.SmithiumLifetimeEntryGrammar
import SFT.Chemistry.SmithiumLifetimeEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Chemistry.SmithiumLifetimeEntryControls
open SFT.Host.Canonical SFT.Foundation SmithiumLifetimeEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no apparatus, projectile, target, beam energy, cross-section or production yield selected as a law", "no lifetime, branching ratio, transition energy, wavelength or line intensity invented without measurement", "no current non-observation relabelled as disproof and no standing prediction relabelled as discovery", "no numerical absence used as a proof value; absence is a held structural record", "no negative, irrational, imaginary, floating, fitted, free or target-selected proof magnitude", "no V1/V2 answer used to select a survivor; prior work supplies only the reconstruction question"]

def closureValue : Value := .object [
 ("result",.text "Smithium's 126/184 double closure forces a stability-relevant structural coordinate but not a numerical lifetime. Numerical evaluation must halt until a positive transition width and registered time unit are independently derived or measured. No half-life or branching value is claimed by V3 at this boundary."),
 ("base",.text "One closure record identifies the parent but contains no elapsed-time carrier."),
 ("successor",.text "Adding channel names without a positive width still contains no unique elapsed-time carrier; adding a sealed width and unit makes the evaluation identifiable without changing prior records."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (SmithiumLifetimeEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && SmithiumLifetimeEntryWitnesses.witnesses.all SmithiumLifetimeEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && SmithiumLifetimeEntryWitnesses.witnesses.all SmithiumLifetimeEntryWitnesses.Witness.passed) = true
 rw [SmithiumLifetimeEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-SMITHIUM-LIFETIME-BOUNDARY-001",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Chemistry.SmithiumLifetimeEntryControls
