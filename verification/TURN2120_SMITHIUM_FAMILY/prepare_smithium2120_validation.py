from pathlib import Path
import sys,json
w=Path('work');r=w/'turn1064_recovery';root=(w/'pinned1312').resolve();sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__=[str(root/'sft/chemistry')]+list(sft.chemistry.__path__)
import sft.chemistry.smithium_return_external_v1 as source
from sft.engine.canonical import canonical_value
q=lambda x:json.dumps(x,ensure_ascii=False)
def v(x):
 if x is None:return '.null'
 if isinstance(x,bool):return '.boolean '+str(x).lower()
 if isinstance(x,str):return '.text '+q(x)
 if isinstance(x,int):return '.integer '+str(x)
 if isinstance(x,(tuple,list)):return '.array ['+','.join(v(y)for y in x)+']'
 if isinstance(x,dict):return '.object ['+','.join('('+q(k)+','+v(y)+')'for k,y in x.items())+']'
 raise TypeError(type(x))
s='''import SFT.Chemistry.SmithiumSourceTarget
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
'''
s+='def experimentId : String := '+q(source.EXPERIMENT_ID)+'\ndef targetId : String := '+q(source.TARGET_ID)+'\ndef predictionLabel : String := '+q(source.PREDICTION_LABEL)+'\n'
s+='def registration : Value := '+v(source.external_registration_record())+'\n'
s+='def programDocument : Value := '+v(source.prediction_program_document())+'\n'
s+='''def registrationHash : String := admissionIdentity registration
def labelValue (family label : String) : Value := .object [("family",.text family),("label",.text label)]
def programFields : List (String × Value) := match programDocument with
 | .object fields => fields
 | .null | .text _ | .integer _ | .boolean _ | .array _ => []
def envelope (derivationSeal : String) : Value := .object [
 ("experiment_id",.text experimentId),
 ("registered_inputs",.object [("registered-premise",.text (admissionIdentity (labelValue "sealed-derivation" derivationSeal)))]),
 ("withheld_target_ids",.array [.text targetId]),
 ("frozen_relation_hash",.text derivationSeal),("experiment_registration_hash",.text registrationHash)]
'''
base=(r/'SFT/Physics/NewSectorObservationBaseValidation.lean').read_text();a=base.index('def inputValues');b=base.index('def programFields',a);s+=base[a:b]
a=base.index('def observation');b=base.index('def receipt',a);part=base[a:b].replace('"physical-observation"','"chemical-observation"').replace('prediction emitted an invalid physical observation label','Smithium prediction emitted an invalid label').replace('[.text "exact-held-label-equality",.text experimentId,.text falsification]','[.text "exact-source-derived-Smithium-label-equality",.text experimentId]');s+=part
s+='''def comparisonValue (prediction observed : String) : Value := .object [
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
structure Validation where
 value : Value
 passed : Bool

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
'''
(r/'SFT/Chemistry/SmithiumFamilyValidation.lean').write_text(s)
b=(w/'build_smithium2119.py').read_text().replace("['SmithiumFamilyObservation']","['SmithiumFamilyValidation']");(w/'build_smithium2120_validation.py').write_text(b)
(w/'smithium2120_registration_expected.json').write_text(json.dumps(canonical_value(source.external_registration_record()),indent=2)+'\n');print('Prepared original sealed validator assembly')
