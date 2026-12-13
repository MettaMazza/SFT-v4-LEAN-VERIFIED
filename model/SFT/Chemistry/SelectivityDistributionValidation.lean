import SFT.Chemistry.SelectivityDistributionAnalysis
import SFT.Chemistry.SelectivityDistributionExperiment
import SFT.Physics.HostilePackage
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
namespace SFT.Chemistry.SelectivityDistributionValidation
open SFT.Host SFT.Host.Canonical SFT.Physics SelectivityDistributionExperiment
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot
def inputValues (derivationSeal : String) : Except String (List (String × CapabilityValues.Value)) := do
 let held ← CapabilityValues.heldLabel "sealed-derivation" derivationSeal
 .ok [("registered-premise",.label held)]

def sealPrediction (prior : Option PredictionSeal) (registrationHash derivationSeal : String)
    (execution : CapabilityExecution.Execution) : Except String PredictionSeal :=
 match prior with
 | some _ => .error "prediction is already sealed and cannot be replaced"
 | none =>
   let env := identity (envelope registrationHash derivationSeal)
   let payload : Value := .object [("experiment_id",.text experimentId),
     ("prediction_hash",.text execution.outputHash),("trace_hash",.text execution.traceHash),("envelope_hash",.text env)]
   .ok ⟨experimentId,execution.outputHash,execution.traceHash,env,identity payload⟩

def certificate (fields : List (String × Value)) : Value :=
 .object (fields ++ [("certificate_hash",.text (identity (.object fields)))])

def isolation (host implementation : String) (execution : CapabilityExecution.Execution)
    (vault : TargetCustody.Vault) (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),
 ("executor_id",.text (Text.append experimentId "-prediction-executor")),
 ("host_platform",.text (if host.isEmpty then "host" else host)),("python_implementation",.text implementation),
 ("interpreter_hash",.text (identity (.text "sft-v3-capability-closed-fold-interpreter/1"))),
 ("program_hash",.text execution.programHash),("input_manifest_hash",.text execution.inputManifestHash),
 ("registered_target_identity_hash",.text vault.commitment.targetHash),
 ("comparison_implementation_identity_hash",.text (identity (.array [.text "exact-org-014-complete-distribution/1",.text falsification]))),
 ("prediction_seal_hash",.text prediction.sealHash),
 ("denied_capabilities",.array (["clock","dynamic_import","environment","filesystem_read","filesystem_write","foreign_function","network","subprocess"].map Value.text)),
 ("attempted_forbidden_operations",.array []),("target_material_present",.boolean false),
 ("comparison_code_present",.boolean false),("output_hash",.text execution.outputHash),
 ("trace_hash",.text execution.traceHash),("completed",.boolean true)]

def custodyCertificate (registrationHash : String) (released : TargetCustody.Release) (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),("custodian_id",.text released.custodian),
 ("experiment_registration_hash",.text registrationHash),("registered_target_identity_hash",.text released.targetHash),
 ("prediction_seal_hash",.text prediction.sealHash),("target_release_manifest_hash",.text released.releaseHash),
 ("target_absent_until_prediction_seal",.boolean true),("released_after_prediction_seal",.boolean true)]

open JointCorrelationTargets (field text)
open ConformerPrediction (get equal)
def stringField (row : Value) (key : String) : Except String String := field row key >>= text
def messages (analysis : Value) : Except String (List String) := do
 let hash ← stringField analysis "complete_result_vector_sha256"
 return ["all 130 preregistered ORD reaction rows and 130 outcomes retained in source order",
 "all 152 products, 302 product identifiers and 195 product measurements retained",
 "all 19 multi-product rows retained and no major-product filter applied",
 "all amount absences and 147 positive external numeric inscriptions retained; no observed signed-zero or negative inscription hidden",
 Text.append "complete result vector " hash]
set_option genInjectivity false in
structure Input where
 files : List AdditionAnalysis.FileReceipt
 analysis : SelectivityDistributionObservation.Value
 rows : List SelectivityDistributionObservation.ReactionRow
 chemo : String
 regio : String
 stereo : String
 fuel : Nat

theorem Input.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Input.mk x0 x1 x2 x3 x4 x5 x6 = Input.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Input.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Input.mk x0 x1 x2 x3 x4 x5 x6 = Input.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Input.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

