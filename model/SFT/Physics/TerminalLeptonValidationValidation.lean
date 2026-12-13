import SFT.Foundation.AdmissionControls
import SFT.Physics.LeptonComparison
import SFT.Physics.ObservationComparison
import SFT.Physics.TerminalLeptonValidationExperiment
import SFT.Physics.HostilePackage
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
namespace SFT.Physics.TerminalLeptonValidationValidation
open SFT.Host SFT.Host.Canonical TerminalLeptonValidationExperiment
open SFT.Foundation.AdmissionControls (admissionIdentity)
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot

def inputValues (derivationSeal : String) : Except String (List (String × CapabilityValues.Value)) := do
 let held ← CapabilityValues.heldLabel "sealed-derivation" derivationSeal
 .ok [("registered-premise",.label held)]

def sealPrediction (prior : Option PredictionSeal) (derivationSeal : String)
    (execution : CapabilityExecution.Execution) : Except String PredictionSeal :=
 match prior with
 | some _ => .error "prediction is already sealed and cannot be replaced"
 | none =>
   let env := admissionIdentity (envelope derivationSeal)
   let payload : Value := .object [("experiment_id",.text experimentId),
     ("prediction_hash",.text execution.outputHash),("trace_hash",.text execution.traceHash),("envelope_hash",.text env)]
   .ok ⟨experimentId,execution.outputHash,execution.traceHash,env,admissionIdentity payload⟩

def programFields : List (String × Value) := [
 ("schema",.text "sft-v3-fold-program/1"),("program_id",.text program.programId),
 ("instructions",.array (program.instructions.map CapabilityExecution.canonicalInstruction))]

def observation : CapabilityValues.Value → Except String String
 | .label held => if Text.equal held.family "physical-observation" then .ok held.label
   else .error "prediction emitted an invalid physical observation label"
 | .emptyOne _ | .count _ | .ratio _ _ | .word _ | .pair _ _ | .table _ =>
   .error "prediction emitted an invalid physical observation label"

def certificate (fields : List (String × Value)) : Value :=
 .object (fields ++ [("certificate_hash",.text (admissionIdentity (.object fields)))])

def isolation (host implementation : String) (execution : CapabilityExecution.Execution)
    (vault : TargetCustody.Vault) (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),
 ("executor_id",.text (Text.append experimentId "-prediction-executor")),
 ("host_platform",.text (if host.isEmpty then "registered-host" else host)),("python_implementation",.text implementation),
 ("interpreter_hash",.text (admissionIdentity (.text "sft-v3-capability-closed-fold-interpreter/1"))),
 ("program_hash",.text execution.programHash),("input_manifest_hash",.text execution.inputManifestHash),
 ("registered_target_identity_hash",.text vault.commitment.targetHash),
 ("comparison_implementation_identity_hash",.text (admissionIdentity (.array [.text "exact-held-label-equality",.text experimentId,.text falsification]))),
 ("prediction_seal_hash",.text prediction.sealHash),
 ("denied_capabilities",.array (["clock","dynamic_import","environment","filesystem_read","filesystem_write","foreign_function","network","subprocess"].map Value.text)),
 ("attempted_forbidden_operations",.array []),("target_material_present",.boolean false),
 ("comparison_code_present",.boolean false),("output_hash",.text execution.outputHash),
 ("trace_hash",.text execution.traceHash),("completed",.boolean true)]

def custodyCertificate (released : TargetCustody.Release) (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),("custodian_id",.text released.custodian),
 ("experiment_registration_hash",.text registrationHash),("registered_target_identity_hash",.text released.targetHash),
 ("prediction_seal_hash",.text prediction.sealHash),("target_release_manifest_hash",.text released.releaseHash),
 ("target_absent_until_prediction_seal",.boolean true),("released_after_prediction_seal",.boolean true)]

def receipt (derivationSeal prediction traceHash : String) (predictionSeal : PredictionSeal)
    (rows : List ObservationCarrier.Comparison) : Value := .object [
 ("experiment_registration_hash",.text registrationHash),("derivation_seal_hash",.text derivationSeal),
 ("prediction_seal_hash",.text predictionSeal.sealHash),("source_snapshot_hash",.text snapshotHash),
 ("comparisons",.array (rows.map ObservationComparison.comparisonValue)),("tampered_control",ObservationComparison.controlValue prediction),
 ("complete_trace_hash",.text traceHash)]

set_option genInjectivity false in
structure Validation where
 value : Value
 passed : Bool

