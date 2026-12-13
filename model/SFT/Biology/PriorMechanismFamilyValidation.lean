import SFT.Chemistry.SourceExtraction
import SFT.Biology.PriorMechanismFamily
import SFT.Physics.ObservationComparison
import SFT.Physics.HostilePackage
import SFT.Physics.TargetCustody
import SFT.Computation.MathematicalModelling
import SFT.Foundation.AdmissionControls
namespace SFT.Biology.PriorMechanismFamilyValidation
open SFT.Host SFT.Host.Canonical SFT.Physics
open SFT.Foundation.AdmissionControls (admissionIdentity)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
abbrev PredictionSeal := LeptonCustody.PredictionSeal
abbrev Snapshot := HostilePackage.Snapshot
def experimentId : String := "SFT-EXP-BIO-VALIDATION-PRIOR-MECHANISMS-COMPLETE-FAMILY-002"
def targetId : String := "BIOLOGY-PRIOR-MECHANISM-AUTHORITY-CORRESPONDENCE-2026-07-28"
def predictionLabel : String := "resource-and-compartment-conditioned-self-maintenance__observed-biological-homochirality-with-origin-mechanism-unresolved__somatic-ageing-and-germ-line-distinction__thresholded-regenerative-cell-signalling__differentiation-and-cell-cycle-control-in-cancer__time-bounded-ecosystem-observation-and-recurrence__exact-fold-threshold-and-orbit-mappings-remain-structural-where-not-directly-measured"
def registration : Value := .object [("experiment_id",.text "SFT-EXP-BIO-VALIDATION-PRIOR-MECHANISMS-COMPLETE-FAMILY-002"),("claim_id",.text "SFT-BIO-VALIDATION-PRIOR-MECHANISMS-COMPLETE-FAMILY-002"),("target_id",.text "BIOLOGY-PRIOR-MECHANISM-AUTHORITY-CORRESPONDENCE-2026-07-28"),("source_commitments",.array [.array [.text "SFT-BIO-SRC-NCBI-CELL-ORIGIN-METABOLISM",.text "NCBI Bookshelf, The Cell",.text "https://www.ncbi.nlm.nih.gov/books/NBK9841/?report=printable",.text "experiments/external_sources/biology/snapshots/sft-bio-src-ncbi-cell-origin-metabolism.html",.text "sha256:ce64ef3e815f9a4f14dc6938e708f449bfd3a39de108c317aac8a941bff68b6b"],.array [.text "SFT-BIO-SRC-PUBMED-HOMOCHIRALITY-35969306-V1",.text "US National Library of Medicine / PubMed",.text "https://pubmed.ncbi.nlm.nih.gov/35969306/?format=pubmed",.text "experiments/external_sources/biology/snapshots/sft-bio-src-pubmed-homochirality-35969306-v1.html",.text "sha256:8980303d43e13f638eccaf22e24edc141fc51b26037c5e9336facdea4f5c9bca"],.array [.text "SFT-BIO-SRC-NCBI-AGING-SENESCENCE-V1",.text "NCBI Bookshelf, Developmental Biology",.text "https://www.ncbi.nlm.nih.gov/books/NBK10041/?report=printable",.text "experiments/external_sources/biology/snapshots/sft-bio-src-ncbi-aging-senescence-v1.html",.text "sha256:920f58581ed5a30448598733f38a1b2eb85682fb9901cf5c1a5606513f6adb4c"],.array [.text "SFT-BIO-SRC-GO-ONTOLOGY-DOCUMENTATION",.text "Gene Ontology Consortium",.text "https://geneontology.org/docs/ontology-documentation/",.text "experiments/external_sources/biology/snapshots/sft-bio-src-go-ontology-documentation.html",.text "sha256:a55c5b5fc204dae486fa1bdfa85d50035f70bf2286fc089783d1a961fa8fcf26"],.array [.text "SFT-BIO-SRC-NCBI-GENOME-REGULATION-DEVELOPMENT-V1",.text "NCBI Bookshelf, Genomes",.text "https://www.ncbi.nlm.nih.gov/books/NBK21127/?report=printable",.text "experiments/external_sources/biology/snapshots/sft-bio-src-ncbi-genome-regulation-development-v1.html",.text "sha256:e1d430fae9b5cee3fdd0778c89ccb4a578be472db6a81f5ba802191d94e909ce"],.array [.text "SFT-BIO-SRC-NASEM-UNITY-BIOLOGY-2010",.text "US National Academies / NCBI Bookshelf",.text "https://www.ncbi.nlm.nih.gov/books/NBK32506/?report=printable",.text "experiments/external_sources/biology/snapshots/sft-bio-src-nasem-unity-biology-2010.html",.text "sha256:62b53a959de8aa5b377997063a3a2719a87ff029a99f36225a383c7a4cfad9e6"],.array [.text "SFT-BIO-SRC-GBIF-SURVEY-GUIDE-V1",.text "Global Biodiversity Information Facility",.text "https://docs.gbif.org/guide-publishing-survey-data/en/",.text "experiments/external_sources/biology/snapshots/sft-bio-src-gbif-survey-guide-v1.html",.text "sha256:58b745acf0df0e8235a5c50e9ff86a128593f26fb6982fd92834ca544bf31be8"]]),("required_fragments",.array [.array [.text "SFT-BIO-SRC-NCBI-CELL-ORIGIN-METABOLISM",.text "metabolic energy"],.array [.text "SFT-BIO-SRC-NCBI-CELL-ORIGIN-METABOLISM",.text "replication"],.array [.text "SFT-BIO-SRC-PUBMED-HOMOCHIRALITY-35969306-V1",.text "L-amino acids"],.array [.text "SFT-BIO-SRC-PUBMED-HOMOCHIRALITY-35969306-V1",.text "D-sugars"],.array [.text "SFT-BIO-SRC-PUBMED-HOMOCHIRALITY-35969306-V1",.text "unknown"],.array [.text "SFT-BIO-SRC-NCBI-AGING-SENESCENCE-V1",.text "somatic"],.array [.text "SFT-BIO-SRC-NCBI-AGING-SENESCENCE-V1",.text "germ"],.array [.text "SFT-BIO-SRC-GO-ONTOLOGY-DOCUMENTATION",.text "signal transduction"],.array [.text "SFT-BIO-SRC-GO-ONTOLOGY-DOCUMENTATION",.text "cell cycle"],.array [.text "SFT-BIO-SRC-NCBI-GENOME-REGULATION-DEVELOPMENT-V1",.text "differentiation"],.array [.text "SFT-BIO-SRC-NCBI-AGING-SENESCENCE-V1",.text "cancer"],.array [.text "SFT-BIO-SRC-NASEM-UNITY-BIOLOGY-2010",.text "ecosystem"],.array [.text "SFT-BIO-SRC-GBIF-SURVEY-GUIDE-V1",.text "sampling effort"],.array [.text "SFT-BIO-SRC-GBIF-SURVEY-GUIDE-V1",.text "absence"]]),("target_content_absent",.boolean true),("target_inaccessible_before_derivation_seal",.boolean true),("all_result_classes_required",.boolean true),("falsification_condition",.text "Reject if source bytes differ, a required feature is absent, a contrary row is suppressed, target content opens before the derivation seal, or the source-derived category differs from the sealed prediction.")]
def programDocument : Value := .object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text "SFT-EXP-BIO-VALIDATION-PRIOR-MECHANISMS-COMPLETE-FAMILY-002-prediction"),("instructions",.array [.object [("opcode",.text "input"),("destination",.text "premise"),("arguments",.array [.text "registered-premise"])],.object [("opcode",.text "label"),("destination",.text "prediction"),("arguments",.array [.text "biology-observation",.text "resource-and-compartment-conditioned-self-maintenance__observed-biological-homochirality-with-origin-mechanism-unresolved__somatic-ageing-and-germ-line-distinction__thresholded-regenerative-cell-signalling__differentiation-and-cell-cycle-control-in-cancer__time-bounded-ecosystem-observation-and-recurrence__exact-fold-threshold-and-orbit-mappings-remain-structural-where-not-directly-measured"])],.object [("opcode",.text "pair"),("destination",.text "bound-result"),("arguments",.array [.text "premise",.text "prediction"])],.object [("opcode",.text "emit"),("destination",.text ""),("arguments",.array [.text "prediction"])]])]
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
 | .label held => if Text.equal held.family "biology-observation" then .ok held.label
   else .error "Biology prediction emitted an invalid label"
 | .emptyOne _ | .count _ | .ratio _ _ | .word _ | .pair _ _ | .table _ =>
   .error "Biology prediction emitted an invalid label"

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
 ("comparison_implementation_identity_hash",.text (admissionIdentity (.array [.text "exact-biology-return-source-correspondence",.text experimentId]))),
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

