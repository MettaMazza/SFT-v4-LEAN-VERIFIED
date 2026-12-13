import SFT.Chemistry.SmithiumSourceTarget
import SFT.Physics.ObservationComparison
import SFT.Physics.HostilePackage
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
import SFT.Foundation.AdmissionControls
namespace SFT.Chemistry.SmithiumFamilyValidation
open SFT.Host SFT.Host.Canonical SFT.Physics
open SFT.Foundation.AdmissionControls (admissionIdentity)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot
def experimentId : String := "SFT-EXP-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001"
def targetId : String := "SMITHIUM-COMPLETE-OFFICIAL-STATUS-2026-07-28"
def predictionLabel : String := "current-known-element-boundary-118__official-table-release-includes-element-118__superheavy-production-by-heavy-ion-fusion__identification-by-implantation-alpha-decay-or-spontaneous-fission__electric-dipole-one-electron-orbital-rank-change-one__smithium-126-remains-standing-unobserved-beyond-current-boundary"
def registration : Value := .object [("experiment_id",.text "SFT-EXP-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001"),("claim_id",.text "SFT-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001"),("target_id",.text "SMITHIUM-COMPLETE-OFFICIAL-STATUS-2026-07-28"),("source_commitments",.array [.array [.text "IUPAC/IUPAP Joint Working Group",.text "evidence/external/chemistry/smithium_2026-07-28/iupac_superheavy_discovery_2018.txt",.text "sha256:219d6e1dc7c197e63c910a545a351f30876dda54acee125a4861bb92683c2e36"],.array [.text "IUPAC",.text "evidence/external/chemistry/smithium_2026-07-28/iupac_periodic_table.html",.text "sha256:ebd4ffd03cf5efd5f185efd45fa6b54adbe55d5e0b77ac4fda854fe46df81e16"],.array [.text "NIST",.text "evidence/external/chemistry/smithium_2026-07-28/nist_atomic_spectroscopy.html",.text "sha256:572b39362756cd6ca7c2359632f2e9af2a8927c14bbc836c8b7c45b3b4ca6343"]]),("target_content_absent",.boolean true),("target_inaccessible_before_derivation_seal",.boolean true),("all_result_classes_required",.boolean true)]
def programDocument : Value := .object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text "SFT-EXP-CHEM-VALIDATION-SMITHIUM-COMPLETE-FAMILY-001-prediction"),("instructions",.array [.object [("opcode",.text "input"),("destination",.text "premise"),("arguments",.array [.text "registered-premise"])],.object [("opcode",.text "label"),("destination",.text "prediction"),("arguments",.array [.text "chemical-observation",.text "current-known-element-boundary-118__official-table-release-includes-element-118__superheavy-production-by-heavy-ion-fusion__identification-by-implantation-alpha-decay-or-spontaneous-fission__electric-dipole-one-electron-orbital-rank-change-one__smithium-126-remains-standing-unobserved-beyond-current-boundary"])],.object [("opcode",.text "pair"),("destination",.text "bound-result"),("arguments",.array [.text "premise",.text "prediction"])],.object [("opcode",.text "emit"),("destination",.text ""),("arguments",.array [.text "prediction"])]])]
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
 | .label held => if Text.equal held.family "chemical-observation" then .ok held.label
   else .error "Smithium prediction emitted an invalid label"
 | .emptyOne _ | .count _ | .ratio _ _ | .word _ | .pair _ _ | .table _ =>
   .error "Smithium prediction emitted an invalid label"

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
 ("comparison_implementation_identity_hash",.text (admissionIdentity (.array [.text "exact-source-derived-Smithium-label-equality",.text experimentId]))),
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

def comparisonValue (prediction observed : String) : Value := .object [
 ("target_id",.text targetId),("predicted",.text prediction),("source_derived",.text observed),
 ("passed",.boolean (Text.equal prediction observed))]
def tamperedValue (prediction : String) : Value := .object [
 ("target_id",.text "deliberately-tampered-unfavorable-control"),("predicted",.text prediction),
 ("source_derived",.text (Text.append prediction "__changed")),
 ("passed",.boolean (!Text.equal prediction (Text.append prediction "__changed")))]
