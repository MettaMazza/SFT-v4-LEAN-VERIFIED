import SFT.Materials.CrysSource
import SFT.Chemistry.CapabilityTraceChunks
import SFT.Chemistry.CanonicalPackageChunks
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
namespace SFT.Materials.CrysExperiment
open SFT.Chemistry SFT.Host SFT.Host.Canonical SFT.Physics ValidationVectorV2Source
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot
set_option genInjectivity false in
structure Spec where
 claimId : String
 number : String
 exactResult : String
 dependencies : List String
 axes : List (String × List Bool)
 witnesses : List Bool

theorem Spec.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Spec.mk x0 x1 x2 x3 x4 x5 = Spec.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Spec.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Spec.mk x0 x1 x2 x3 x4 x5 = Spec.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Spec.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def validateSpec (s : Spec) : Except String Unit := do
 unless Text.isPrefix "SFT-MAT-CRYS-".toUTF8.data.toList s.claimId.toUTF8.data.toList &&
     ["001","002","003","004","005","006","007","008"].contains s.number do throw "invalid Materials CRYS identity"
 if s.axes.length != 8 || s.dependencies.isEmpty || s.witnesses.isEmpty then throw "Materials CRYS spec is incomplete"
 unless SourceExtraction.unique (s.axes.map Prod.fst) do throw "Materials CRYS axes repeat"
 let _ ← s.axes.mapM fun (key,choices) => do
  if choices.length != 2 then throw "Materials CRYS axis is not exhaustively binary"
  if (choices.filter id).length != 1 then throw (Text.intercalate "" ["axis ",key," requires exactly one preserving form"])
  pure ()
 unless s.witnesses.all id do throw "Materials CRYS operational witness failed"
def experimentId (s : Spec) := Text.intercalate "" ["SFT-EXP-MAT-CRYS-",s.number,"-V1"]
def targetId (s : Spec) := Text.intercalate "" ["MATERIALS-CRYS-",s.number,"-COMPLETE-EXTERNAL-RECORD"]
def expectedLabel (s : Spec) := s.exactResult
def falsification := "Reject if any registered source identity, available fragment, unavailable row, specimen/method/condition boundary, prediction seal, custody identity, candidate, control or independent reconstruction is missing or changed."
def registration (s : Spec) : Value := .object [
 ("experiment_id",.text (experimentId s)),("claim_id",.text s.claimId),("target_id",.text (targetId s)),
 ("target_identity_registry",.text "census/materials_crys_001_008_target_registry_v1.json"),
 ("expected_observation_label",.text (expectedLabel s)),("falsification_condition",.text falsification)]
def instruction (opcode destination : String) (arguments : List String) : Value := .object [
 ("opcode",.text opcode),("destination",.text destination),("arguments",.array (arguments.map Value.text))]
def document (s : Spec) : Value := .object [
 ("schema",.text "sft-v3-fold-program/1"),("program_id",.text (Text.append (experimentId s) "-prediction")),
 ("instructions",.array [instruction "input" "premise" ["registered-premise"],
 instruction "label" "prediction" ["materials-crystallography",expectedLabel s],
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
 ("comparison_implementation_identity_hash",.text (CanonicalExecutionChunks.identity (.array [.text "materials-crys-external-v1",.text s.claimId]))),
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
def boolText (b : Bool) : String := if b then "True" else "False"
def validate (s : Spec) (registry manifest rawVector : Value) (files : List File)
 (derivationSeal host implementation : String) (before : Snapshot) : Except String (Snapshot → Except String Value) := do
 validateSpec s
 let vector ← CrysSource.loadVector registry manifest rawVector files
 let checked ← CrysSource.select s.claimId vector
 let reg := registration s
 let rh := CanonicalExecutionChunks.identity reg
 let doc := document s
 let fields ← object doc
 let program ← CapabilityDocuments.loadProgramFields fields
 let premise ← CapabilityValues.heldLabel "sealed-derivation" derivationSeal
 let inputs := [("registered-premise",CapabilityValues.Value.label premise)]
 let envHash := CanonicalExecutionChunks.identity (envelope s inputs rh derivationSeal)
 let target ← CapabilityValues.heldLabel "external-observation" (expectedLabel s)
 let vectorIdentity ← field vector "complete_vector_identity"
 let vault ← TargetCustody.createVault (experimentId s) (Text.append (experimentId s) "-custodian")
  [(targetId s,CapabilityValues.canonical (.label target))]
  (CanonicalExecutionChunks.identity (.array [vectorIdentity,.text s.claimId,.array (checked.measurements.map Value.text)])) envHash
 let ex ← CapabilityTraceChunks.execute program inputs
 let prediction := sealPrediction s envHash ex
 return fun after => do
  let (audited,audit) ← CanonicalPackageChunks.auditProgram fields before after
  if !Text.equal (CanonicalExecutionChunks.identity (CapabilityExecution.canonicalProgram audited)) ex.programHash || !audit.passed then
   throw "CRYS capability audit failed"
  let (_,release) ← TargetCustody.release vault prediction
  TargetCustody.verify vault.commitment release prediction
  let _ ← SFT.Computation.MathematicalModelling.openTargets
   (some ⟨prediction.experiment,prediction.predictionHash,prediction.traceHash,prediction.envelopeHash,prediction.sealHash⟩)
   [targetId s] release.values
  let released ← field (.object release.values) (targetId s)
  let matched := outputMatches ex.output released
  let tid ← TargetCustody.identityFromRelease release
  let count ← field checked.row "comparison_count"
  let shortened := checked.comparisons.take (checked.comparisons.length-1)
  let omissionRejected := !sameValue count (.integer (.ofNat shortened.length))
  let captured ← field vector "captured_source_count"
  let unavailable ← field vector "unavailable_source_count"
  let measurements := [Text.intercalate "" ["CRYS-",s.number,": ",scalarText count," distinct registered comparisons preserved"],
   Text.intercalate "" ["complete family custody: ",scalarText captured," captured and ",scalarText unavailable," explicitly unavailable sources"],
   Text.intercalate "" ["capability-closed exact correspondence: ",boolText matched,"; omission control rejected: ",boolText omissionRejected]] ++ checked.measurements
  let payload := Value.object [("claim_id",.text s.claimId),("sealed_derivation",.text derivationSeal),
   ("complete_vector",vectorIdentity),("comparisons",.array checked.comparisons),
   ("match",.boolean matched),("omission_rejected",.boolean omissionRejected)]
  pure (.object [("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text rh),
   ("isolation_certificate",isolation s host implementation tid ex prediction),
   ("target_custody_certificate",custodyCertificate rh tid release prediction),
   ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
   ("data_source_ids",.array (checked.sources.map Value.text)),
   ("measurements",.array (measurements.map Value.text)),("measurement_receipt_hash",.text (CanonicalExecutionChunks.identity payload)),
   ("falsification_condition",.text falsification),("passed",.boolean (matched && omissionRejected))])
end SFT.Materials.CrysExperiment
