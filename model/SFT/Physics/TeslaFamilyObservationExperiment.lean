import SFT.Foundation.AdmissionControls
import SFT.Host.SHA256Chunks
import SFT.Physics.ObservationPrediction
import SFT.Physics.TeslaFamilyObservationEvidence
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
namespace SFT.Physics.TeslaFamilyObservationExperiment
open SFT.Host SFT.Host.Canonical
open SFT.Foundation.AdmissionControls (admissionIdentity)
def labelValue (family label : String) : Value := .object [("family",.text family),("label",.text label)]
def nonblank := CapabilityValues.nonblank

abbrev TargetRow := ObservationCarrier.ExternalTargetRow
def claimId : String := "SFT-PHYS-VALIDATION-TESLA-RESONANCE-FAMILY-082"
def experimentId : String := "SFT-EXP-PHYS-TESLA-RESONANCE-FAMILY-082"
def expectedLabel : String := "complete-measured-resonance-family__bounded-and-odd-quarter-modes__one-longitudinal-two-transverse__resonant-transfer-with-loss__earth-cavity-without-source-free-power"
def frozenRelation : String := "The complete captured record supports bounded discrete recurrence, measured quarter-wave third and other odd harmonics, one longitudinal plus two transverse rank-three roles, and resonant connected-endpoint transfer with cavity storage. It simultaneously forces the empirical boundary: material mode speeds differ; transfer has decay, loss and fidelity limits; the Earth spherical-cavity sequence is not the quarter-wave odd sequence; and no captured experiment demonstrates source-free or unlimited power extraction."
def sourcePath : String := "experiments/external_sources/physics/snapshots/tesla-resonance-family-source-record-2026-07-28.json"
def snapshotHash : String := "sha256:31c3f9a9332c91994b73504e6061a5de3bc712a45b8ec6bd2f1d48504af2bdf5"
def falsification : String := "Reject if any formal receipt, preregistration, source artifact or row changes; if quarter-wave odd response, the complete orientation inventory, resonant transfer/storage, or Earth-cavity detection is absent; if any loss, speed distinction, non-odd Earth sequence, speculative-power status or delivery mismatch is concealed; or if observation is allowed to alter a formal survivor."
def program := ObservationPrediction.predictionProgram experimentId expectedLabel
def programValue : Value := CapabilityExecution.canonicalProgram program
def programDocument : Value := .object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text program.programId),("instructions",.array (program.instructions.map CapabilityExecution.canonicalInstruction))]
def targetRows : List TargetRow := [⟨"QUARTER-WAVE-ODD-HARMONIC-STRUCTURE","NIST-JRES-QUARTER-WAVE-1935","Measured quarter-wave third and other odd-harmonic response with nonideal line-length and gain boundaries","complete-measured-resonance-family__bounded-and-odd-quarter-modes__one-longitudinal-two-transverse__resonant-transfer-with-loss__earth-cavity-without-source-free-power"⟩,⟨"LONGITUDINAL-AND-TWO-TRANSVERSE-MODES","NIST-SRDATA-DIAMOND-MODES-Z00435","Evaluated round-trip ultrasonic record with one longitudinal and two transverse 111-direction rows","complete-measured-resonance-family__bounded-and-odd-quarter-modes__one-longitudinal-two-transverse__resonant-transfer-with-loss__earth-cavity-without-source-free-power"⟩,⟨"RESONANT-CAVITY-TRANSFER-AND-STORAGE","NIST-COHERENT-RESONANT-TRANSFER-2007","Measured resonant state transfer, storage, retrieval, decay and fidelity record","complete-measured-resonance-family__bounded-and-odd-quarter-modes__one-longitudinal-two-transverse__resonant-transfer-with-loss__earth-cavity-without-source-free-power"⟩,⟨"EARTH-CAVITY-MODES-AND-POWER-BOUNDARY","NASA-EARTH-IONOSPHERE-RESONANCE-2003","Measured Earth-ionosphere cavity modes plus explicit proposed-application versus measurement boundary","complete-measured-resonance-family__bounded-and-odd-quarter-modes__one-longitudinal-two-transverse__resonant-transfer-with-loss__earth-cavity-without-source-free-power"⟩,⟨"EARTH-CAVITY-SATELLITE-DETECTION","NASA-SCHUMANN-OBSERVATION-2011","NASA satellite detection record with retained legacy-locator media-type mismatch","complete-measured-resonance-family__bounded-and-odd-quarter-modes__one-longitudinal-two-transverse__resonant-transfer-with-loss__earth-cavity-without-source-free-power"⟩]

def registration : Value := .object [
 ("experiment_id",.text experimentId),("claim_id",.text claimId),
 ("frozen_relation",.text frozenRelation),("source_snapshot_path",.text sourcePath),
 ("source_snapshot_hash",.text snapshotHash),
 ("target_ids",.array (targetRows.map fun row => .text row.targetId)),
 ("target_locators",.array (targetRows.map fun row => .array [.text row.targetId,.text row.sourceId,.text row.sourceLocator])),
 ("prediction_program",programDocument),("expected_observation_label",.text expectedLabel),
 ("falsification_condition",.text falsification),("all_rows_required",.boolean true),
 ("target_inaccessible_before_seal",.boolean true)]

