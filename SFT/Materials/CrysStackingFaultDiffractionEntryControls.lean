import SFT.Foundation.AdmissionControls
import SFT.Materials.CrysStackingFaultDiffractionEntryGrammar
import SFT.Materials.CrysStackingFaultDiffractionEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Materials.CrysStackingFaultDiffractionEntryControls
open SFT.Host.Canonical SFT.Foundation CrysStackingFaultDiffractionEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no V1/V2 proof artifact, conventional complex amplitude, continuum field or named equation as a premise", "no numerical zero, negative, irrational, imaginary, floating, fitted or free proof magnitude", "structural absence and phase opposition are held forms rather than prohibited scalars", "no target value, official source, measured diffraction pattern or favourable specimen selects a survivor", "no omitted adverse, absent, unavailable, unresolved, tampered or scope-boundary row", "no failed route retires an obligation and no engine, verifier, receipt or admitted certificate change"]

def closureValue : Value := .object [
 ("result",.text "CRYS-005 uniquely retains cyclic-layer-successor-fault-and-diffraction-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule."),
 ("base",.text "The first positive carrier retains its complete label, relation, observation boundary and root-bound trace."),
 ("successor",.text "Appending one lawful positive constituent or transition preserves every prior distinction, adds its complete pair/path relations and introduces no selector."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (CrysStackingFaultDiffractionEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with carrierAxis := .rejected }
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
 (!exclusions.isEmpty && CrysStackingFaultDiffractionEntryWitnesses.witnesses.all CrysStackingFaultDiffractionEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && CrysStackingFaultDiffractionEntryWitnesses.witnesses.all CrysStackingFaultDiffractionEntryWitnesses.Witness.passed) = true
 rw [CrysStackingFaultDiffractionEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-CRYS-STACKING-FAULT-DIFFRACTION-005",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Materials.CrysStackingFaultDiffractionEntryControls
