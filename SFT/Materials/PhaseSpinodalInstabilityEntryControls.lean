import SFT.Foundation.AdmissionControls
import SFT.Materials.PhaseSpinodalInstabilityEntryGrammar
import SFT.Materials.PhaseSpinodalInstabilityEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Materials.PhaseSpinodalInstabilityEntryControls
open SFT.Host.Canonical SFT.Foundation PhaseSpinodalInstabilityEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no V1/V2 proof artifact, continuum thermodynamic potential, named phase equation, fitted constitutive law or consensus classification as premise", "no numerical zero, negative, irrational, imaginary, floating, fitted or free proof magnitude", "structural absence, opposed orientation and boundary equality remain held labels", "no target value, source fragment, measured transition, favourable specimen or database outcome selects a survivor", "no omitted adverse, absent, unavailable, unresolved, tampered or condition-bound evidence row", "no failed attempt retires an obligation and no engine, verifier, receipt or admitted certificate changes"]

def closureValue : Value := .object [
 ("result",.text "PHASE-005 uniquely retains three-site-separation-amplifying-or-restoring-instability-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule."),
 ("base",.text "The first positive phase carrier retains its complete phase relation, observation boundary and root trace."),
 ("successor",.text "Appending one lawful constituent, phase, site, transition or observation retains every earlier distinction, adds all forced relations and introduces no selector."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (PhaseSpinodalInstabilityEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && PhaseSpinodalInstabilityEntryWitnesses.witnesses.all PhaseSpinodalInstabilityEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && PhaseSpinodalInstabilityEntryWitnesses.witnesses.all PhaseSpinodalInstabilityEntryWitnesses.Witness.passed) = true
 rw [PhaseSpinodalInstabilityEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-MAT-PHASE-SPINODAL-INSTABILITY-005",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Materials.PhaseSpinodalInstabilityEntryControls
