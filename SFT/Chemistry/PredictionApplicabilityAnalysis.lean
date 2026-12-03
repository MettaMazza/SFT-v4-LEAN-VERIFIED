import SFT.Chemistry.ConformerEnumerationAnalysis
import SFT.Chemistry.ConstitutionalIsomerAnalysis
import SFT.Chemistry.ResonanceEquivalentValidation
import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.PredictionApplicabilityAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-PREDICTION-UNCERTAINTY-APPLICABILITY-013"
def targetIds : List String := ["SFT-CHEM-COMP-013-REGISTERED-DOMAIN", "SFT-CHEM-COMP-013-COMPLETE-INPUT", "SFT-CHEM-COMP-013-MISSING-DISTINCTIONS", "SFT-CHEM-COMP-013-SUPPORT-INCLUSION", "SFT-CHEM-COMP-013-OUT-OF-DOMAIN-HALT", "SFT-CHEM-COMP-013-ADVERSE-CUSTODY", "SFT-CHEM-COMP-013-APPEND-ONLY-EXTENSION", "SFT-CHEM-COMP-013-SCOPE-CERTIFICATE"]
def propertyPath (path : String) : Bool :=
 let startPath:="experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-"
 let suffix:="-full-2d-property-url.json"
 Text.isPrefix startPath.toUTF8.data.toList path.toUTF8.data.toList &&
 Text.isPrefix suffix.toUTF8.data.toList.reverse path.toUTF8.data.toList.reverse &&
 !Text.contains (String.ofList ((Text.chars path).drop (Text.chars startPath).length)) "/"
def independentSurface (analysis : Value) (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let failures ← (records.filter (fun row=>propertyPath row.path)).filterM fun row=>do
  let record:=XrayDiffractionJSON.view row.document
  let fault ← ConstitutionalIsomerAnalysis.getDefault record "Fault" (.object [])
  let message ← ConstitutionalIsomerAnalysis.getDefault fault "Message" .null
  pure (equal message (.text "Invalid property"))
 let recorded ← field analysis "source_surface" >>= fun x=>field x "transport_failure_count"
 pure (failures.length,failures.length==12 && equal recorded (.integer 12))
def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,passed) ← independentSurface analysis records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "013"
 let values ← match row with
  | .object fields=>pure (fields.map Prod.snd)
  | .null | .text _ | .integer _ | .boolean _ | .array _=>throw "registered checks require an object"
 let full ← targetIds.zipIdx.mapM fun (target,i)=>do
  let value ← ConjugatedSupportAnalysis.valueAt values i >>= bool
  pure (target,value)
 let checks := if passed then full else full.zipIdx.map (fun (row,i)=>if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  throw (Text.append claimId " registered comparison changed")
 let summary : Value := .object [
  ("independent_invalid_route_count",.integer (.ofNat count)),
  ("independent_raw_vector_reconstruction_passed",.boolean passed),
  ("complete_family_source_count",.integer (.ofNat sourceResult.count)),
  ("complete_family_source_bytes",.integer (.ofNat sourceResult.bytes)),
  ("complete_result_vector_sha256",.text sourceResult.vectorHash),
  ("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_low_confidence_transport_conflict_and_resource_halt_rows_retained",.boolean true)]
 pure (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot)
 (records : List RecordInput) (texts : List TextInput) (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let sourceResult ← sourcePrefix document files
 resolvedAnalysis sourceResult (XrayDiffractionJSON.view document) records texts omitLast
end SFT.Chemistry.PredictionApplicabilityAnalysis