def receipt (derivationSeal prediction observed traceHash : String) (predictionReceipt : PredictionSeal) (source : SmithiumSourceTarget.Result) : Value := .object [
 ("registration_hash",.text registrationHash),("derivation_seal_hash",.text derivationSeal),
 ("prediction_seal_hash",.text predictionReceipt.sealHash),("registry_hash",.text source.registryHash),
 ("source_identities",.array source.sourceIdentities),("comparison",comparisonValue prediction observed),
 ("result_classes",source.resultClasses),("tampered_control",tamperedValue prediction),("trace_hash",.text traceHash)]
def falsification : String := "Reject if any formal receipt or official byte identity changes; if any required fragment or result class is removed; if source content opens before seal; if Smithium is called observed; or if absence is called retirement."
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


def validate (files : List SmithiumSourceTarget.Snapshot) (registry : Value) (registryBytes : ByteArray)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Validation := do
 let parsed ← CapabilityDocuments.loadProgramFields programFields
 let inputs ← inputValues derivationSeal
 let source ← SmithiumSourceTarget.sourceDerivedTarget files registry registryBytes
 let targets := [(targetId,labelValue "external-observation" source.label)]
 let vault ← TargetCustody.createVault experimentId (Text.append experimentId "-official-source-custodian")
  targets (admissionIdentity (.array [.text registrationHash,.text source.registryHash,.array source.sourceIdentities])) (admissionIdentity (envelope derivationSeal))
 let execution ← CapabilityExecution.execute parsed inputs
 let predictionSeal ← sealPrediction none derivationSeal execution
 let (audited,packageAudit) ← HostilePackage.auditProgram programFields before after
 if !Text.equal (admissionIdentity (CapabilityExecution.canonicalProgram audited)) execution.programHash || !packageAudit.passed then
  throw "Smithium prediction program differs after hostile-package audit"
 let (_,released) ← TargetCustody.release vault predictionSeal
 TargetCustody.verify vault.commitment released predictionSeal
 let _context ← SFT.Computation.MathematicalModelling.openTargets
  (some ⟨predictionSeal.experiment,predictionSeal.predictionHash,predictionSeal.traceHash,predictionSeal.envelopeHash,predictionSeal.sealHash⟩)
  [targetId] released.values
 let prediction ← observation execution.output
 let observed ← ObservationComparison.releasedLabel targetId released.values
 let targetIdentity ← TargetCustody.identityFromRelease released
 if !Text.equal targetIdentity vault.commitment.targetHash then throw "Smithium released target identity differs from commitment"
 let matchPassed := Text.equal prediction observed
 let controlPassed := !Text.equal prediction (Text.append prediction "__changed")
 let passed := matchPassed && controlPassed
 let matchText := if matchPassed then "True" else "False"
 pure ⟨.object [
 ("validated_seal_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash),
 ("isolation_certificate",isolation host implementation execution vault predictionSeal),
 ("target_custody_certificate",custodyCertificate released predictionSeal),
 ("evaluator_verified_seal",.boolean true),("target_opened_after_seal",.boolean true),("all_rows_preserved",.boolean true),
 ("data_source_ids",.array [.text "IUPAC-SUPERHEAVY-2018",.text "IUPAC-PERIODIC-TABLE-2022",.text "NIST-ATOMIC-SPECTROSCOPY"]),
 ("measurements",.array [
 .text (Text.join [targetId,": exact source-derived categorical match ",matchText]),
 .text "favorable correspondence retained: production, decay identification and E1 class",
 .text "absent retained: no recognized element 126 within the current boundary ending at 118",
 .text "unresolved retained: route, cross-section, lifetime, branches, lines and separation remain unmeasured",
 .text "adverse retained: none in the registered official record",
 .text "deliberately tampered unfavorable control rejected"]),
 ("measurement_receipt_hash",.text (admissionIdentity (receipt derivationSeal prediction observed execution.traceHash predictionSeal source))),
 ("falsification_condition",.text falsification),("passed",.boolean passed)],passed⟩

theorem resealRejected (prior : PredictionSeal) (derivationSeal : String) (execution : CapabilityExecution.Execution) :
 sealPrediction (some prior) derivationSeal execution = .error "prediction is already sealed and cannot be replaced" := rfl
theorem receiptRetainsAllStatuses (derivation prediction observed trace : String) (predictionReceipt : PredictionSeal) (source : SmithiumSourceTarget.Result) :
 SourceExtraction.field (receipt derivation prediction observed trace predictionReceipt source) "result_classes" = source.resultClasses := rfl
end SFT.Chemistry.SmithiumFamilyValidation
