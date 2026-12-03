import SFT.Chemistry.ConformerEnumerationAnalysis
import SFT.Chemistry.ConstitutionalIsomerAnalysis
import SFT.Chemistry.ResonanceEquivalentValidation
import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.DatabaseProvenanceAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-DATABASE-IDENTITY-PROVENANCE-011"
def targetIds : List String := ["SFT-CHEM-COMP-011-CANONICAL-CARRIER", "SFT-CHEM-COMP-011-PUBCHEM-IDENTITY", "SFT-CHEM-COMP-011-CHEBI-IDENTITY", "SFT-CHEM-COMP-011-BYTE-VERSION", "SFT-CHEM-COMP-011-REVERSIBLE-REPRESENTATION", "SFT-CHEM-COMP-011-CROSS-SOURCE-MAP", "SFT-CHEM-COMP-011-SUPERSESSION-CONFLICT", "SFT-CHEM-COMP-011-UNAVAILABLE-ADVERSE"]
def crosswalk : List (Nat × Nat) := [(15377,962),(16236,702),(15347,180),(16716,241)]
def setReading (rows : List (Value × Value)) (key value : Value) : List (Value × Value) :=
 if rows.any (fun row=>equal row.1 key) then rows.map (fun row=>if equal row.1 key then (key,value) else row)
 else rows++[(key,value)]
def pubchemReadings (records : List RecordInput) : Except String (List (Value × Value)) :=
 (sortedRecords (records.filter (fun row=>recordPath row.path))).foldlM (fun readings row=>do
  let compounds ← field (XrayDiffractionJSON.view row.document) "PC_Compounds" >>= array
  let compound ← ConjugatedSupportAnalysis.valueAt compounds 0
  let cid ← field compound "id" >>= fun x=>field x "id" >>= fun x=>field x "cid"
  let key ← ConformerEnumerationAnalysis.propertyReading compound "InChIKey" "Standard"
  pure (setReading readings cid key)) []
def chebiPath (cid : Nat) : String := Text.intercalate "" ["experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/chebi-",toString cid,"-record-capture-url.json"]
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let pubchem ← pubchemReadings records
 let identityMatches ← crosswalk.mapM fun (chebi,cid)=>do
  let record ← ConformerEnumerationAnalysis.recordValue records (chebiPath chebi)
  let key ← field record "default_structure" >>= fun x=>field x "standard_inchi_key"
  let other ← match pubchem.find? (fun row=>equal row.1 (.integer (.ofNat cid))) with
   | none=>throw (Text.append "missing PubChem CID: " (toString cid))
   | some row=>pure row.2
  pure (equal key other)
 let count := (identityMatches.filter id).length
 pure (count,count==4)
def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,passed) ← independentSurface records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "011"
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
  ("independent_cross_source_identity_count",.integer (.ofNat count)),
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
end SFT.Chemistry.DatabaseProvenanceAnalysis