-- The pinned summary has integer counts; nonintegral measurement records remain in observations.
def summaryValue : Nat → SelectivityDistributionObservation.Value → Except String Value
 | 0,_ => .error "summary nesting exceeds input byte count"
 | fuel+1,v => match v with
  | .text s => .ok (.text s)
  | .boolean b => .ok (.boolean b)
  | .number _ n d => if d == 1 then .ok (.integer n) else .error "nonintegral summary count"
  | .null => .ok .null
  | .array xs => do return .array (← xs.mapM (summaryValue fuel))
  | .object xs => do return .object (← xs.mapM fun (k,v) => do return (k,← summaryValue fuel v))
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

def validate (input : Input) (derivationSeal host implementation : String)
 (before after : Snapshot) : Except String Validation := do
 SelectivityDistributionSource.authority ⟨input.files,.null⟩
 validateSpec
 let rows := SelectivityDistributionObservation.reconstructRows input.rows
 let (observedAnalysis,checks) ← SelectivityDistributionAnalysis.exactAnalysis input.fuel input.analysis rows input.chemo input.regio input.stereo
 let analysis ← summaryValue input.fuel observedAnalysis
 let registrationHash := identity registration
 let parsed ← CapabilityDocuments.loadProgramFields programFields
 let inputs ← inputValues derivationSeal
 let targets ← checks.mapM fun (target,passed) => do
  let held ← CapabilityValues.heldLabel "external-observation" (if passed then expectedLabel else "adverse-mismatch")
  return (target,CapabilityValues.canonical (.label held))
 let vectorHash ← stringField analysis "complete_result_vector_sha256"
 let vault ← TargetCustody.createVault experimentId (Text.append experimentId "-external-target-custodian")
  targets (identity (.array [.text registrationHash,.text vectorHash]))
  (identity (envelope registrationHash derivationSeal))
 let execution ← CapabilityExecution.execute parsed inputs
 let predictionSeal ← sealPrediction none registrationHash derivationSeal execution
 let (audited,audit) ← HostilePackage.auditProgram programFields before after
 if !Text.equal (identity (CapabilityExecution.canonicalProgram audited)) execution.programHash || !audit.passed then
  throw "ORG-014 prediction package changed"
 let (_,released) ← TargetCustody.release vault predictionSeal
 TargetCustody.verify vault.commitment released predictionSeal
 let _context ← SFT.Computation.MathematicalModelling.openTargets
  (some ⟨predictionSeal.experiment,predictionSeal.predictionHash,predictionSeal.traceHash,predictionSeal.envelopeHash,predictionSeal.sealHash⟩)
  targetIds released.values
 let prediction ← match execution.output with
  | .label p => pure p
  | .emptyOne _ | .count _ | .ratio _ _ | .word _ | .pair _ _ | .table _ => throw "ORG-014 prediction output is invalid"
 let comparisons ← checks.mapM fun (target,_) => do
  let observed ← match released.values.find? (fun p => Text.equal p.1 target) with
   | none => throw (Text.join ["'",target,"'"])
   | some p => stringField p.2 "label"
  return Canonical.Value.object [("target_id",.text target),("predicted",.text prediction.label),("observed",.text observed),
   ("passed",.boolean (Text.equal prediction.label observed))]
 let products := SelectivityDistributionObservation.array (SelectivityDistributionObservation.get input.analysis "reaction_rows_in_preregistered_order")
 let omissionRejected := match SelectivityDistributionAnalysis.exactAnalysis input.fuel input.analysis rows input.chemo input.regio input.stereo (some (products.take (products.length-1))) with
  | .error _ => true
  | .ok _ => false
 let passed := comparisons.all (fun row => equal (get row "passed") (.boolean true)) && omissionRejected
 let targetIdentity ← TargetCustody.identityFromRelease released
 if !Text.equal targetIdentity vault.commitment.targetHash then throw "ORG-014 target release changed"
 let payload : Value := .object [("registration",.text registrationHash),("sealed",.text derivationSeal),
  ("prediction",.text predictionSeal.sealHash),("analysis",analysis),
  ("comparisons",.array comparisons),("omission_rejected",.boolean omissionRejected),
  ("trace",.text execution.traceHash)]
 let measurements ← messages analysis
 return ⟨.object [("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash),
  ("isolation_certificate",isolation host implementation execution vault predictionSeal),
  ("target_custody_certificate",custodyCertificate registrationHash released predictionSeal),
  ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
  ("data_source_ids",.array (sourceIds.map Value.text)),("measurements",.array (measurements.map Value.text)),
  ("measurement_receipt_hash",.text (identity payload)),("falsification_condition",.text falsification),("passed",.boolean passed)],passed⟩
end SFT.Chemistry.SelectivityDistributionValidation