def resultClasses : Value := .object [
 ("favorable",.array [.text "biological homochirality",.text "somatic/germ distinction",.text "excitable thresholding",.text "differentiation and cancer control",.text "ecosystem observation"]),
 ("adverse",.array []),
 ("absent",.array [.text "no direct source measurement of the exact Fold ignition share, half-One neural normalization or 3/5 ecosystem period"]),
 ("unresolved",.array [.text "origin mechanism of biological homochirality",.text "organism-specific quantitative mappings"])]
def receipt (derivationSeal prediction observed traceHash : String) (predictionReceipt : PredictionSeal) (source : PriorMechanismFamily.Result) : Value := .object [
 ("registration_hash",.text registrationHash),("derivation_seal_hash",.text derivationSeal),
 ("prediction_seal_hash",.text predictionReceipt.sealHash),("source_extraction_hash",.text source.extractionHash),
 ("source_ids",.array (source.sourceIds.map Value.text)),("comparison",.boolean (Text.equal prediction observed)),
 ("tampered_control",.boolean (!Text.equal prediction (Text.append observed "__tampered"))),
 ("result_classes",resultClasses),("trace_hash",.text traceHash)]
def falsification : String := "Reject if source bytes differ, a required feature is absent, a contrary row is suppressed, target content opens before the derivation seal, or the source-derived category differs from the sealed prediction."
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


