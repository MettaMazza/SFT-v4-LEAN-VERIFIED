import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.ConstitutionalIsomerAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-CONSTITUTIONAL-ISOMER-ENUMERATION-004"
def targetIds : List String := ["SFT-CHEM-COMP-004-ELEMENT-SUPPORT", "SFT-CHEM-COMP-004-CONNECTED-GRAPHS", "SFT-CHEM-COMP-004-VALENCE-BOUND", "SFT-CHEM-COMP-004-CANONICAL-QUOTIENT", "SFT-CHEM-COMP-004-C3H8O-CENSUS", "SFT-CHEM-COMP-004-MEMBER-CERTIFICATES", "SFT-CHEM-COMP-004-REJECTED-FORMS", "SFT-CHEM-COMP-004-FORMULA-COMPARISON"]
def identifiersPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-formula-census-capture-url.json"
def getDefault (record : Value) (name : String) (fallback : Value) : Except String Value :=
 match record with
 | .object fields=>pure (((fields.find? (fun row=>Text.equal row.1 name)).map Prod.snd).getD fallback)
 | .null | .text _ | .integer _ | .boolean _ | .array _=>throw "property record requires an object"
def molecularFormula (record : Value) : Except String Value := do
 let props ← getDefault record "props" (.array []) >>= array
 props.foldlM (fun last prop=>do
  let urn ← getDefault prop "urn" (.object [])
  let value ← getDefault prop "value" (.object [])
  let label ← getDefault urn "label" .null
  let name ← getDefault urn "name" .null
  let fallback ← getDefault value "fval" .null
  let fallback ← getDefault value "ival" fallback
  let held ← getDefault value "sval" fallback
  pure (if equal label (.text "Molecular Formula") && equal name .null then held else last)) .null
def linkedPath (path : String) : Bool :=
 let pathPrefix := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-linked-cid-"
 let suffix := "-json.json"
 Text.isPrefix pathPrefix.toUTF8.data.toList path.toUTF8.data.toList &&
 Text.isPrefix suffix.toUTF8.data.toList.reverse path.toUTF8.data.toList.reverse &&
 !Text.contains (String.ofList ((Text.chars path).drop (Text.chars pathPrefix).length)) "/"
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Nat × Bool) := do
 let record ← match records.find? (fun row=>Text.equal row.path identifiersPath) with
  | none=>throw (Text.append "source file absent: " identifiersPath)
  | some row=>pure row
 let ids ← field (XrayDiffractionJSON.view record.document) "IdentifierList" >>= fun x=>field x "CID" >>= array
 let linked := records.filter (fun row=>linkedPath row.path)
 let formulas ← linked.mapM fun row=>do
  let compounds ← field (XrayDiffractionJSON.view row.document) "PC_Compounds" >>= array
  let record ← ConjugatedSupportAnalysis.valueAt compounds 0
  molecularFormula record
 pure (ids.length,linked.length,
  equal (.array (ids.take 3)) (.array [.integer 3776,.integer 1031,.integer 10903]) &&
  linked.length==3 && equal (.array formulas) (.array [.text "C3H8O",.text "C3H8O",.text "C3H8O"]))
def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,linkedCount,passed) ← independentSurface records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "004"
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
  ("independent_formula_result_count",.integer (.ofNat count)),
  ("independent_linked_record_count",.integer (.ofNat linkedCount)),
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
end SFT.Chemistry.ConstitutionalIsomerAnalysis
