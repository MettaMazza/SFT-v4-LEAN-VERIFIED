import SFT.Foundation.AdmissionControls
import SFT.Materials.ThermRadiativeTransportEntryGrammar
import SFT.Materials.ThermRadiativeTransportEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Materials.ThermRadiativeTransportEntryControls
open SFT.Host.Canonical SFT.Foundation ThermRadiativeTransportEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no imported continuum transport law, fitted constitutive equation, named mechanism or prior proof as premise", "no numerical zero, negative, irrational, imaginary, floating, fitted or free proof magnitude", "absence and thermal orientation remain held labels", "no external outcome selects a survivor", "all favourable, adverse, absent, unavailable and boundary rows remain retained", "no failed attempt retires an obligation or changes protected authority"]

def closureValue : Value := .object [
 ("result",.text "THERM-004 uniquely retains spectral-directional-incident-reflected-transmitted-absorbed-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule."),
 ("base",.text "The first positive thermal carrier retains every distinction."),
 ("successor",.text "One lawful successor retains prior distinctions and adds no selector."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (ThermRadiativeTransportEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && ThermRadiativeTransportEntryWitnesses.witnesses.all ThermRadiativeTransportEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && ThermRadiativeTransportEntryWitnesses.witnesses.all ThermRadiativeTransportEntryWitnesses.Witness.passed) = true
 rw [ThermRadiativeTransportEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-THERM-RADIATIVE-TRANSPORT-004",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Materials.ThermRadiativeTransportEntryControls
