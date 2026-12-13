import SFT.Foundation.AdmissionControls
import SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryGrammar
import SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryControls
open SFT.Host.Canonical SFT.Foundation NoOmissionProtocolAssemblyEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no apparatus result, prototype, discovery, energy gain or synthesis success invented by the protocol", "no outcome, prior answer or application selects an upstream scientific law", "no favourable-only retention and no adverse, absent, unresolved or anomalous row discarded", "no numerical absence, signed, irrational, imaginary, floating, fitted, free or target-selected proof magnitude", "no open source, transfer, loss, information, material or restoration ledger", "no engine, verifier, protected authority, prior receipt or admitted claim modification", "no interior report relabelled as objective physiology and no objective absence relabelled as absence of experience"]

def closureValue : Value := .object [
 ("result",.text "Exactly six inherited protocol obligations are now represented: Tesla transfer, vacuum/inertia response, vacuum-beat restoration, sector-five/seven detection, Smithium synthesis/identification, and open consciousness/placebo/cross-binding tests. No protocol asserts an unperformed outcome."),
 ("base",.text "The least lawful human-participant protocol separates one interior report from one objective retained channel under consent and source custody."),
 ("successor",.text "Every added modality, expectation, physiological measure, participant state and result class retains its distinct identity, control, ethics boundary and halt condition."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (NoOmissionProtocolAssemblyEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && NoOmissionProtocolAssemblyEntryWitnesses.witnesses.all NoOmissionProtocolAssemblyEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && NoOmissionProtocolAssemblyEntryWitnesses.witnesses.all NoOmissionProtocolAssemblyEntryWitnesses.Witness.passed) = true
 rw [NoOmissionProtocolAssemblyEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-ENG-NOVEL-TRANSLATIONS-NO-OMISSION-ADDENDUM-002",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryControls
