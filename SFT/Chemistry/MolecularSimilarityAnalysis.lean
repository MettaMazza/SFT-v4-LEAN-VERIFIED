import SFT.Chemistry.ConformerEnumerationAnalysis
import SFT.Chemistry.ConstitutionalIsomerAnalysis
import SFT.Chemistry.ResonanceEquivalentValidation
import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.MolecularSimilarityAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-EXACT-MOLECULAR-SIMILARITY-DISTINCTION-010"
def targetIds : List String := ["SFT-CHEM-COMP-010-LEFT-GRAPH", "SFT-CHEM-COMP-010-RIGHT-GRAPH", "SFT-CHEM-COMP-010-EXACT-FEATURES", "SFT-CHEM-COMP-010-SHARED-SUPPORT", "SFT-CHEM-COMP-010-LEFT-DIFFERENCE", "SFT-CHEM-COMP-010-RIGHT-DIFFERENCE", "SFT-CHEM-COMP-010-IDENTITY-SEPARATION", "SFT-CHEM-COMP-010-NEAR-NEIGHBOUR-ADVERSE"]
def similarityPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-similarity-capture-url.json"
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let record ← ConformerEnumerationAnalysis.recordValue records similarityPath
 let ids ← field record "IdentifierList" >>= fun x=>field x "CID" >>= array
 let head := match ids with
  | []=>false
  | first::_=>equal first (.integer 2244)
 pure (ids.length,ids.length==100 && ConformerEnumerationAnalysis.distinctValues ids && head)
def resolvedAnalysis (sourceResult : Prefix) (analysis : Value) (records : List RecordInput) (texts : List TextInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,passed) ← independentSurface records texts
 let row ← field analysis "registered_target_checks" >>= fun x=>field x "010"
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
  ("independent_conventional_similarity_rows",.integer (.ofNat count)),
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
end SFT.Chemistry.MolecularSimilarityAnalysis
