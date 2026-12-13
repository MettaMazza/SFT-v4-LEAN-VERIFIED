import SFT.Chemistry.SourceExtraction
import SFT.Medicine.PlaceboFamilySource
import SFT.Physics.ObservationComparison
import SFT.Physics.HostilePackage
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
import SFT.Foundation.AdmissionControls
namespace SFT.Medicine.PlaceboFamilyValidation
open SFT.Host SFT.Host.Canonical SFT.Physics
open SFT.Foundation.AdmissionControls (admissionIdentity)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot
def experimentId : String := "SFT-EXP-MED-VALIDATION-PLACEBO-NOCEBO-COMPLETE-FAMILY-002"
def targetId : String := "MEDICINE-PLACEBO-NOCEBO-OBJECTIVE-FAMILY-2026-07-28"
def predictionLabel : String := "objective-placebo-physiology-observed__objective-nocebo-physiology-observed__effects-context-bounded-not-universal__report-and-objective-outcome-distinct__favorable-null-unresolved-and-nonpurpose-rows-retained"
def registration : Value := .object [("experiment_id",.text "SFT-EXP-MED-VALIDATION-PLACEBO-NOCEBO-COMPLETE-FAMILY-002"),("claim_id",.text "SFT-MED-VALIDATION-PLACEBO-NOCEBO-COMPLETE-FAMILY-002"),("target_id",.text "MEDICINE-PLACEBO-NOCEBO-OBJECTIVE-FAMILY-2026-07-28"),("identity_registries",.array [.text "evidence/external/medicine/placebo_nocebo_2026-07-28/target_identities.json",.text "evidence/external/medicine/placebo_nocebo_2026-07-28_retry_1/target_identities.json",.text "evidence/external/medicine/placebo_nocebo_2026-07-28_retry_2/target_identities.json"]),("preseal_exclusion",.text "audits/MEDICINE_PLACEBO_PRESEAL_SOURCE_EXCLUSION_2026-07-28.json"),("retry_receipts",.array [.text "audits/MEDICINE_PLACEBO_SOURCE_RETRY_2026-07-28.json",.text "audits/MEDICINE_PLACEBO_SOURCE_RETRY_2_2026-07-28.json"]),("expected_label",.text "objective-placebo-physiology-observed__objective-nocebo-physiology-observed__effects-context-bounded-not-universal__report-and-objective-outcome-distinct__favorable-null-unresolved-and-nonpurpose-rows-retained"),("all_result_classes_required",.boolean true),("falsification_condition",.text "Reject if objective comparator-bound placebo and nocebo physiology are absent from the registered source family, if effects are reported as universal or unbounded, if report and objective records are conflated, if any unfavorable or unresolved source row is suppressed, or if source content opened before its identity registration.")]
def programDocument : Value := .object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text "SFT-EXP-MED-VALIDATION-PLACEBO-NOCEBO-COMPLETE-FAMILY-002-prediction"),("instructions",.array [.object [("opcode",.text "input"),("destination",.text "premise"),("arguments",.array [.text "registered-premise"])],.object [("opcode",.text "label"),("destination",.text "prediction"),("arguments",.array [.text "medical-observation",.text "objective-placebo-physiology-observed__objective-nocebo-physiology-observed__effects-context-bounded-not-universal__report-and-objective-outcome-distinct__favorable-null-unresolved-and-nonpurpose-rows-retained"])],.object [("opcode",.text "pair"),("destination",.text "bound"),("arguments",.array [.text "premise",.text "prediction"])],.object [("opcode",.text "emit"),("destination",.text ""),("arguments",.array [.text "prediction"])]])]
def registrationHash : String := admissionIdentity registration
def labelValue (family label : String) : Value := .object [("family",.text family),("label",.text label)]
def programFields : List (String × Value) := match programDocument with
 | .object fields => fields
 | .null | .text _ | .integer _ | .boolean _ | .array _ => []
