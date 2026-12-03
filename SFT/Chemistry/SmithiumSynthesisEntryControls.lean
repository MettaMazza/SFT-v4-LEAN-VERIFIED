import SFT.Foundation.AdmissionControls
import SFT.Chemistry.SmithiumSynthesisEntryGrammar
import SFT.Chemistry.SmithiumSynthesisEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Chemistry.SmithiumSynthesisEntryControls
open SFT.Host.Canonical SFT.Foundation SmithiumSynthesisEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no apparatus, projectile, target, beam energy, cross-section or production yield selected as a law", "no lifetime, branching ratio, transition energy, wavelength or line intensity invented without measurement", "no current non-observation relabelled as disproof and no standing prediction relabelled as discovery", "no numerical absence used as a proof value; absence is a held structural record", "no negative, irrational, imaginary, floating, fitted, free or target-selected proof magnitude", "no V1/V2 answer used to select a survivor; prior work supplies only the reconstruction question"]

def closureValue : Value := .object [
 ("result",.text "The complete conservation grammar contains exactly 22,875 labelled positive two-body entrance partitions. Every row sums to Z=126, N=184 and A=310. No partition is promoted to a feasible reaction, unique synthesis route, beam energy, cross-section or yield without additional sealed law and measurement."),
 ("base",.text "The least positive first fragment leaves positive complements 125 and 183."),
 ("successor",.text "Successor movement of either first-fragment coordinate reduces only its held complement by the same positive count, preserving both totals until the positive boundary."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (SmithiumSynthesisEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && SmithiumSynthesisEntryWitnesses.witnesses.all SmithiumSynthesisEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && SmithiumSynthesisEntryWitnesses.witnesses.all SmithiumSynthesisEntryWitnesses.Witness.passed) = true
 rw [SmithiumSynthesisEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-SMITHIUM-SYNTHESIS-CONSERVATION-001",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Chemistry.SmithiumSynthesisEntryControls
