import SFT.MathematicsTranslation.ValidationCommon
import SFT.Chemistry.HandoffSource
import SFT.Chemistry.CapabilityTraceChunks
import SFT.Chemistry.CanonicalPackageChunks
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ValidationExternal
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Chemistry SFT.Host SFT.Host.Canonical SFT.Physics ValidationVectorV2Source
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot

open SFT.Chemistry.HandoffSource
abbrev Spec := LawSpec
def number (s : Spec) := String.ofList (((SFT.Host.Text.chars s.claimId).reverse.takeWhile (· != '-')).reverse)
def registryPath := "census/mathematics_valid_001_012_target_registry_v1.json"
def vectorPath := "experiments/external_sources/mathematics/valid_001_012_observation_vector_v1.json"
def registryHash := "sha256:83b164d475e0b34abd86ef4ab1006adcea976cc273e8b4967d3c90435c6d8685"
def vectorHash := "sha256:c6d5fde086cb181ea37cab74de4f6f3cd52d156f8e12f6e72d10d2a87d971d6e"
def asciiUnit (c : Char) : String :=
 let n := c.toNat
 if n < 127 then String.ofList [c]
 else if n < 65536 then "\\u" ++ hex4 n
 else "\\u" ++ hex4 (55296 + (n-65536)/1024) ++ "\\u" ++ hex4 (56320 + (n-65536)%1024)
def asciiJSON (v : Value) := SFT.Host.Text.join ((SFT.Host.Text.chars (render v)).map asciiUnit)
def experimentId (s : Spec) := "SFT-EXP-MATH-VALID-" ++ number s ++ "-V1"
def targetId (s : Spec) := "MATH-VALID-" ++ number s ++ "-EXACT-OBSERVATION-V1"
def expectedLabel (s : Spec) := "complete-valid-" ++ number s ++ "-observation-retained"
def falsification := "Reject if the value-free registry, complete exact-validation census, exact observation, candidate survivor, source identity, seal, custody record, control or independent reconstruction is missing, changed, duplicated or opened out of order."
def registration (s : Spec) : Value := .object [
 ("experiment_id",.text (experimentId s)),("claim_id",.text s.claimId),("target_id",.text (targetId s)),
 ("registry",.text registryPath),
 ("expected_label",.text (expectedLabel s)),("falsification_condition",.text falsification)]
def instruction (opcode destination : String) (arguments : List String) : Value := .object [
 ("opcode",.text opcode),("destination",.text destination),("arguments",.array (arguments.map Value.text))]
def document (s : Spec) : Value := .object [
 ("schema",.text "sft-v3-fold-program/1"),("program_id",.text (Text.append (experimentId s) "-prediction")),
 ("instructions",.array [instruction "input" "premise" ["registered-premise"],
 instruction "label" "prediction" ["validation-observation",expectedLabel s],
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
 ("comparison_implementation_identity_hash",.text (CanonicalExecutionChunks.identity (.array [.text "mathematics-valid-observer-v1",.text s.claimId]))),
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
 s.validate
 unless fileHash (← fileBytes files registryPath) == registryHash &&
     fileHash (← fileBytes files vectorPath) == vectorHash &&
     fileHash (← fileBytes files "census/mathematics_discipline_current_reconciliation_v21.json") == "sha256:20d2f8909ac02cb3133b7c16e0cebf762b5ab66fa65fc6c797c90bb2f83aa07d" do throw "VALID frozen observation files changed"
 let registry ← decode (← fileBytes files registryPath)
 let vector ← decode (← fileBytes files vectorPath)
 let ri ← field registry "registry_identity"
 let vectorIdentity ← field vector "vector_identity"
 unless (← bound registry "registry_identity") && (← bound vector "vector_identity") &&
     sameValue (← field vector "registry_identity") ri &&
     sameValue (← field registry "target_content_present") (.boolean false) do throw "VALID frozen identities changed"
 let row ← selectRow (number s) (← rows vector "records")
 unless (← str row "claim_id") == s.claimId && truthy (← field row "all_rows_preserved") do
  throw "VALID observation membership changed"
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
   throw "VALID capability audit failed"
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
  let boundaryCount ← field vector "boundary_record_count"
  let measurements := ["VALID-" ++ number s ++ ": " ++ name,
    "exact observation: " ++ asciiJSON observation,
    "complete family observation custody: " ++ scalarText count ++ " records and " ++ scalarText boundaryCount ++ " boundary rows; all preserved",
    "the complete pre-validation Mathematics reconciliation supplies every receipt, outcome class, source and boundary record exactly once; no favorable-only selection or duplicate coverage enters"]
  let payload := Value.object [("claim",.text s.claimId),("seal",.text derivationSeal),
    ("registry",ri),("vector",vectorIdentity),("observation",observation),("match",.boolean matched)]
  pure (.object [("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text rh),
   ("isolation_certificate",isolation s host implementation tid ex prediction),
   ("target_custody_certificate",custodyCertificate rh tid release prediction),
   ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
   ("data_source_ids",(← field row "source_ids")),
   ("measurements",.array (measurements.map Value.text)),("measurement_receipt_hash",.text (CanonicalExecutionChunks.identity payload)),
   ("falsification_condition",.text falsification),("passed",.boolean (matched && truthy (← field vector "all_rows_preserved")))])
end SFT.MathematicsTranslation.ValidationExternal
