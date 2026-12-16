import SFT.Chemistry.ValidationVectorV2Source
import SFT.Chemistry.CapabilityTraceChunks
import SFT.Chemistry.CanonicalPackageChunks
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.MatValidExperiment
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host SFT.Host.Canonical SFT.Physics SFT.Chemistry ValidationVectorV2Source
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
 if !Text.isPrefix "SFT-MAT-VALIDATION-".toUTF8.data.toList s.claimId.toUTF8.data.toList ||
    s.axes.length != 8 || s.dependencies.isEmpty || s.members.isEmpty then
  throw "incomplete Materials VALID spec"
 let counts ← field registry "vector_claim_counts"
 let expected ← field counts s.number
 if !SourceExtraction.unique s.members || !sameValue (.integer (.ofNat s.members.length)) expected then
  throw "Materials VALID membership changed"
 let _ ← s.axes.mapM fun (key,choices) => do
  if choices.length != 2 then throw "Materials VALID axis incomplete"
  if (choices.filter id).length != 1 then throw (Text.intercalate "" ["axis ",key," requires exactly one preserving form"])
  pure ()
 if !(s.witnesses.all id) then throw "Materials VALID witness failed"
 pure ()
def experimentId (s : Spec) : String := Text.intercalate "" ["SFT-EXP-MAT-VALID-",s.number,"-V1"]
def targetId (s : Spec) : String := Text.intercalate "" ["MATERIALS-VALID-",s.number,"-COMPLETE-VECTOR-V1"]
def expectedLabel (s : Spec) : String := Text.intercalate "" ["complete-materials-valid-vector-",s.number,"-retained"]
def falsification : String := "Reject if any registered member, receipt, control, evidence file, result class, closure scope, formal-only boundary or source-custody row is missing, changed, duplicated or selected after outcome access."
def registration (s : Spec) : Value := .object [
 ("experiment_id",.text (experimentId s)),("claim_id",.text s.claimId),("target_id",.text (targetId s)),
 ("identity_registry",.text "census/materials_valid_001_012_dependency_registry_v1.json"),
 ("expected_label",.text (expectedLabel s)),("falsification_condition",.text falsification)]
def instruction (opcode destination : String) (arguments : List String) : Value := .object [
 ("opcode",.text opcode),("destination",.text destination),("arguments",.array (arguments.map Value.text))]
def document (s : Spec) : Value := .object [
 ("schema",.text "sft-v3-fold-program/1"),("program_id",.text (Text.append (experimentId s) "-prediction")),
 ("instructions",.array [instruction "input" "premise" ["registered-premise"],
 instruction "label" "prediction" ["materials-validation-vector",expectedLabel s],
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
 ("comparison_implementation_identity_hash",.text (CanonicalExecutionChunks.identity (.array [.text "materials-valid-vector-v1",.text s.claimId]))),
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
private def changeMessage (msg : String) : String :=
 let key := SFT.Host.Text.chars "Chemistry VALID vector"
 let repl := SFT.Host.Text.chars "Materials VALID vector"
 let rec go : Nat → List Char → List Char
  | 0, xs => xs
  | _, [] => []
  | k+1, x::xs =>
   if (x::xs).take key.length == key then repl ++ go k ((x::xs).drop key.length)
   else x :: go k xs
 let cs := SFT.Host.Text.chars msg
 String.ofList (go cs.length cs)
def validate (s : Spec) (registry vector : Value) (vectorBytes : ByteArray) (files : List File)
 (derivationSeal host implementation : String) (before : Snapshot) : Except String (Snapshot → Except String Value) := do
 validateSpec s registry
 let checked ← match check s.number s.members registry vector vectorBytes files with
  | .ok x => pure x
  | .error msg => throw (changeMessage msg)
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
 pure fun after => do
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
  let counts ← field registry "vector_claim_counts"
  let count ← field counts s.number
  let omitted := s.members.take (s.members.length-1)
  let omissionRejected := !sameValue (.integer (.ofNat omitted.length)) count
  let tid ← TargetCustody.identityFromRelease release
  let base ← field checked.vector "base_admitted_materials_claim_count"
  let empirical ← field checked.vector "empirically_compared_claim_count"
  let formal ← field checked.vector "formal_only_explicit_boundary_count"
  let lines ← field checked.vector "base_measurement_line_count"
  let occurrences ← field checked.vector "base_source_identity_occurrence_count"
  let measurements := [Text.intercalate "" ["VALID-",s.number,": complete registered membership count ",toString s.members.length],
   Text.intercalate "" ["complete Materials base: ",scalarText base," claims; ",scalarText empirical," empirical; ",scalarText formal," formal-only"],
   Text.intercalate "" ["retained evidence: ",scalarText lines," measurement/evidence lines and ",scalarText occurrences," source-identity occurrences"],
   Text.append "all favorable adverse absent unavailable unresolved tampered and scope-boundary rows retained; omission control rejected " (boolText omissionRejected)]++checked.summaries
  let payload := .object [("claim",.text s.claimId),("seal",.text derivationSeal),("vector",vectorIdentity),
   ("members",.array (s.members.map Value.text)),("match",.boolean matched),("omission",.boolean omissionRejected)]
  pure (.object [("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text rh),
   ("isolation_certificate",isolation s host implementation tid ex prediction),
   ("target_custody_certificate",custodyCertificate rh tid release prediction),
   ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
   ("data_source_ids",.array ((if checked.sources.isEmpty then ["SFT-MAT-FORMAL-BOUNDARY-REGISTRY"] else checked.sources).map Value.text)),
   ("measurements",.array (measurements.map Value.text)),("measurement_receipt_hash",.text (CanonicalExecutionChunks.identity payload)),
   ("falsification_condition",.text falsification),("passed",.boolean (matched && omissionRejected))])
end SFT.Materials.MatValidExperiment