def registrationHash : String := admissionIdentity registration

def sourceMatches (bytes : ByteArray) : Bool :=
 Text.equal (Text.append "sha256:" (SHA256Chunks.digest bytes)) snapshotHash

def checkSource (bytes : ByteArray) : Except String Unit :=
 if sourceMatches bytes then .ok () else .error "ValueError: external measurement snapshot differs from registration"

def envelope (derivationSeal : String) : Value := .object [
 ("experiment_id",.text experimentId),
 ("registered_inputs",.object [("registered-premise",.text (admissionIdentity (labelValue "sealed-derivation" derivationSeal)))]),
 ("withheld_target_ids",.array (targetRows.map fun row => .text row.targetId)),
 ("frozen_relation_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash)]

def targets : List (String × Value) := targetRows.map fun row =>
 (row.targetId,labelValue "external-observation" row.observedLabel)

def targetsValue : Value := .object targets

theorem completeTargetCount : targetRows.length = 5 := rfl

theorem completeTargetLabels : targetRows.map ObservationCarrier.ExternalTargetRow.observedLabel = [expectedLabel,expectedLabel,expectedLabel,expectedLabel,expectedLabel] := rfl

theorem changedSourceRejected (bytes : ByteArray) (changed : sourceMatches bytes = false) :
 checkSource bytes = .error "ValueError: external measurement snapshot differs from registration" := by
 unfold checkSource
 rw [changed]
 rfl

def specDependencies : List String := ["SFT-PHYS-TESLA-BOUNDED-CAVITY-078", "SFT-PHYS-TESLA-ODD-QUARTER-WAVE-079", "SFT-PHYS-TESLA-LONGITUDINAL-TRANSVERSE-080", "SFT-PHYS-TESLA-RESONANT-TRANSFER-081", "SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001", "SFT-PHYS-MEAS-TARGET-CUSTODY-001", "SFT-PHYS-MEAS-UNCERTAINTY-001", "SFT-MATH-EXACT-ARITHMETIC-001"]
def specDimensions : List (String × List Bool) := [("carrier",[false,true]),("relation",[false,true]),("provenance",[false,true]),("prediction",[false,true]),("record",[false,true]),("rows",[false,true]),("generality",[false,true]),("extension",[false,true])]

def uniqueNames : List String → Bool
 | [] => true
 | head::tail => !(tail.any (Text.equal head)) && uniqueNames tail

def specWitnesses : Except String Bool := .ok (TeslaFamilyObservationWitnesses.witnesses.all TeslaFamilyObservationWitnesses.Witness.passed)

def validateSpec : Except String Unit := do
 if !(Text.chars "SFT-PHYS-").isPrefixOf (Text.chars claimId) ||
    !(Text.chars "SFT-EXP-PHYS-").isPrefixOf (Text.chars experimentId) then
   .error "ValueError: empirical Physics identity is invalid"
 else if specDependencies.isEmpty || specDimensions.length != 8 || targetRows.isEmpty then
   .error "ValueError: empirical Physics law lacks dependencies, eight dimensions or targets"
 else if !uniqueNames (specDimensions.map Prod.fst) then
   .error "ValueError: empirical Physics law contains duplicate dimensions"
 else if !(specDimensions.all (fun d => d.2.length == 2)) then
   .error "ValueError: each empirical dimension must exhaust two registered forms"
 else if !(specDimensions.all (fun d => (d.2.filter id).length == 1)) then
   .error "ValueError: dimension requires one preserving form"
 else if !nonblank expectedLabel || !nonblank falsification then
   .error "ValueError: empirical prediction or falsification condition is missing"
 else if !uniqueNames (targetRows.map ObservationCarrier.ExternalTargetRow.targetId) then
   .error "ValueError: empirical target identities are duplicated"
 else
   let witnesses ← specWitnesses
   if witnesses then .ok () else .error "ValueError: empirical Physics operational witness failed"

theorem specWitnessesPassed : specWitnesses = .ok true := congrArg (fun value : Bool => (Except.ok value : Except String Bool)) TeslaFamilyObservationWitnesses.allWitnessesPass

theorem registeredSpecValid : validateSpec = .ok () := by
 unfold validateSpec
 rewrite [specWitnessesPassed]
 rfl
#print axioms registeredSpecValid

theorem sourceMatchesOriginal (bytes : ByteArray) :
 sourceMatches bytes = Text.equal (Text.append "sha256:" (SHA256.digest bytes)) snapshotHash := by
 unfold sourceMatches
 rw [SHA256Chunks.digestPreserved]

end SFT.Physics.TeslaFamilyObservationExperiment
