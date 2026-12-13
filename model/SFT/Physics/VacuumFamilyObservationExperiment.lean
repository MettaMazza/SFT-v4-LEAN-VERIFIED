import SFT.Foundation.AdmissionControls
import SFT.Host.SHA256Chunks
import SFT.Physics.ObservationPrediction
import SFT.Physics.VacuumFamilyObservationEvidence
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
namespace SFT.Physics.VacuumFamilyObservationExperiment
open SFT.Host SFT.Host.Canonical
open SFT.Foundation.AdmissionControls (admissionIdentity)
def labelValue (family label : String) : Value := .object [("family",.text family),("label",.text label)]
def nonblank := CapabilityValues.nonblank

abbrev TargetRow := ObservationCarrier.ExternalTargetRow
def claimId : String := "SFT-PHYS-VALIDATION-VACUUM-INERTIA-DRIVE-FAMILY-087"
def experimentId : String := "SFT-EXP-PHYS-VACUUM-INERTIA-DRIVE-FAMILY-087"
def expectedLabel : String := "complete-vacuum-inertia-drive-record__official-mechanism-described__no-public-prototype-measurement-in-record__nonempty-vacuum-and-casimir-response-measured__ordinary-unity-constrained__pump-and-restoration-ledger-retained"
def frozenRelation : String := "The complete official record supports the external correspondence of the sealed structural family: a driven local-vacuum/inertia mechanism is explicitly described; nonempty vacuum response and boundary-dependent vacuum interaction are measured; and ordinary inertial/gravitational unity is constrained. It simultaneously forces the apparatus boundary: the captured Navy records call the device a theoretical concept, state that no prototype yet existed and propose later experiment; CNES does not test driven inertia; NIST retains coherent pump energy and forbids removal of real work from ground fluctuations. Therefore the exact structural channel, positive finite-depth bound and complete ledger remain admitted, while a useful device magnitude, completed public inertial-mass-reduction measurement and source-free cyclic gain are not claimed by this comparison."
def sourcePath : String := "experiments/external_sources/physics/snapshots/vacuum-inertia-drive-family-source-record-2026-07-28.json"
def snapshotHash : String := "sha256:015d584d013c1bb3daaff227cc547515d0a3c1c8f51d7488fb1c33c567f4c59b"
def falsification : String := "Reject if any formal receipt, preregistration, source artifact or row changes; if the official mechanism description, no-prototype/proposed-experiment status, measured nonempty vacuum response, Casimir interaction, ordinary unity constraint or pump/restoration boundary is omitted; if patent status is relabelled as measurement; if lack of public device data is relabelled as formal falsification; or if observation alters a formal survivor."
def program := ObservationPrediction.predictionProgram experimentId expectedLabel
def programValue : Value := CapabilityExecution.canonicalProgram program
def programDocument : Value := .object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text program.programId),("instructions",.array (program.instructions.map CapabilityExecution.canonicalInstruction))]
def targetRows : List TargetRow := [⟨"PATENT-MECHANISM-AND-APPARATUS-CLAIM","NAVAIR-PAX205-INERTIAL-MASS-REDUCTION-DEVICE","Official Navy concept mechanism with explicit theoretical/no-prototype development boundary","complete-vacuum-inertia-drive-record__official-mechanism-described__no-public-prototype-measurement-in-record__nonempty-vacuum-and-casimir-response-measured__ordinary-unity-constrained__pump-and-restoration-ledger-retained"⟩,⟨"PUBLIC-DEMONSTRATOR-AND-TEST-STATUS","NAVAIR-PAX205-PATENT-PROSECUTION-RECORD","Official prosecution and concept record retaining proposed-experiment rather than completed-effect status","complete-vacuum-inertia-drive-record__official-mechanism-described__no-public-prototype-measurement-in-record__nonempty-vacuum-and-casimir-response-measured__ordinary-unity-constrained__pump-and-restoration-ledger-retained"⟩,⟨"NONEMPTY-VACUUM-AND-PUMP-BOUNDARY","NIST-ZERO-POINT-FLUCTUATIONS-2015","Measured ground-state response with coherent-pump and no-real-ground-work boundaries","complete-vacuum-inertia-drive-record__official-mechanism-described__no-public-prototype-measurement-in-record__nonempty-vacuum-and-casimir-response-measured__ordinary-unity-constrained__pump-and-restoration-ledger-retained"⟩,⟨"BOUNDARY-DEPENDENT-VACUUM-INTERACTION","NIST-CASIMIR-VACUUM-FORCES-2013","Measured and calculated Casimir interaction at held boundaries","complete-vacuum-inertia-drive-record__official-mechanism-described__no-public-prototype-measurement-in-record__nonempty-vacuum-and-casimir-response-measured__ordinary-unity-constrained__pump-and-restoration-ledger-retained"⟩,⟨"INERTIAL-GRAVITATIONAL-UNITY-AND-SCOPE-CONTROL","CNES-MICROSCOPE-FINAL-2022","Precision ordinary unity comparison that does not drive local vacuum or inertia","complete-vacuum-inertia-drive-record__official-mechanism-described__no-public-prototype-measurement-in-record__nonempty-vacuum-and-casimir-response-measured__ordinary-unity-constrained__pump-and-restoration-ledger-retained"⟩]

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

def specDependencies : List String := ["SFT-PHYS-VACUUM-LOCAL-RESONANT-DRIVE-083", "SFT-PHYS-VACUUM-INERTIA-COVARIATION-084", "SFT-PHYS-VACUUM-INERTIA-POSITIVE-FLOOR-085", "SFT-PHYS-VACUUM-INERTIA-COMPLETE-LEDGER-086", "SFT-FOUNDATION-MEASURED-VALUE-BOUNDARY-001", "SFT-PHYS-MEAS-TARGET-CUSTODY-001", "SFT-PHYS-MEAS-UNCERTAINTY-001", "SFT-MATH-EXACT-ARITHMETIC-001"]
def specDimensions : List (String × List Bool) := [("carrier",[false,true]),("relation",[false,true]),("provenance",[false,true]),("prediction",[false,true]),("record",[false,true]),("rows",[false,true]),("generality",[false,true]),("extension",[false,true])]

def uniqueNames : List String → Bool
 | [] => true
 | head::tail => !(tail.any (Text.equal head)) && uniqueNames tail

def specWitnesses : Except String Bool := .ok (VacuumFamilyObservationWitnesses.witnesses.all VacuumFamilyObservationWitnesses.Witness.passed)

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

theorem specWitnessesPassed : specWitnesses = .ok true := congrArg (fun value : Bool => (Except.ok value : Except String Bool)) VacuumFamilyObservationWitnesses.allWitnessesPass

theorem registeredSpecValid : validateSpec = .ok () := by
 unfold validateSpec
 rewrite [specWitnessesPassed]
 rfl
#print axioms registeredSpecValid

theorem sourceMatchesOriginal (bytes : ByteArray) :
 sourceMatches bytes = Text.equal (Text.append "sha256:" (SHA256.digest bytes)) snapshotHash := by
 unfold sourceMatches
 rw [SHA256Chunks.digestPreserved]

end SFT.Physics.VacuumFamilyObservationExperiment
