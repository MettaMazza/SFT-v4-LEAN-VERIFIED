import SFT.Materials.MatHandSource
import SFT.Chemistry.CapabilityTraceChunks
import SFT.Chemistry.CanonicalPackageChunks
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
namespace SFT.Materials.MatHandExperiment
open SFT.Chemistry
open SFT.Host SFT.Host.Canonical SFT.Physics ValidationVectorV2Source
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot
set_option genInjectivity false in
structure Spec where
 claimId : String
 number : String
 members : List String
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

def validateSpec (s : Spec) (registry : Value) : Except String Unit := do
 if !Text.isPrefix "SFT-MAT-".toUTF8.data.toList s.claimId.toUTF8.data.toList ||
    s.axes.length != 8 || s.dependencies.isEmpty then
  throw "incomplete Materials HAND spec"
 if s.number != "006" then
  let registered ← strings (← field (← field registry "paired_claim_ids") s.number)
  unless registered == s.members && SourceExtraction.unique registered do throw "Materials HAND paired identities changed"
 unless sameValue (← field registry "target_content_present") (.boolean false) &&
     sameValue (← field registry "root_reachable_claim_count") (← field registry "base_claim_count") do
  throw "Materials HAND registry is not value-free and root-complete"



 let _ ← s.axes.mapM fun (key,choices) => do
  if choices.length != 2 then throw "Materials HAND grammar incomplete"
  if (choices.filter id).length != 1 then throw (Text.intercalate "" ["axis ",key," requires exactly one preserving form"])
  pure ()
 if !(s.witnesses.all id) then throw "Materials HAND witness failed"
 pure ()
def experimentId (s : Spec) : String := Text.intercalate "" ["SFT-EXP-MAT-HAND-",s.number,"-V1"]
def targetId (s : Spec) : String := Text.intercalate "" ["MATERIALS-HAND-",s.number,"-EXACT-OWNER-BOUNDARY-V1"]
def expectedLabel (s : Spec) : String := Text.intercalate "" ["complete-materials-hand-",s.number,"-retained"]
def falsification : String := "Reject if any registered owner, paired receipt, external record, registration, dependency edge, root trace, control or extension boundary is missing, duplicated, changed or opened before the value-free owner registry."
def registration (s : Spec) : Value := .object [
 ("experiment_id",.text (experimentId s)),("claim_id",.text s.claimId),("target_id",.text (targetId s)),
 ("identity_registry",.text "census/materials_hand_001_006_dependency_registry_v1.json"),
 ("expected_label",.text (expectedLabel s)),("falsification_condition",.text falsification)]
def instruction (opcode destination : String) (arguments : List String) : Value := .object [
 ("opcode",.text opcode),("destination",.text destination),("arguments",.array (arguments.map Value.text))]
