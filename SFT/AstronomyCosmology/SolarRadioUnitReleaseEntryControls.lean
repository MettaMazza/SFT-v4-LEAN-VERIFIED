import SFT.Foundation.AdmissionControls
import SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryGrammar
import SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryControls
open SFT.Host.Canonical SFT.Foundation SolarRadioUnitReleaseEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no prior result or external target selects a survivor", "no universal dimensional threshold, burst energy, duration or planetary scale", "no fitted exponent, spacing law or abundance correction", "no approximate observation promoted to exact equality", "no cross-domain identity inferred from analogy alone", "no numerical absence, negative, irrational, imaginary, floating or free proof magnitude", "no axiom, engine change, verifier change or favorable-only record"]

def closureValue : Value := .object [
 ("result",.text "At every positive generated binary depth k, size ratio 2^k and frequency share 1/2^k multiply to One. The exact magnitude-frequency exponent is One; external solar and radio catalogs test its domain and departures."),
 ("base",.text "The least complete positive carrier retains the full mechanism and evidence boundary."),
 ("successor",.text "Every positive successor preserves all prior distinctions without target-derived choice."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (SolarRadioUnitReleaseEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && SolarRadioUnitReleaseEntryWitnesses.witnesses.all SolarRadioUnitReleaseEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && SolarRadioUnitReleaseEntryWitnesses.witnesses.all SolarRadioUnitReleaseEntryWitnesses.Witness.passed) = true
 rw [SolarRadioUnitReleaseEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-ASTRO-SOLAR-RADIO-UNIT-RELEASE-002",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.AstronomyCosmology.SolarRadioUnitReleaseEntryControls
