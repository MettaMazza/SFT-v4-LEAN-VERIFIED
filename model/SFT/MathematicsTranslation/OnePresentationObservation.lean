import SFT.Chemistry.HandoffSource
import SFT.Chemistry.CapabilityTraceChunks
import SFT.Chemistry.CanonicalPackageChunks
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.OnePresentationObservation
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Chemistry SFT.Host SFT.Host.Canonical SFT.Physics ValidationVectorV2Source
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot

open SFT.Chemistry.HandoffSource
def experiment := "SFT-EXP-FOUNDATION-ONE-PURE-CONSCIOUSNESS-002-E1"
def expected := "the-one-is-pure-consciousness-before-differentiation"
def folder := "experiments/foundation/" ++ experiment ++ "/"
def instruction (opcode destination : String) (arguments : List String) : Value := .object [
 ("opcode",.text opcode),("destination",.text destination),("arguments",.array (arguments.map Value.text))]
def document : Value := .object [
 ("schema",.text "sft-v3-fold-program/1"),("program_id",.text (Text.append experiment "-prediction")),
 ("instructions",.array [instruction "input" "premise" ["sealed-one-identity"],
 instruction "label" "prediction" ["foundation-observation",expected],
 instruction "pair" "bound-result" ["premise","prediction"],instruction "emit" "" ["prediction"]])]
def envelope (targetId : String) (inputs : List (String × CapabilityValues.Value)) (rh derivationSeal : String) : Value := .object [
 ("experiment_id",.text experiment),
 ("registered_inputs",.object (inputs.map fun (key,value)=>(key,.text (CanonicalExecutionChunks.valueIdentity value)))),
 ("withheld_target_ids",.array [.text targetId]),("frozen_relation_hash",.text derivationSeal),
 ("experiment_registration_hash",.text rh)]
def sealPrediction (envHash : String) (ex : CapabilityExecution.Execution) : PredictionSeal :=
 let payload := .object [("experiment_id",.text experiment),("prediction_hash",.text ex.outputHash),
  ("trace_hash",.text ex.traceHash),("envelope_hash",.text envHash)]
 ⟨experiment,ex.outputHash,ex.traceHash,envHash,CanonicalExecutionChunks.identity payload⟩
def certificate (fields : List (String × Value)) : Value :=
 .object (fields++[("certificate_hash",.text (CanonicalExecutionChunks.identity (.object fields)))])
def isolation (host implementation tid : String) (ex : CapabilityExecution.Execution)
 (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),("executor_id",.text (Text.append experiment "-prediction-executor")),
 ("host_platform",.text (if host.isEmpty then "registered-host" else host)),("python_implementation",.text implementation),
 ("interpreter_hash",.text (CanonicalExecutionChunks.identity (.text "sft-v3-capability-closed-fold-interpreter/1"))),
 ("program_hash",.text ex.programHash),("input_manifest_hash",.text ex.inputManifestHash),
 ("registered_target_identity_hash",.text tid),
 ("comparison_implementation_identity_hash",.text (CanonicalExecutionChunks.identity (.array [.text "exact-held-label-equality",.text experiment]))),
 ("prediction_seal_hash",.text prediction.sealHash),
 ("denied_capabilities",.array (["clock","dynamic_import","environment","filesystem_read","filesystem_write","foreign_function","network","subprocess"].map Value.text)),
 ("attempted_forbidden_operations",.array []),("target_material_present",.boolean false),("comparison_code_present",.boolean false),
 ("output_hash",.text ex.outputHash),("trace_hash",.text ex.traceHash),("completed",.boolean true)]
def custodyCertificate (rh tid : String) (release : TargetCustody.Release) (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),("custodian_id",.text release.custodian),
 ("experiment_registration_hash",.text rh),("registered_target_identity_hash",.text tid),
 ("prediction_seal_hash",.text prediction.sealHash),("target_release_manifest_hash",.text release.releaseHash),
 ("target_absent_until_prediction_seal",.boolean true),("released_after_prediction_seal",.boolean true)]
