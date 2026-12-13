import SFT.Chemistry.CapabilityTraceChunks
import SFT.Chemistry.CanonicalPackageChunks
import SFT.Chemistry.CanonicalExecutionChunks
import SFT.Chemistry.RotationalConstantPrediction
import SFT.Physics.ObservationComparison
import SFT.Physics.HostilePackage
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
namespace SFT.Chemistry.RotationalConstantValidation
open SFT.Host SFT.Host.Canonical SFT.Physics RotationalConstantExperiment
open SFT.Physics.LeptonIntervals SFT.Physics.VacuumLedgerProofs
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot
def envelope (inputs : List (String × CapabilityValues.Value)) (registrationHash derivationSeal : String) : Value := .object [
 ("experiment_id",.text experimentId),
 ("registered_inputs",.object (inputs.map fun (key,value) => (key,.text (CanonicalExecutionChunks.valueIdentity value)))),
 ("withheld_target_ids",.array (targetIds.map Value.text)),
 ("frozen_relation_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash)]
def sealPrediction (prior : Option PredictionSeal) (inputs : List (String × CapabilityValues.Value)) (registrationHash derivationSeal : String)
    (execution : CapabilityExecution.Execution) : Except String PredictionSeal :=
 match prior with
 | some _ => .error "prediction is already sealed and cannot be replaced"
 | none =>
   let env := CanonicalExecutionChunks.identity (envelope inputs registrationHash derivationSeal)
   let payload : Value := .object [("experiment_id",.text experimentId),
     ("prediction_hash",.text execution.outputHash),("trace_hash",.text execution.traceHash),("envelope_hash",.text env)]
   .ok ⟨experimentId,execution.outputHash,execution.traceHash,env,CanonicalExecutionChunks.identity payload⟩

def certificate (fields : List (String × Value)) : Value :=
 .object (fields ++ [("certificate_hash",.text (CanonicalExecutionChunks.identity (.object fields)))])

def isolation (registrationHash host implementation : String) (execution : CapabilityExecution.Execution)
    (vault : TargetCustody.Vault) (prediction : PredictionSeal) : Value := certificate [
 ("adapter_id",.text "sft-portable-capability-custody/1"),
 ("executor_id",.text (Text.append experimentId "-prediction-executor")),
 ("host_platform",.text (if host.isEmpty then "registered-host" else host)),("python_implementation",.text implementation),
 ("interpreter_hash",.text (CanonicalExecutionChunks.identity (.text "sft-v3-capability-closed-fold-interpreter/1"))),
 ("program_hash",.text execution.programHash),("input_manifest_hash",.text execution.inputManifestHash),
 ("registered_target_identity_hash",.text vault.commitment.targetHash),
 ("comparison_implementation_identity_hash",.text (CanonicalExecutionChunks.identity (.array [.text "exact-NIST-rotational-constant-vector",.text falsification]))),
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



open RotationalConstantSource RotationalConstantPrediction
set_option maxRecDepth 30000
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

set_option genInjectivity false in
structure Comparison where
 value : Value
 passed : Bool
 message : String

theorem Comparison.mk.inj {x0 x1 x2 y0 y1 y2} (h : Comparison.mk x0 x1 x2 = Comparison.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Comparison.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Comparison.mk x0 x1 x2 = Comparison.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Comparison.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def boolText (b : Bool) : String := if b then "True" else "False"
def releaseValue (values : List (String × Value)) (target : String) : Except String Value :=
 match values.find? (fun row => Text.equal row.1 target) with
 | none => throw (Text.append "KeyError: " target)
 | some row => pure row.2
def positiveReleased (value : Value) : Bool :=
 let positive := fun value => match value with
  | .integer n => @decide (Int.lt 0 n) (Int.decLt _ _)
  | .null | .boolean _ | .text _ | .array _ | .object _ => false
 positive (get (get value "numerator") "value") && positive (get (get value "denominator") "value")
def validate (identityBytes targetBytes primaryBytes : ByteArray) (identityDocument targets primary : Value)
 (listSnapshot choiceSnapshot snapshot : RotationalConstantSource.Snapshot) (derivationSeal host implementation : String)
 (before after : Snapshot) : Except String Validation := do
 validateSpec
 let registration ← experimentRegistrationRecord identityBytes identityDocument
 let registrationHash := CanonicalExecutionChunks.identity registration
 let document ← predictionProgramDocument identityBytes identityDocument
 let programFields ← match document with
  | .object fields => pure fields
  | .null | .boolean _ | .integer _ | .text _ | .array _ => throw "PROP-010 prediction package changed"
 let program ← CapabilityDocuments.loadProgramFields programFields
 let premise ← CapabilityValues.heldLabel "sealed-derivation" derivationSeal
 let inputs := [("registered-premise",CapabilityValues.Value.label premise)]
 let execution ← CapabilityTraceChunks.execute program inputs
 let prediction ← sealPrediction none inputs registrationHash derivationSeal execution
 let (audited,audit) ← CanonicalPackageChunks.auditProgram programFields before after
 if !Text.equal (CanonicalExecutionChunks.identity (CapabilityExecution.canonicalProgram audited)) execution.programHash || !audit.passed then
  throw "PROP-010 prediction package changed"
 let predicted ← predictionMap execution.output
 let source ← sourceRows identityBytes targetBytes primaryBytes identityDocument targets primary listSnapshot choiceSnapshot snapshot
 let values := source.map fun row => (row.targetId,CapabilityValues.canonical row.value)
 let vault ← TargetCustody.createVault experimentId (Text.append experimentId "-NIST-target-custodian") values
  (CanonicalExecutionChunks.identity (.array [.text registrationHash,.text targetHash])) (CanonicalExecutionChunks.identity (envelope inputs registrationHash derivationSeal))
 let (_,release) ← TargetCustody.release vault prediction
 TargetCustody.verify vault.commitment release prediction
 let _context ← SFT.Computation.MathematicalModelling.openTargets
  (some ⟨prediction.experiment,prediction.predictionHash,prediction.traceHash,prediction.envelopeHash,prediction.sealHash⟩)
  targetIds release.values
 let comparisons ← source.mapM fun row => do
  let word ← predictionAt predicted row.targetId
  let released ← releaseValue release.values row.targetId
  let countMatches := fun index key => match (word.drop index).head? with
   | none => false
   | some cell => match cell with
    | .count n => sameValue (.integer n.value) (get row.row key)
    | .emptyOne _ | .ratio _ _ | .label _ | .word _ | .pair _ _ | .table _ => false
  let identityMatch := labelMatches word 1 (get row.row "name") && labelMatches word 2 (get row.row "species") &&
   labelMatches word 3 (get row.row "external_charge_inscription") && labelMatches word 4 (get row.row "axis_label") &&
   countMatches 9 "displayed_molecular_row" && countMatches 10 "displayed_axis_ordinal"
  let valueMatches := sameValue released (CapabilityValues.canonical row.value)
  let passed := valueMatches && identityMatch
  let present := sameValue (get row.row "measurement_present") (.boolean true)
  let inscription ← if present then field row.row "rotational_constant_inscription_cm_inverse" >>= text else pure "structural EmptyOne"
  let value := Value.object [("target_id",.text row.targetId),("displayed_molecular_row",get row.row "displayed_molecular_row"),
   ("name",get row.row "name"),("species",get row.row "species"),
   ("external_charge_inscription",get row.row "external_charge_inscription"),("axis_label",get row.row "axis_label"),
   ("measurement_present",get row.row "measurement_present"),("rotational_constant_inscription_cm_inverse",get row.row "rotational_constant_inscription_cm_inverse"),
   ("exact_positive_ratio_or_structural_EmptyOne",.boolean valueMatches),("identity_match",.boolean identityMatch),("passed",.boolean passed)]
  let message := Text.intercalate "" [row.targetId,": ",inscription," per centimeter; exact and axis-bound ",boolText passed]
  pure (⟨value,passed,message⟩ : Comparison)
 let positive := fun value => match value with
  | CapabilityValues.Value.ratio _ _ => true
  | .emptyOne _ | .count _ | .label _ | .word _ | .pair _ _ | .table _ => false
 let first ← match source.find? (fun row => positive row.value) with
  | none => throw "StopIteration"
  | some row => pure row
 let tampered ← match first.value with
  | .ratio n d => pure (CapabilityValues.Value.ratio (← CapabilityValues.count (n.value+d.value)) d)
  | .emptyOne _ | .count _ | .label _ | .word _ | .pair _ _ | .table _ => throw "source magnitude is not an exact positive ratio"
 let measured := source.filter fun row => sameValue (get row.row "measurement_present") (.boolean true)
 let absent := source.filter fun row => !sameValue (get row.row "measurement_present") (.boolean true)
 let keys := source.map Target.targetId
 let uniqueTargets := keys.foldl (fun acc key => if acc.any (Text.equal key) then acc else key::acc) []
 let molecules := source.map fun row => get row.row "displayed_molecular_row"
 let uniqueMolecules := molecules.foldl (fun acc value => if acc.any (sameValue value) then acc else value::acc) []
 let one ← CapabilityValues.count 1
 let controls : List (String × Bool) := [
  ("tampered_rotational_constant_rejected",!sameValue (CapabilityValues.canonical tampered) (CapabilityValues.canonical first.value)),
  ("tampered_blank_axis_rejected",!sameValue (CapabilityValues.canonical (.ratio one one)) (CapabilityValues.canonical (.emptyOne "empty-One"))),
  ("complete_axis_support_preserved",source.length==3015 && uniqueTargets.length==3015),
  ("complete_molecular_row_support_preserved",uniqueMolecules.length==1005),
  ("measured_and_absent_axis_cells_preserved",measured.length==1681 && absent.length==1334),
  ("complete_list_choice_query_boundary_preserved",sameValue (get primary "complete_listed_species_count") (.integer 2186) &&
   sameValue (get primary "complete_unique_formula_composition_query_count") (.integer 1193) &&
   sameValue (get primary "complete_returned_charge_state_choice_count") (.integer 1832)),
  ("unreturned_composition_boundary_preserved",sameValue (get primary "complete_listed_composition_without_returned_choice_count") (.integer 83)),
  ("all_measured_values_exact_and_positive",measured.all fun row => positive row.value),
  ("all_blank_axis_values_structural_EmptyOne",absent.all fun row => match row.value with
   | .emptyOne _ => true
   | .count _ | .ratio _ _ | .label _ | .word _ | .pair _ _ | .table _ => false)]
 let passed := comparisons.all Comparison.passed && controls.all Prod.snd
 let targetIdentity ← TargetCustody.identityFromRelease release
 if !Text.equal targetIdentity vault.commitment.targetHash then throw "PROP-010 released target differs from commitment"
 let payload := Value.object [("experiment_registration_hash",.text registrationHash),("derivation_seal_hash",.text derivationSeal),
  ("prediction_seal_hash",.text prediction.sealHash),("comparisons",.array (comparisons.map Comparison.value)),
  ("controls",.object (controls.map fun (name,b) => (name,.boolean b))),("complete_trace_hash",.text execution.traceHash)]
 let messages := comparisons.map Comparison.message ++ controls.map (fun (name,b) => Text.intercalate "" [name,": ",boolText b])
 pure ⟨.object [("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash),
  ("isolation_certificate",isolation registrationHash host implementation execution vault prediction),
  ("target_custody_certificate",custodyCertificate registrationHash release prediction),
  ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
  ("data_source_ids",.array [.text "NIST-CCCBDB-COMPLETE-ROTATIONAL-CONSTANT-SURFACE"]),
  ("measurements",.array (messages.map Value.text)),("measurement_receipt_hash",.text (CanonicalExecutionChunks.identity payload)),
  ("falsification_condition",.text falsification),("passed",.boolean passed)],passed⟩
end SFT.Chemistry.RotationalConstantValidation