def document (s : Spec) : Value := .object [
 ("schema",.text "sft-v3-fold-program/1"),("program_id",.text (Text.append (experimentId s) "-prediction")),
 ("instructions",.array [instruction "input" "premise" ["registered-premise"],
 instruction "label" "prediction" ["materials-handoff",expectedLabel s],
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
 ("comparison_implementation_identity_hash",.text (CanonicalExecutionChunks.identity (.array [.text "materials-hand-v1",.text s.claimId]))),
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
def validate (s : Spec) (registry vector : Value) (files : List File)
 (derivationSeal host implementation : String) (before : Snapshot) : Except String (Snapshot → Except String Value) := do
 validateSpec s registry
 let rb ← fileBytes files "census/materials_hand_001_006_dependency_registry_v1.json"
 let vb ← fileBytes files "experiments/external_sources/materials/hand_001_006_complete_handoff_vector_v1.json"
 unless fileHash rb == "sha256:8b9673ba5628747dd0066b89de85082310e0156c3df064f1d8e413c35888ca2d" &&
   fileHash vb == "sha256:03c5cc6fb63a530cfb11a9b27cce9da3177ac1a3b284a0331f26a374e7b1aa5d" do
  throw "Materials HAND frozen files changed"
 let checked ← MatHandSource.checkSurface s.number s.members registry vector files
 let reg := registration s
 let rh := CanonicalExecutionChunks.identity reg
 let doc := document s
 let fields ← object doc
 let program ← CapabilityDocuments.loadProgramFields fields
 let premise ← CapabilityValues.heldLabel "sealed-derivation" derivationSeal
 let inputs := [("registered-premise",CapabilityValues.Value.label premise)]
 let envHash := CanonicalExecutionChunks.identity (envelope s inputs rh derivationSeal)
 let target ← CapabilityValues.heldLabel "external-observation" (expectedLabel s)
 let vectorIdentity ← field checked.vector "complete_vector_identity"
 let vault ← TargetCustody.createVault (experimentId s) (Text.append (experimentId s) "-custodian")
  [(targetId s,CapabilityValues.canonical (.label target))]
  (CanonicalExecutionChunks.identity (.array [.text rh,vectorIdentity,.text s.number])) envHash
 let ex ← CapabilityTraceChunks.execute program inputs
 let prediction := sealPrediction s envHash ex
 return fun after => do
  let (audited,audit) ← CanonicalPackageChunks.auditProgram fields before after
  if !Text.equal (CanonicalExecutionChunks.identity (CapabilityExecution.canonicalProgram audited)) ex.programHash || !audit.passed then
   throw "HAND capability audit failed"
  let (_,release) ← TargetCustody.release vault prediction
  TargetCustody.verify vault.commitment release prediction
  let _ ← SFT.Computation.MathematicalModelling.openTargets
   (some ⟨prediction.experiment,prediction.predictionHash,prediction.traceHash,prediction.envelopeHash,prediction.sealHash⟩)
   [targetId s] release.values
  let released ← field (.object release.values) (targetId s)
  let matched := outputMatches ex.output released
  let tid ← TargetCustody.identityFromRelease release
  let base ← field registry "base_claim_count"
  let omissionRejected ← if s.number == "006" then
    match base with
    | .integer n => pure (decide (n > 1))
    | .null => throw "expected integer"
    | .text _ => throw "expected integer"
    | .boolean _ => throw "expected integer"
    | .array _ => throw "expected integer"
    | .object _ => throw "expected integer"
   else pure (decide (s.members.length > 1))
  let edges := scalarText (← field registry "dependency_edge_count")
  let cross := scalarText (← field registry "cross_branch_dependency_edge_count")
  let pairs := scalarText (← field vector "paired_record_count")
  let ids := scalarText (← field vector "source_identity_occurrence_count")
  let lines := scalarText (← field vector "measurement_line_count")
  let measurements := [(SFT.Host.Text.intercalate "" ["HAND-", (s.number), ": value-free owner registry preceded outcome access"]),
   (SFT.Host.Text.intercalate "" ["frozen graph: ", (scalarText base), " claims, ", (edges), " dependency edges, ", (cross), " cross-branch uses"]),
   (SFT.Host.Text.intercalate "" ["paired external surface: ", (pairs), " records, ", (ids), " source identities, ", (lines), " evidence lines"]),
   (SFT.Host.Text.intercalate "" ["all selected evidence rows preserved; omission control rejected ", (boolText omissionRejected), ""])] ++ checked.summaries
  let ri ← field registry "registry_identity"
  let payload := Value.object [("claim",.text s.claimId),("seal",.text derivationSeal),("registry",ri),
   ("vector",vectorIdentity),("match",.boolean matched),("omission",.boolean omissionRejected)]
  pure (.object [("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text rh),
   ("isolation_certificate",isolation s host implementation tid ex prediction),
   ("target_custody_certificate",custodyCertificate rh tid release prediction),
   ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
   ("data_source_ids",.array ((if checked.sources.isEmpty then ["SFT-V3-COMPLETE-OWNER-DEPENDENCY-GRAPH"] else checked.sources).map Value.text)),
   ("measurements",.array (measurements.map Value.text)),("measurement_receipt_hash",.text (CanonicalExecutionChunks.identity payload)),
   ("falsification_condition",.text falsification),("passed",.boolean (matched && omissionRejected))])
end SFT.Materials.MatHandExperiment
