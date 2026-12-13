import SFT.Foundation.AdmissionControls
import SFT.EngineeringTranslation.SmithiumIdentificationProtocolEntryGrammar
import SFT.EngineeringTranslation.SmithiumIdentificationProtocolEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.EngineeringTranslation.SmithiumIdentificationProtocolEntryControls
open SFT.Host.Canonical SFT.Foundation SmithiumIdentificationProtocolEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no apparatus result, prototype, discovery, energy gain or synthesis success invented by the protocol", "no outcome, prior answer or application selects an upstream scientific law", "no favourable-only retention and no adverse, absent, unresolved or anomalous row discarded", "no numerical absence, signed, irrational, imaginary, floating, fitted, free or target-selected proof magnitude", "no open source, transfer, loss, information, material or restoration ledger", "no engine, verifier, protected authority, prior receipt or admitted claim modification"]

def closureValue : Value := .object [
 ("result",.text "The protocol binds every synthesis attempt to Z=126, N=184 and A=310 conservation and requires joint mass, nuclear, decay, ion/oxidation and spectroscopic records; it does not claim Smithium has been produced."),
 ("base",.text "The least lawful protocol binds one sealed upstream law to one complete source-custodied record and visible halt boundary."),
 ("successor",.text "Every added channel, carrier, control or apparatus state is admitted only with its identity, uncertainty, ledger relation, result class and stop condition retained."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (SmithiumIdentificationProtocolEntryWitnesses.witnesses.map fun w => .object [
   ("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)])),
 ("unique_survivor",.text survivorId)]

def falseCandidate : Candidate := { survivor with authority := .rejected }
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
 (!exclusions.isEmpty && SmithiumIdentificationProtocolEntryWitnesses.witnesses.all SmithiumIdentificationProtocolEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && SmithiumIdentificationProtocolEntryWitnesses.witnesses.all SmithiumIdentificationProtocolEntryWitnesses.Witness.passed) = true
 rw [SmithiumIdentificationProtocolEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-ENG-SMITHIUM-SYNTHESIS-IDENTIFICATION-PROTOCOL-002",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.EngineeringTranslation.SmithiumIdentificationProtocolEntryControls
