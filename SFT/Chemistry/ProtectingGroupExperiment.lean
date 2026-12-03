import SFT.Chemistry.ProtectingGroupEvidence
import SFT.Chemistry.NuclideCarrierAnalysis
import SFT.Physics.MolecularSpectroscopyMeasurement
namespace SFT.Chemistry.ProtectingGroupExperiment
open SFT.Host SFT.Host.Canonical
def claimId : String := "SFT-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015"
def experimentId : String := "SFT-EXP-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015"
def expectedLabel : String := "complete-protection-deprotection-observable-and-preservation-vector"
def falsification : String := "The claim fails if more than one form survives; carrier, target, protector, protected interval or exact endpoint is lost; endpoint absence is numerical; either complete IUPAC record or its narrow scope is omitted; or an external phrase selects the native law."
def sourceIds : List String := ["IUPAC-09560","IUPAC-09560","IUPAC-09560","IUPAC-09466","IUPAC-09466"]
def targetIds : List String := ["SFT-CHEM-ORG-015-PROTECT-TEMPORARY","SFT-CHEM-ORG-015-PROTECT-TRANSFORM","SFT-CHEM-ORG-015-PROTECT-CHALLENGE","SFT-CHEM-ORG-015-DEPROTECT-REMOVAL","SFT-CHEM-ORG-015-DEPROTECT-SCOPE"]
def snapshotHashes : List String := ["sha256:b2fad3b9d173988485096e13f5385b4f19e0b1be2bae0ed8c4b89e6e922f2712","sha256:b2fad3b9d173988485096e13f5385b4f19e0b1be2bae0ed8c4b89e6e922f2712","sha256:b2fad3b9d173988485096e13f5385b4f19e0b1be2bae0ed8c4b89e6e922f2712","sha256:943eafca8aae28d1169771bb9db93bf1c2182b8a05130fadfb0d4bf079158c55","sha256:943eafca8aae28d1169771bb9db93bf1c2182b8a05130fadfb0d4bf079158c55"]
def predictionDocument : Value := .object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text "SFT-EXP-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015-prediction"),("instructions",.array [.object [("opcode",.text "input"),("destination",.text "premise"),("arguments",.array [.text "registered-premise"])],.object [("opcode",.text "label"),("destination",.text "prediction"),("arguments",.array [.text "chemical-observation",.text "complete-protection-deprotection-observable-and-preservation-vector"])],.object [("opcode",.text "pair"),("destination",.text "bound-result"),("arguments",.array [.text "premise",.text "prediction"])],.object [("opcode",.text "emit"),("destination",.text ""),("arguments",.array [.text "prediction"])]])]
def registration : Value := .object [("experiment_id",.text "SFT-EXP-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015"),("claim_id",.text "SFT-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015"),("provenance",.text "observational_derivation"),("frozen_relation",.text "complete-retained-functional-carrier__held-target-function-identity__temporary-exact-functional-transform__one-retained-protecting-support__held-state-unchanged-under-declared-challenge__exact-source-function-restoration__endpoint-protector-absence-is-EmptyOne__fresh-carrier-successor-preserves-cycle"),("target_references",.array [.array [.text "SFT-CHEM-ORG-015-PROTECT-TEMPORARY",.text "IUPAC-09560",.text "temporary use",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-09560.json",.text "sha256:b2fad3b9d173988485096e13f5385b4f19e0b1be2bae0ed8c4b89e6e922f2712"],.array [.text "SFT-CHEM-ORG-015-PROTECT-TRANSFORM",.text "IUPAC-09560",.text "reactive group transformed",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-09560.json",.text "sha256:b2fad3b9d173988485096e13f5385b4f19e0b1be2bae0ed8c4b89e6e922f2712"],.array [.text "SFT-CHEM-ORG-015-PROTECT-CHALLENGE",.text "IUPAC-09560",.text "does not react under declared conditions",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-09560.json",.text "sha256:b2fad3b9d173988485096e13f5385b4f19e0b1be2bae0ed8c4b89e6e922f2712"],.array [.text "SFT-CHEM-ORG-015-DEPROTECT-REMOVAL",.text "IUPAC-09466",.text "protecting group removal",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-09466.json",.text "sha256:943eafca8aae28d1169771bb9db93bf1c2182b8a05130fadfb0d4bf079158c55"],.array [.text "SFT-CHEM-ORG-015-DEPROTECT-SCOPE",.text "IUPAC-09466",.text "narrow polymeric-resist scope retained",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-09466.json",.text "sha256:943eafca8aae28d1169771bb9db93bf1c2182b8a05130fadfb0d4bf079158c55"]]),("observation_registry_path",.text "experiments/external_sources/chemistry/org_015_target_identities_v1.json"),("prediction_program",.object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text "SFT-EXP-CHEM-PROTECTING-GROUP-REVERSIBLE-STATE-015-prediction"),("instructions",.array [.object [("opcode",.text "input"),("destination",.text "premise"),("arguments",.array [.text "registered-premise"])],.object [("opcode",.text "label"),("destination",.text "prediction"),("arguments",.array [.text "chemical-observation",.text "complete-protection-deprotection-observable-and-preservation-vector"])],.object [("opcode",.text "pair"),("destination",.text "bound-result"),("arguments",.array [.text "premise",.text "prediction"])],.object [("opcode",.text "emit"),("destination",.text ""),("arguments",.array [.text "prediction"])]])]),("sealed_consequence_label",.text "complete-protection-deprotection-observable-and-preservation-vector"),("falsification_condition",.text "The claim fails if more than one form survives; carrier, target, protector, protected interval or exact endpoint is lost; endpoint absence is numerical; either complete IUPAC record or its narrow scope is omitted; or an external phrase selects the native law."),("development_observation_disclosed",.boolean true),("observation_may_have_informed_question_and_candidate_relation",.boolean true),("not_claimed_as_unknown-target_forward_prediction",.boolean true),("external_target_api_absent_from_candidate_generator_and_eliminator",.boolean true),("target_content_inaccessible_to_prediction_execution",.boolean true),("comparison_implementation_inaccessible_to_prediction_execution",.boolean true),("all_rows_required",.boolean true)]
def programFields : List (String × Value) := match predictionDocument with
 | .object fs => fs
 | .null | .text _ | .boolean _ | .integer _ | .array _ => []
def labelValue (family label : String) : Value := .object [("family",.text family),("label",.text label)]
def envelope (registrationHash derivationSeal : String) : Value := .object [
 ("experiment_id",.text experimentId),
 ("registered_inputs",.object [("registered-premise",.text (identity (labelValue "sealed-derivation" derivationSeal)))]),
 ("withheld_target_ids",.array (targetIds.map Value.text)),("frozen_relation_hash",.text derivationSeal),
 ("experiment_registration_hash",.text registrationHash)]
def dimensions : List (String × List (String × Bool)) := [("carrier",[("reactive-fragment-only",false),("complete-retained-functional-carrier",true)]),("target",[("named-group-assumption",false),("held-target-function-identity",true)]),("transform",[("permanent-or-erasing-change",false),("temporary-exact-functional-transform",true)]),("protector",[("free-or-discarded-protector",false),("one-retained-protecting-support",true)]),("challenge",[("unverified-inertness-story",false),("held-state-unchanged-under-declared-challenge",true)]),("restore",[("approximate-or-renamed-endpoint",false),("exact-source-function-restoration",true)]),("absence",[("protector-equals-numerical-zero",false),("endpoint-protector-absence-is-EmptyOne",true)]),("extension",[("molecule-specific-exception",false),("fresh-carrier-successor-preserves-cycle",true)])]
def distinct (xs : List String) : Bool := (xs.foldl (fun acc x => if acc.any (Text.equal x) then acc else x::acc) []).length == xs.length
def validateSpec : Except String Unit := do
 if !(Text.chars "SFT-CHEM-").isPrefixOf (Text.chars claimId) then throw "empirical Chemistry claim identity is invalid"
 if !(Text.chars "SFT-EXP-CHEM-").isPrefixOf (Text.chars experimentId) then throw "empirical Chemistry experiment identity is invalid"
 if ProtectingGroupEvidence.dependencies.isEmpty || dimensions.length != 8 || targetIds.isEmpty then
  throw "empirical Chemistry law lacks dependencies, eight dimensions or targets"
 if !distinct (dimensions.map Prod.fst) then throw "empirical Chemistry law contains duplicate dimensions"
 let _ ← dimensions.mapM fun d => do
  if d.2.length != 2 then throw "each Chemistry dimension must exhaust two registered forms"
  if (d.2.filter Prod.snd).length != 1 then throw "dimension requires one preserving form"
 if (NuclideCarrierSurface.trimLine (Text.chars expectedLabel)).isEmpty || (NuclideCarrierSurface.trimLine (Text.chars falsification)).isEmpty then
  throw "Chemistry prediction or falsification condition is missing"
 if !distinct targetIds then throw "Chemistry target identities are duplicated"
 if !(snapshotHashes.all fun h => (Text.chars "sha256:").isPrefixOf (Text.chars h)) then throw "Chemistry target snapshot identity is invalid"
 let witnessRows ← ProtectingGroup.witnesses
 if !(witnessRows.all id) then throw "Chemistry operational witness failed"
 return ()
#print axioms claimId
#print axioms experimentId
#print axioms expectedLabel
#print axioms falsification
#print axioms sourceIds
#print axioms targetIds
#print axioms snapshotHashes
#print axioms predictionDocument
#print axioms registration
#print axioms programFields
#print axioms labelValue
#print axioms envelope
#print axioms dimensions
#print axioms distinct
#print axioms validateSpec
def completenessCertificate : String := identity (.array [.text claimId,.array (targetIds.map Value.text),.text "complete-retained-functional-carrier__held-target-function-identity__temporary-exact-functional-transform__one-retained-protecting-support__held-state-unchanged-under-declared-challenge__exact-source-function-restoration__endpoint-protector-absence-is-EmptyOne__fresh-carrier-successor-preserves-cycle"])
end SFT.Chemistry.ProtectingGroupExperiment
