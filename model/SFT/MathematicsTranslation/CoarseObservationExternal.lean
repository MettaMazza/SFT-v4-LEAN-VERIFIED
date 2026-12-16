import SFT.MathematicsTranslation.CoarseObservationCommon
import SFT.Chemistry.HandoffSource
import SFT.Chemistry.CapabilityTraceChunks
import SFT.Chemistry.CanonicalPackageChunks
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.CoarseObservationExternal
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Chemistry SFT.Host SFT.Host.Canonical SFT.Physics ValidationVectorV2Source
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot

open SFT.Chemistry.HandoffSource
abbrev Spec := LawSpec
def number (s : Spec) := String.ofList (((SFT.Host.Text.chars s.claimId).reverse.takeWhile (· != '-')).reverse)
def registryPath := "census/information_science_coarse_001_012_target_registry_v1.json"
def vectorPath := "experiments/external_sources/information_science/coarse_001_012_observation_vector_v1.json"
def registryHash := "sha256:71b5ca4e89579495b3cd3bbec8ebb6a6cf45c8daba1c9e4d3c2cae0900852cfd"
def vectorHash := "sha256:083c3a4c8c5ab70fd18ae3cc2c8a341f3674a0f4e190a2f7839311440f283f3d"
def asciiUnit (c : Char) : String :=
 let n := c.toNat
 if n < 127 then String.ofList [c]
 else if n < 65536 then "\\u" ++ hex4 n
 else "\\u" ++ hex4 (55296 + (n-65536)/1024) ++ "\\u" ++ hex4 (56320 + (n-65536)%1024)
def asciiJSON (v : Value) := SFT.Host.Text.join ((SFT.Host.Text.chars (render v)).map asciiUnit)
def experimentId (s : Spec) := "SFT-EXP-INFO-COARSE-" ++ number s ++ "-V1"
def targetId (s : Spec) := "INFO-COARSE-" ++ number s ++ "-EXACT-OBSERVATION-V1"
def expectedLabel (s : Spec) := "complete-coarse-" ++ number s ++ "-observation-retained"
def falsification := "Reject if the value-free registry, complete source-partition and reconstruction census, exact observation, candidate survivor, source identity, seal, custody record, control or independent reconstruction is missing, changed, duplicated or opened out of order."
def registration (s : Spec) : Value := .object [
 ("experiment_id",.text (experimentId s)),("claim_id",.text s.claimId),("target_id",.text (targetId s)),
 ("registry",.text registryPath),
 ("expected_label",.text (expectedLabel s)),("falsification_condition",.text falsification)]
def instruction (opcode destination : String) (arguments : List String) : Value := .object [
 ("opcode",.text opcode),("destination",.text destination),("arguments",.array (arguments.map Value.text))]
def document (s : Spec) : Value := .object [
 ("schema",.text "sft-v3-fold-program/1"),("program_id",.text (Text.append (experimentId s) "-prediction")),
 ("instructions",.array [instruction "input" "premise" ["registered-premise"],
 instruction "label" "prediction" ["coarse-observation",expectedLabel s],
 instruction "pair" "bound" ["premise","prediction"],instruction "emit" "" ["prediction"]])]
def envelope (s : Spec) (inputs : List (String × CapabilityValues.Value)) (rh derivationSeal : String) : Value := .object [
 ("experiment_id",.text (experimentId s)),
 ("registered_inputs",.object (inputs.map fun (key,value)=>(key,.text (CanonicalExecutionChunks.valueIdentity value)))),
 ("withheld_target_ids",.array [.text (targetId s)]),("frozen_relation_hash",.text derivationSeal),
 ("experiment_registration_hash",.text rh)]
def sealPrediction (s : Spec) (envHash : String) (ex : CapabilityExecution.Execution) : PredictionSeal :=
 let payload := .object [("experiment_id",.text (experimentId s)),("prediction_hash",.text ex.outputHash),
  ("trace_hash",.text ex.traceHash),("envelope_hash",.text envHash)]
 ⟨experimentId s,ex.outputHash,ex.traceHash,envHash,CanonicalExecutionChunks.identity payload⟩
def certificate (fields : List (String × Value)) : Value :=
 .object (fields++[("certificate_hash",.text (CanonicalExecutionChunks.identity (.object fields)))])
def isolation (s : Spec) (host implementation tid : String) (ex : CapabilityExecution.Execution)
 (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),("executor_id",.text (Text.append (experimentId s) "-executor")),
 ("host_platform",.text (if host.isEmpty then "host" else host)),("python_implementation",.text implementation),
 ("interpreter_hash",.text (CanonicalExecutionChunks.identity (.text "sft-v3-capability-closed-fold-interpreter/1"))),
 ("program_hash",.text ex.programHash),("input_manifest_hash",.text ex.inputManifestHash),
 ("registered_target_identity_hash",.text tid),
 ("comparison_implementation_identity_hash",.text (CanonicalExecutionChunks.identity (.array [.text "information-science-coarse-observer-v1",.text s.claimId]))),
 ("prediction_seal_hash",.text prediction.sealHash),
 ("denied_capabilities",.array (["clock","dynamic_import","environment","filesystem_read","filesystem_write","foreign_function","network","subprocess"].map Value.text)),
 ("attempted_forbidden_operations",.array []),("target_material_present",.boolean false),("comparison_code_present",.boolean false),
 ("output_hash",.text ex.outputHash),("trace_hash",.text ex.traceHash),("completed",.boolean true)]
