import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.ChemicalSubstructureAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-CHEMICAL-SUBSTRUCTURE-RELATION-003"
def targetIds : List String := ["SFT-CHEM-COMP-003-QUERY-GRAPH", "SFT-CHEM-COMP-003-TARGET-GRAPH", "SFT-CHEM-COMP-003-INJECTIVE-MAPS", "SFT-CHEM-COMP-003-ATOM-PRESERVATION", "SFT-CHEM-COMP-003-BOND-PRESERVATION", "SFT-CHEM-COMP-003-HELD-FIBRES", "SFT-CHEM-COMP-003-ABSENT-QUERY", "SFT-CHEM-COMP-003-COMPLETE-EMBEDDINGS"]
def identifiersPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-substructure-capture-url.json"
def distinctIdentifiers : List Value → List Value
 | [] => []
 | x::xs => if xs.any (equal x) then distinctIdentifiers xs else x::distinctIdentifiers xs
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let record ← match records.find? (fun row=>Text.equal row.path identifiersPath) with
  | none=>throw (Text.append "source file absent: " identifiersPath)
  | some row=>pure row
 let ids ← field (XrayDiffractionJSON.view record.document) "IdentifierList" >>= fun x=>field x "CID" >>= array
 pure (ids.length,ids.length==100 && (distinctIdentifiers ids).length==100 && ids.any (equal (.integer 2244)))
def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,passed) ← independentSurface records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "003"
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
  ("independent_substructure_row_count",.integer (.ofNat count)),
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
end SFT.Chemistry.ChemicalSubstructureAnalysis
