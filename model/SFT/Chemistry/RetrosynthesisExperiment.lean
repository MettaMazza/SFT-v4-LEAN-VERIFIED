import SFT.Chemistry.RetrosynthesisEvidence
import SFT.Chemistry.NuclideCarrierAnalysis
import SFT.Physics.MolecularSpectroscopyMeasurement
namespace SFT.Chemistry.RetrosynthesisExperiment
open SFT.Host SFT.Host.Canonical
def claimId : String := "SFT-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016"
def experimentId : String := "SFT-EXP-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016"
def expectedLabel : String := "complete-retrosynthetic-graph-observable-and-preservation-vector"
def falsification : String := "The claim fails if more than one form survives; a split or tree is omitted or duplicated; a path does not exactly reconstruct the target; either complete IUPAC record, alternatives or incomplete-evidence disclosure is omitted; or an external route selects the graph."
def sourceIds : List String := ["IUPAC-M03804","IUPAC-M03804","IUPAC-M03804","IUPAC-M03804","IUPAC-R05174","IUPAC-R05174","IUPAC-R05174"]
def targetIds : List String := ["SFT-CHEM-ORG-016-MECH-COMPLETE","SFT-CHEM-ORG-016-MECH-INTERMEDIATES","SFT-CHEM-ORG-016-MECH-ALTERNATIVES","SFT-CHEM-ORG-016-MECH-INCOMPLETE","SFT-CHEM-ORG-016-PATH-MECHANISM","SFT-CHEM-ORG-016-PATH-TRAJECTORY","SFT-CHEM-ORG-016-PATH-STEPS"]
def snapshotHashes : List String := ["sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201","sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201","sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201","sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201","sha256:3ea227936feb3b0940dbffb3b76e54f47d9f0bfe06cb8d111343a07737ab85a3","sha256:3ea227936feb3b0940dbffb3b76e54f47d9f0bfe06cb8d111343a07737ab85a3","sha256:3ea227936feb3b0940dbffb3b76e54f47d9f0bfe06cb8d111343a07737ab85a3"]
def predictionDocument : Value := .object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text "SFT-EXP-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016-prediction"),("instructions",.array [.object [("opcode",.text "input"),("destination",.text "premise"),("arguments",.array [.text "registered-premise"])],.object [("opcode",.text "label"),("destination",.text "prediction"),("arguments",.array [.text "chemical-observation",.text "complete-retrosynthetic-graph-observable-and-preservation-vector"])],.object [("opcode",.text "pair"),("destination",.text "bound-result"),("arguments",.array [.text "premise",.text "prediction"])],.object [("opcode",.text "emit"),("destination",.text ""),("arguments",.array [.text "prediction"])]])]
def registration : Value := .object [("experiment_id",.text "SFT-EXP-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016"),("claim_id",.text "SFT-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016"),("provenance",.text "observational_derivation"),("frozen_relation",.text "complete-held-target-carrier__every-positive-binary-split-generated__recursive-decomposition-to-One-leaves__finite-acyclic-unique-tree-census__every-edge-has-exact-forward-inverse__all-generated-paths-forward-reconstruct-target__value-free-graph-sealed-before-comparison__fresh-occurrence-successor-generates-all-new-splits"),("target_references",.array [.array [.text "SFT-CHEM-ORG-016-MECH-COMPLETE",.text "IUPAC-M03804",.text "complete mechanism description",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-m03804.json",.text "sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201"],.array [.text "SFT-CHEM-ORG-016-MECH-INTERMEDIATES",.text "IUPAC-M03804",.text "intermediates products transition states",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-m03804.json",.text "sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201"],.array [.text "SFT-CHEM-ORG-016-MECH-ALTERNATIVES",.text "IUPAC-M03804",.text "alternative mechanisms retained",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-m03804.json",.text "sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201"],.array [.text "SFT-CHEM-ORG-016-MECH-INCOMPLETE",.text "IUPAC-M03804",.text "incomplete evidence disclosed",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-m03804.json",.text "sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201"],.array [.text "SFT-CHEM-ORG-016-PATH-MECHANISM",.text "IUPAC-R05174",.text "mechanism synonym",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-r05174.json",.text "sha256:3ea227936feb3b0940dbffb3b76e54f47d9f0bfe06cb8d111343a07737ab85a3"],.array [.text "SFT-CHEM-ORG-016-PATH-TRAJECTORY",.text "IUPAC-R05174",.text "potential-energy trajectory",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-r05174.json",.text "sha256:3ea227936feb3b0940dbffb3b76e54f47d9f0bfe06cb8d111343a07737ab85a3"],.array [.text "SFT-CHEM-ORG-016-PATH-STEPS",.text "IUPAC-R05174",.text "synthetic-step sequence",.text "experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-r05174.json",.text "sha256:3ea227936feb3b0940dbffb3b76e54f47d9f0bfe06cb8d111343a07737ab85a3"]]),("observation_registry_path",.text "experiments/external_sources/chemistry/org_016_target_identities_v1.json"),("prediction_program",.object [("schema",.text "sft-v3-fold-program/1"),("program_id",.text "SFT-EXP-CHEM-RETROSYNTHETIC-DECOMPOSITION-RECONSTRUCTION-016-prediction"),("instructions",.array [.object [("opcode",.text "input"),("destination",.text "premise"),("arguments",.array [.text "registered-premise"])],.object [("opcode",.text "label"),("destination",.text "prediction"),("arguments",.array [.text "chemical-observation",.text "complete-retrosynthetic-graph-observable-and-preservation-vector"])],.object [("opcode",.text "pair"),("destination",.text "bound-result"),("arguments",.array [.text "premise",.text "prediction"])],.object [("opcode",.text "emit"),("destination",.text ""),("arguments",.array [.text "prediction"])]])]),("sealed_consequence_label",.text "complete-retrosynthetic-graph-observable-and-preservation-vector"),("falsification_condition",.text "The claim fails if more than one form survives; a split or tree is omitted or duplicated; a path does not exactly reconstruct the target; either complete IUPAC record, alternatives or incomplete-evidence disclosure is omitted; or an external route selects the graph."),("development_observation_disclosed",.boolean true),("observation_may_have_informed_question_and_candidate_relation",.boolean true),("not_claimed_as_unknown-target_forward_prediction",.boolean true),("external_target_api_absent_from_candidate_generator_and_eliminator",.boolean true),("target_content_inaccessible_to_prediction_execution",.boolean true),("comparison_implementation_inaccessible_to_prediction_execution",.boolean true),("all_rows_required",.boolean true)]
def programFields : List (String × Value) := match predictionDocument with
 | .object fs => fs
 | .null | .text _ | .boolean _ | .integer _ | .array _ => []