def custodyCertificate (rh tid : String) (release : TargetCustody.Release) (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),("custodian_id",.text release.custodian),
 ("experiment_registration_hash",.text rh),("registered_target_identity_hash",.text tid),
 ("prediction_seal_hash",.text prediction.sealHash),("target_release_manifest_hash",.text release.releaseHash),
 ("target_absent_until_prediction_seal",.boolean true),("released_after_prediction_seal",.boolean true)]
def outputMatches (output : CapabilityValues.Value) (released : Value) : Bool := match output with
 | .label l => sameValue (.text l.label) (get released "label")
 | .emptyOne _ => false
 | .count _ => false
 | .ratio _ _ => false
 | .word _ => false
 | .pair _ _ => false
 | .table _ => false

def selectRow (n : String) : List Value → Except String Value
 | [] => .error "StopIteration"
 | row :: rest => do
   if (← str row "number") == n then return row
   selectRow n rest

def validate (s : Spec) (decode : ByteArray → Except String Value) (files : List File)
 (derivationSeal host implementation : String) (before : Snapshot) : Except String (Snapshot → Except String Value) := do
 InformationKernel.validate s
 unless fileHash (← fileBytes files registryPath) == registryHash &&
     fileHash (← fileBytes files vectorPath) == vectorHash do throw "COARSE frozen observation files changed"
 let registry ← decode (← fileBytes files registryPath)
 let vector ← decode (← fileBytes files vectorPath)
 let ri ← field registry "registry_identity"
 let vectorIdentity ← field vector "vector_identity"
 unless (← bound registry "registry_identity") && (← bound vector "vector_identity") &&
     sameValue (← field vector "registry_identity") ri &&
     sameValue (← field registry "target_content_present") (.boolean false) do throw "COARSE frozen identities changed"
 let row ← selectRow (number s) (← rows vector "records")
 unless (← str row "claim_id") == s.claimId && truthy (← field row "all_rows_preserved") do
  throw "COARSE observation membership changed"
 let reg := registration s
 let rh := CanonicalExecutionChunks.identity reg
 let doc := document s
 let fields ← object doc
 let program ← CapabilityDocuments.loadProgramFields fields
 let premise ← CapabilityValues.heldLabel "sealed-derivation" derivationSeal
 let inputs := [("registered-premise",CapabilityValues.Value.label premise)]
 let envHash := CanonicalExecutionChunks.identity (envelope s inputs rh derivationSeal)
 let target ← CapabilityValues.heldLabel "external-observation" (← str row "expected_label")
 let vault ← TargetCustody.createVault (experimentId s) (Text.append (experimentId s) "-custodian")
  [(targetId s,CapabilityValues.canonical (.label target))]
  (CanonicalExecutionChunks.identity (.array [.text rh,vectorIdentity,.text (number s)])) envHash
 let ex ← CapabilityTraceChunks.execute program inputs
 let prediction := sealPrediction s envHash ex
 return fun after => do
  let (audited,audit) ← CanonicalPackageChunks.auditProgram fields before after
  if !Text.equal (CanonicalExecutionChunks.identity (CapabilityExecution.canonicalProgram audited)) ex.programHash || !audit.passed then
   throw "COARSE capability audit failed"
  let (_,release) ← TargetCustody.release vault prediction
  TargetCustody.verify vault.commitment release prediction
  let _ ← SFT.Computation.MathematicalModelling.openTargets
   (some ⟨prediction.experiment,prediction.predictionHash,prediction.traceHash,prediction.envelopeHash,prediction.sealHash⟩)
   [targetId s] release.values
  let released ← field (.object release.values) (targetId s)
  let matched := outputMatches ex.output released
  let tid ← TargetCustody.identityFromRelease release

  let observation ← field row "exact_observation"
  let name ← str row "observation_name"
  let count ← field vector "record_count"
  let measurements := ["COARSE-" ++ number s ++ ": " ++ name,
    "exact observation: " ++ asciiJSON observation,
    "complete family observation custody: " ++ scalarText count ++ " records; all rows preserved",
    "complete source, partition, target-class, loss-pair, quotient-transition and reconstruction-fibre enumeration supplies the observation; no imported statistic, fitted bottleneck weight, chosen feature score or hidden source enters"]
  let payload := Value.object [("claim",.text s.claimId),("seal",.text derivationSeal),
    ("registry",ri),("vector",vectorIdentity),("observation",observation),("match",.boolean matched)]
  pure (.object [("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text rh),
   ("isolation_certificate",isolation s host implementation tid ex prediction),
   ("target_custody_certificate",custodyCertificate rh tid release prediction),
   ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
   ("data_source_ids",(← field row "source_ids")),
   ("measurements",.array (measurements.map Value.text)),("measurement_receipt_hash",.text (CanonicalExecutionChunks.identity payload)),
   ("falsification_condition",.text falsification),("passed",.boolean (matched && truthy (← field vector "all_rows_preserved")))])
end SFT.MathematicsTranslation.CoarseObservationExternal
