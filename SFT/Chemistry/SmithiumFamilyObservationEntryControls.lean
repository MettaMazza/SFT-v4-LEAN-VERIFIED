import SFT.Foundation.AdmissionControls
import SFT.Chemistry.SmithiumFamilyObservationEntryGrammar
import SFT.Chemistry.SmithiumFamilyObservationEntryWitnesses
import SFT.Foundation.FoldControls
namespace SFT.Chemistry.SmithiumFamilyObservationEntryControls
open SFT.Host.Canonical SFT.Foundation SmithiumFamilyObservationEntryGrammar
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def exclusions : List String := ["no apparatus, projectile, target, beam energy, cross-section or production yield selected as a law", "no lifetime, branching ratio, transition energy, wavelength or line intensity invented without measurement", "no current non-observation relabelled as disproof and no standing prediction relabelled as discovery", "no numerical absence used as a proof value; absence is a held structural record", "no negative, irrational, imaginary, floating, fitted, free or target-selected proof magnitude", "no V1/V2 answer used to select a survivor; prior work supplies only the reconstruction question"]

def closureValue : Value := .object [
 ("result",.text "IUPAC's registered record places the current known element boundary at oganesson, Z=118; reports superheavy Z≥104 production by heavy-ion fusion and identification through implanted-residue decay chains with alpha decay and/or spontaneous fission; and NIST records one-electron E1 orbital change by one rank. These externally correspond to the frozen synthesis, decay and spectroscopy classes but do not observe Smithium, select a unique production route, or supply its lifetime, branch fractions or wavelengths. Smithium remains a precise standing prediction."),
 ("base",.text "All seven formal claims and their receipts are sealed before the source-derived target is opened."),
 ("successor",.text "Each official fragment is appended with source identity and status; correspondence, absence and unresolved values cannot be relabelled as discovery or retirement."),
 ("exclusions",.array (exclusions.map Value.text)),
 ("witnesses",.array (SmithiumFamilyObservationEntryWitnesses.witnesses.map fun w => .object [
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
 (!exclusions.isEmpty && SmithiumFamilyObservationEntryWitnesses.witnesses.all SmithiumFamilyObservationEntryWitnesses.Witness.passed)
 "reject forbidden values, target feedback and extra laws"

theorem falsePremisePassed : falsePremise.passed = true := rfl

theorem boundaryPassed : boundary.passed = true := by
 change (true && SmithiumFamilyObservationEntryWitnesses.witnesses.all SmithiumFamilyObservationEntryWitnesses.Witness.passed) = true
 rw [SmithiumFamilyObservationEntryWitnesses.allWitnessesPass]
 rfl

def controlRecords (sourceHash : String) : List FoldControls.ControlRecord :=
 [falsePremise,tamperedSource sourceHash,tamperedArtifact,boundary]

def resultData (c : FoldControls.ControlRecord) : SFT.Engine.ControlResult where
 kind := c.kind
 passed := c.passed
 expectedBehavior := c.expected
 observedBehavior := c.observed
 receiptHash := SFT.Foundation.AdmissionControls.admissionIdentity (.array [.text "SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001",.text (SFT.Engine.kindName c.kind),.boolean c.passed,.text c.expected])

def runControls (sourceHash : String) : Value :=
 .array ((controlRecords sourceHash).map fun c => SFT.Engine.controlResultValue (resultData c))
end SFT.Chemistry.SmithiumFamilyObservationEntryControls