def labelValue (family label : String) : Value := .object [("family",.text family),("label",.text label)]
def envelope (registrationHash derivationSeal : String) : Value := .object [
 ("experiment_id",.text experimentId),
 ("registered_inputs",.object [("registered-premise",.text (identity (labelValue "sealed-derivation" derivationSeal)))]),
 ("withheld_target_ids",.array (targetIds.map Value.text)),("frozen_relation_hash",.text derivationSeal),
 ("experiment_registration_hash",.text registrationHash)]
def dimensions : List (String × List (String × Bool)) := [("target",[("selected-target-fragment",false),("complete-held-target-carrier",true)]),("cuts",[("chosen-disconnection-only",false),("every-positive-binary-split-generated",true)]),("recursion",[("one-step-retrosynthetic-story",false),("recursive-decomposition-to-One-leaves",true)]),("graph",[("cyclic-or-duplicate-search",false),("finite-acyclic-unique-tree-census",true)]),("forward",[("unverified-plausible-route",false),("every-edge-has-exact-forward-inverse",true)]),("paths",[("successful-route-only",false),("all-generated-paths-forward-reconstruct-target",true)]),("observation",[("external-mechanism-selects-tree",false),("value-free-graph-sealed-before-comparison",true)]),("extension",[("fixed-depth-exception",false),("fresh-occurrence-successor-generates-all-new-splits",true)])]
def distinct (xs : List String) : Bool := (xs.foldl (fun acc x => if acc.any (Text.equal x) then acc else x::acc) []).length == xs.length
def validateSpec : Except String Unit := do
 if !(Text.chars "SFT-CHEM-").isPrefixOf (Text.chars claimId) then throw "empirical Chemistry claim identity is invalid"
 if !(Text.chars "SFT-EXP-CHEM-").isPrefixOf (Text.chars experimentId) then throw "empirical Chemistry experiment identity is invalid"
 if RetrosynthesisEvidence.dependencies.isEmpty || dimensions.length != 8 || targetIds.isEmpty then
  throw "empirical Chemistry law lacks dependencies, eight dimensions or targets"
 if !distinct (dimensions.map Prod.fst) then throw "empirical Chemistry law contains duplicate dimensions"
 let _ ← dimensions.mapM fun d => do
  if d.2.length != 2 then throw "each Chemistry dimension must exhaust two registered forms"
  if (d.2.filter Prod.snd).length != 1 then throw "dimension requires one preserving form"
 if (NuclideCarrierSurface.trimLine (Text.chars expectedLabel)).isEmpty || (NuclideCarrierSurface.trimLine (Text.chars falsification)).isEmpty then
  throw "Chemistry prediction or falsification condition is missing"
 if !distinct targetIds then throw "Chemistry target identities are duplicated"
 if !(snapshotHashes.all fun h => (Text.chars "sha256:").isPrefixOf (Text.chars h)) then throw "Chemistry target snapshot identity is invalid"
 let witnessRows ← Retrosynthesis.witnesses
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
def completenessCertificate : String := identity (.array [.text claimId,.array (targetIds.map Value.text),.integer 5,.integer 14,.text "complete-held-target-carrier__every-positive-binary-split-generated__recursive-decomposition-to-One-leaves__finite-acyclic-unique-tree-census__every-edge-has-exact-forward-inverse__all-generated-paths-forward-reconstruct-target__value-free-graph-sealed-before-comparison__fresh-occurrence-successor-generates-all-new-splits"])
end SFT.Chemistry.RetrosynthesisExperiment