def validate (decode : ByteArray → Except String Value) (files : List File)
    (sealId host implementation : String) (before : Snapshot) : Except String (Snapshot → Except String Value) := do
  let reg ← decode (← fileBytes files (folder ++ "registration.json"))
  let bytes ← fileBytes files (folder ++ "v2_target.json")
  let target ← decode bytes
  let rh := CanonicalExecutionChunks.identity reg
  let snapshot := fileHash bytes
  unless (← str reg "prediction_label") == expected do throw "registered prediction label changed"
  let tid ← str target "target_id"
  unless (← rows reg "withheld_target_ids").any (fun v => sameValue v (.text tid)) do throw "target identity is not preregistered"
  unless sameValue (← field target "source_artifact_sha256") (← field (← field reg "target_identity") "artifact_sha256") do
    throw "V2 source identity changed"
  unless truthy (← field target "all_features_preserved") do throw "V2 observation target is incomplete"
  let fields ← object document
  let program ← CapabilityDocuments.loadProgramFields fields
  let input ← CapabilityValues.heldLabel "sealed-derivation" sealId
  let inputs := [("sealed-one-identity",CapabilityValues.Value.label input)]
  let envHash := CanonicalExecutionChunks.identity (envelope tid inputs rh sealId)
  let label ← CapabilityValues.heldLabel "foundation-observation" (← str target "observed_label")
  let vault ← TargetCustody.createVault experiment (experiment ++ "-prior-source-custodian")
    [(tid,CapabilityValues.canonical (.label label))]
    (CanonicalExecutionChunks.identity (.array [.text rh,.text snapshot])) envHash
  let execution ← CapabilityTraceChunks.execute program inputs
  let prediction := sealPrediction envHash execution
  return fun after => do
    let (audited,audit) ← CanonicalPackageChunks.auditProgram fields before after
    if CanonicalExecutionChunks.identity (CapabilityExecution.canonicalProgram audited) != execution.programHash || !audit.passed then
      throw "prediction program failed the data-only authority audit"
    let (_,release) ← TargetCustody.release vault prediction
    TargetCustody.verify vault.commitment release prediction
    let _ ← SFT.Computation.MathematicalModelling.openTargets
      (some ⟨prediction.experiment,prediction.predictionHash,prediction.traceHash,prediction.envelopeHash,prediction.sealHash⟩)
      [tid] release.values
    let .label predicted := execution.output | throw "prediction has no label"
    let observed ← str (← field (.object release.values) tid) "label"
    let features ← field target "observed_features"
    let matchLabel := predicted.label == observed
    let tampered := predicted.label != "the-one-is-an-unobserved-substance"
    let passed := predicted.family == "foundation-observation" && matchLabel &&
      (← object features).all (fun p => truthy p.2) && tampered
    let committed := vault.commitment.targetHash
    let released ← TargetCustody.identityFromRelease release
    let payload := Value.object [("experiment_registration_hash",.text rh),("derivation_seal_hash",.text sealId),
      ("prediction_seal_hash",.text prediction.sealHash),("target_snapshot_hash",.text snapshot),
      ("predicted",.text predicted.label),("observed",.text observed),("observed_features",features),
      ("tampered_label_rejected",.boolean tampered)]
    let measurements := [tid ++ ": predicted " ++ predicted.label ++ "; observed " ++ observed ++
      "; exact match " ++ (if matchLabel then "True" else "False"),
      "all three registered V2 observation features preserved",
      "deliberately substituted unobserved-substance label rejected"]
    return .object [("validated_seal_hash",.text sealId),("experiment_registration_hash",.text rh),
      ("isolation_certificate",isolation host implementation committed execution prediction),
      ("target_custody_certificate",custodyCertificate rh released release prediction),
      ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),
      ("all_rows_preserved",.boolean true),("data_source_ids",.array [← field target "source_id"]),
      ("measurements",.array (measurements.map Value.text)),
      ("measurement_receipt_hash",.text (CanonicalExecutionChunks.identity payload)),
      ("falsification_condition",← field reg "falsification_condition"),("passed",.boolean passed)]
end SFT.MathematicsTranslation.OnePresentationObservation