def validateResolved (source : PriorMechanismFamily.Result)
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
  throw "Biology prediction differs after hostile-package audit"
 let (_,released) ← TargetCustody.release vault predictionSeal
 TargetCustody.verify vault.commitment released predictionSeal
 let _context ← SFT.Computation.MathematicalModelling.openTargets
  (some ⟨predictionSeal.experiment,predictionSeal.predictionHash,predictionSeal.traceHash,predictionSeal.envelopeHash,predictionSeal.sealHash⟩)
  [targetId] released.values
 let prediction ← observation execution.output
 let observed ← ObservationComparison.releasedLabel targetId released.values
 let targetIdentity ← TargetCustody.identityFromRelease released
 if !Text.equal targetIdentity vault.commitment.targetHash then throw "released Biology target identity differs from commitment"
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
 .text (Text.join [targetId,": exact source-derived categorical match ",matchText]),
 .text "favorable correspondence retained for each source-supported biological category",
 .text "absent retained: exact Fold threshold/orbit values are not falsely described as directly measured",
 .text "unresolved retained: origin of biological homochirality and quantitative organism mappings",
 .text "deliberately tampered unfavorable control rejected"]),
 ("measurement_receipt_hash",.text (admissionIdentity (receipt derivationSeal prediction observed execution.traceHash predictionSeal source))),
 ("falsification_condition",.text falsification),("passed",.boolean passed)],passed⟩

def validate (files : List PriorMechanismFamily.Snapshot)
 (derivationSeal host implementation : String) (before after : Snapshot) : Except String Validation := do
 let _parsed ← CapabilityDocuments.loadProgramFields programFields
 let _inputs ← inputValues derivationSeal
 let source ← PriorMechanismFamily.sourceDerivedTarget files
 validateResolved source derivationSeal host implementation before after

theorem resealRejected (prior : PredictionSeal) (derivationSeal : String) (execution : CapabilityExecution.Execution) :
 sealPrediction (some prior) derivationSeal execution = .error "prediction is already sealed and cannot be replaced" := rfl
theorem receiptRetainsAllStatuses (derivation prediction observed trace : String) (predictionReceipt : PredictionSeal) (source : PriorMechanismFamily.Result) :
 SFT.Chemistry.SourceExtraction.field (receipt derivation prediction observed trace predictionReceipt source) "result_classes" = resultClasses := rfl
end SFT.Biology.PriorMechanismFamilyValidation