theorem Validation.mk.inj {x0 x1 y0 y1} (h : Validation.mk x0 x1 = Validation.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Validation.mk.inj_iff {x0 x1 y0 y1} : Validation.mk x0 x1 = Validation.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Validation.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


-- Snapshot/file and platform fields are supplied by the source IO adapter.
-- The pipeline retains the exact original order of source checks and protocol operations.
def validate (bytes : ByteArray) (derivationSeal host implementation : String)
    (before after : Snapshot) : Except String Validation := do
 validateSpec
 checkSource bytes
 let parsed ← CapabilityDocuments.loadProgramFields programFields
 let inputs ← inputValues derivationSeal
 let vault ← TargetCustody.createVault experimentId (Text.append experimentId "-external-target-custodian")
   targets (admissionIdentity (.array [.text registrationHash,.text snapshotHash])) (admissionIdentity (envelope derivationSeal))
 let execution ← CapabilityExecution.execute parsed inputs
 let predictionSeal ← sealPrediction none derivationSeal execution
 let (audited,packageAudit) ← HostilePackage.auditProgram programFields before after
 if !Text.equal (admissionIdentity (CapabilityExecution.canonicalProgram audited)) execution.programHash || !packageAudit.passed then
   .error "prediction program identity differs after hostile-package audit"
 else do
   let (_,released) ← TargetCustody.release vault predictionSeal
   TargetCustody.verify vault.commitment released predictionSeal
   let _context ← SFT.Computation.MathematicalModelling.openTargets
     (some ⟨predictionSeal.experiment,predictionSeal.predictionHash,predictionSeal.traceHash,predictionSeal.envelopeHash,predictionSeal.sealHash⟩)
     (targetRows.map ObservationCarrier.ExternalTargetRow.targetId) released.values
   let prediction ← observation execution.output
   let rows ← ObservationComparison.compareRows prediction released.values targetRows
   let targetId ← TargetCustody.identityFromRelease released
   if !Text.equal targetId vault.commitment.targetHash then
     .error "released target identity differs from its commitment"
   else
     let passed := ObservationComparison.accepted prediction rows
     .ok ⟨.object [
       ("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash),
       ("isolation_certificate",isolation host implementation execution vault predictionSeal),
       ("target_custody_certificate",custodyCertificate released predictionSeal),
       ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),
       ("all_rows_preserved",.boolean true),("data_source_ids",.array ((ObservationComparison.sourceIds rows).map Value.text)),
       ("measurements",.array ((rows.map (fun row => Value.text (ObservationComparison.message row))) ++ [.text "deliberately tampered unfavorable control rejected"])),
       ("measurement_receipt_hash",.text (admissionIdentity (receipt derivationSeal prediction execution.traceHash predictionSeal rows))),
       ("falsification_condition",.text falsification),("passed",.boolean passed)],passed⟩

theorem resealRejected (old : PredictionSeal) (derivationSeal : String) (execution : CapabilityExecution.Execution) :
    sealPrediction (some old) derivationSeal execution = .error "prediction is already sealed and cannot be replaced" := rfl
def requireAgreement (numeric : LeptonComparison.Record) (validation : Validation) : Except String Validation :=
 if numeric.allRowsPassed == validation.passed then .ok validation
 else .error "ValueError: terminal validation numeric interval result differs from sealed label comparison"

def validateExternalWithin (rows : List (List Char)) (electronFuel tauFuel : Nat)
 (bytes : ByteArray) (derivationSeal host implementation : String)
 (before after : Snapshot) : Except String (Option Validation) := do
 let record ← LeptonComparison.comparisonRowsWithin rows electronFuel tauFuel
 match record with
 | none => .ok none
 | some numeric => do
   let validation ← validate bytes derivationSeal host implementation before after
   let result ← requireAgreement numeric validation
   pure (some result)

theorem numericLabelAgreement (v : Validation) (passed : v.passed=true) :
 requireAgreement LeptonComparison.terminalRecord v=.ok v := by
 unfold requireAgreement
 rw [LeptonComparison.bothRowsPassed,passed]
 rfl

theorem numericLabelDisagreement (v : Validation) (failed : v.passed=false) :
 requireAgreement LeptonComparison.terminalRecord v=
 .error "ValueError: terminal validation numeric interval result differs from sealed label comparison" := by
 unfold requireAgreement
 rw [LeptonComparison.bothRowsPassed,failed]
 rfl

theorem originalTerminalConnection (bytes : ByteArray) (derivationSeal host implementation : String)
 (before after : Snapshot) (v : Validation)
 (validated : validate bytes derivationSeal host implementation before after=.ok v)
 (passed : v.passed=true) :
 validateExternalWithin LeptonSource.snapshotRows 27 15 bytes derivationSeal host implementation before after=.ok (some v) := by
 unfold validateExternalWithin
 rw [LeptonComparison.nativeComparison]
 dsimp only [Bind.bind,Except.bind]
 rw [validated]
 dsimp only [Bind.bind,Except.bind]
 rw [numericLabelAgreement v passed]
 rfl
end SFT.Physics.TerminalLeptonValidationValidation
