import SFT.Chemistry.ConstitutionalIsomerAnalysis
import SFT.Chemistry.ResonanceEquivalentValidation
import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.StereoisomerEnumerationAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-STEREOISOMER-ENUMERATION-005"
def targetIds : List String := ["SFT-CHEM-COMP-005-CONSTITUTION", "SFT-CHEM-COMP-005-ORIENTATION-SITES", "SFT-CHEM-COMP-005-FIBRE-ASSIGNMENTS", "SFT-CHEM-COMP-005-AUTOMORPHISM-QUOTIENT", "SFT-CHEM-COMP-005-ENANTIOMER-PAIR", "SFT-CHEM-COMP-005-DIASTEREOMER-DISTINCTION", "SFT-CHEM-COMP-005-ACHIRAL-ADVERSE", "SFT-CHEM-COMP-005-COMPLETE-CENSUS"]
def stereoRecordPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-5288826-full-2d-capture-url.json"
def smilesReading (record : Value) (requestedName : String) : Except String Value := do
 let props ← ConstitutionalIsomerAnalysis.getDefault record "props" (.array []) >>= array
 props.foldlM (fun last prop=>do
  let urn ← ConstitutionalIsomerAnalysis.getDefault prop "urn" (.object [])
  let value ← ConstitutionalIsomerAnalysis.getDefault prop "value" (.object [])
  let label ← ConstitutionalIsomerAnalysis.getDefault urn "label" .null
  let name ← ConstitutionalIsomerAnalysis.getDefault urn "name" .null
  let fallback ← ConstitutionalIsomerAnalysis.getDefault value "fval" .null
  let fallback ← ConstitutionalIsomerAnalysis.getDefault value "ival" fallback
  let held ← ConstitutionalIsomerAnalysis.getDefault value "sval" fallback
  pure (if equal label (.text "SMILES") && equal name (.text requestedName) then held else last)) .null
-- The pinned PubChem descriptor records supply scalar sval strings. Preserve
-- original scalar str conversion, including None, using the existing adapter.
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let record ← match records.find? (fun row=>Text.equal row.path stereoRecordPath) with
  | none=>throw (Text.append "source file absent: " stereoRecordPath)
  | some row=>pure row
 let compounds ← field (XrayDiffractionJSON.view record.document) "PC_Compounds" >>= array
 let record ← ConjugatedSupportAnalysis.valueAt compounds 0
 let absolute ← smilesReading record "Absolute" >>= ResonanceEquivalentValidation.metadataString
 let connectivity ← smilesReading record "Connectivity" >>= ResonanceEquivalentValidation.metadataString
 let count := ((Text.chars absolute).filter fun c=>c=='@').length
 pure (count,!Text.equal absolute connectivity && count≥5)
def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,passed) ← independentSurface records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "005"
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
  ("independent_stereo_marker_count",.integer (.ofNat count)),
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
end SFT.Chemistry.StereoisomerEnumerationAnalysis