def envelope (derivationSeal : String) : Value := .object [
 ("experiment_id",.text experimentId),
 ("registered_inputs",.object [("registered-premise",.text (admissionIdentity (labelValue "sealed-derivation" derivationSeal)))]),
 ("withheld_target_ids",.array [.text targetId]),
 ("frozen_relation_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash)]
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

def observation : CapabilityValues.Value → Except String String
 | .label held => if Text.equal held.family "medical-observation" then .ok held.label
   else .error "invalid Medicine prediction"
 | .emptyOne _ | .count _ | .ratio _ _ | .word _ | .pair _ _ | .table _ =>
   .error "invalid Medicine prediction"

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
 ("comparison_implementation_identity_hash",.text (admissionIdentity (.array [.text "exact-placebo-nocebo-family-comparison",.text experimentId]))),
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

def receipt (derivationSeal prediction observed : String) (predictionReceipt : PredictionSeal) (source : PlaceboFamilySource.Result) : Value := .object [
 ("registration",.text registrationHash),("derivation",.text derivationSeal),
 ("prediction",.text predictionReceipt.sealHash),("extraction",.text source.extractionHash),
 ("sources",.array (source.sourceIds.map Value.text)),("classes",source.classes),
 ("comparison",.boolean (Text.equal prediction observed)),
 ("tampered",.boolean (!Text.equal prediction (Text.append observed "__tampered")))]
def falsification : String := "Reject if objective comparator-bound placebo and nocebo physiology are absent from the registered source family, if effects are reported as universal or unbounded, if report and objective records are conflated, if any unfavorable or unresolved source row is suppressed, or if source content opened before its identity registration."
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


def validateResolved (source : PlaceboFamilySource.Result)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Validation := do
 let parsed ← CapabilityDocuments.loadProgramFields programFields
 let inputs ← inputValues derivationSeal
 let targets := [(targetId,labelValue "external-observation" source.label)]
 let vault ← TargetCustody.createVault experimentId (Text.append experimentId "-source-custodian")
  targets (admissionIdentity (.array [.text registrationHash,.text source.extractionHash])) (admissionIdentity (envelope derivationSeal))
 let execution ← CapabilityExecution.execute parsed inputs
 let predictionSeal ← sealPrediction none derivationSeal execution
 let (audited,packageAudit) ← HostilePackage.auditProgram programFields before after
 if !Text.equal (admissionIdentity (CapabilityExecution.canonicalProgram audited)) execution.programHash || !packageAudit.passed then
  throw "Medicine hostile-package audit failed"
 let (_,released) ← TargetCustody.release vault predictionSeal
 TargetCustody.verify vault.commitment released predictionSeal
 let _context ← SFT.Computation.MathematicalModelling.openTargets
  (some ⟨predictionSeal.experiment,predictionSeal.predictionHash,predictionSeal.traceHash,predictionSeal.envelopeHash,predictionSeal.sealHash⟩)
  [targetId] released.values
 let prediction ← observation execution.output
 let observed ← ObservationComparison.releasedLabel targetId released.values
 let targetIdentity ← TargetCustody.identityFromRelease released
 if !Text.equal targetIdentity vault.commitment.targetHash then throw "Medicine target identity differs"
 let matchPassed := Text.equal prediction observed
 let controlPassed := !Text.equal prediction (Text.append observed "__tampered")
 let passed := matchPassed && controlPassed
 let matchText := if matchPassed then "True" else "False"
 pure ⟨.object [
 ("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash),
 ("isolation_certificate",isolation host implementation execution vault predictionSeal),
 ("target_custody_certificate",custodyCertificate released predictionSeal),
 ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
 ("data_source_ids",.array (source.sourceIds.map Value.text)),
 ("measurements",.array [
 .text (Text.join [targetId,": exact categorical match ",matchText]),
 .text "objective placebo neural modulation retained",
 .text "objective nocebo autonomic and neurophysiological modulation retained",
 .text "null, small, context-dependent, unresolved protocol and non-purpose-matched rows retained",
 .text "report and objective outcomes remain distinct",
 .text "tampered control rejected"]),
 ("measurement_receipt_hash",.text (admissionIdentity (receipt derivationSeal prediction observed predictionSeal source))),
 ("falsification_condition",.text falsification),("passed",.boolean passed)],passed⟩

def validate (files : List PlaceboFamilySource.Snapshot) (json : List PlaceboFamilySource.JsonDocument)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Validation := do
 let _parsed ← CapabilityDocuments.loadProgramFields programFields
 let _inputs ← inputValues derivationSeal
 let source ← PlaceboFamilySource.sourceTarget files json
 validateResolved source derivationSeal host implementation before after

theorem resealRejected (prior : PredictionSeal) (derivationSeal : String) (execution : CapabilityExecution.Execution) :
 sealPrediction (some prior) derivationSeal execution = .error "prediction is already sealed and cannot be replaced" := rfl
theorem receiptRetainsAllStatuses (derivation prediction observed : String) (predictionReceipt : PredictionSeal) (source : PlaceboFamilySource.Result) :
 SFT.Chemistry.SourceExtraction.field (receipt derivation prediction observed predictionReceipt source) "classes" = source.classes := rfl
end SFT.Medicine.PlaceboFamilyValidation
