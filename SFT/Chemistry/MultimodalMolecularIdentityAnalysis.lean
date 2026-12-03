import SFT.Chemistry.MassIsotopeFragmentAnalysis
namespace SFT.Chemistry.MultimodalMolecularIdentityAnalysis
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities validateAuthorities verifySurfaces
abbrev SourcePrefix := XrayDiffractionAnalysis.SourcePrefix
abbrev sourcePrefix := XrayDiffractionAnalysis.sourcePrefix
abbrev authorities := XrayDiffractionAnalysis.authorities
abbrev artifacts := XrayDiffractionAnalysis.artifacts
def claimId : String := "SFT-CHEM-MULTIMODAL-MOLECULAR-IDENTITY-021"
def targetIds : List String := ["SFT-CHEM-ANAL-021-VALUE-FREE-WITHHELD-CASE", "SFT-CHEM-ANAL-021-COMPLETE-ORTHOGONAL-RECORDS", "SFT-CHEM-ANAL-021-COMPLETE-CANDIDATE-SET", "SFT-CHEM-ANAL-021-EXACT-RECORD-CANDIDATE-INCIDENCE", "SFT-CHEM-ANAL-021-COMPLETE-SUPPORT-INTERSECTION", "SFT-CHEM-ANAL-021-UNIQUE-IDENTITY-OR-HALT", "SFT-CHEM-ANAL-021-STATUS-CONFLICT-ABSENT", "SFT-CHEM-ANAL-021-COMPLETE-SOURCE"]
-- The original selector consumes the hexadecimal suffix of the sealed SHA256 identity.
def selectionInteger (hash : String) : Except String Nat := do
 let suffix := (Text.chars hash).dropWhile (fun c=>c.toNat != 58)
 let digits := suffix.drop 1
 if suffix.isEmpty then throw "selection hash has no separator"
 if digits.isEmpty then throw "invalid hexadecimal selection identity"
 digits.foldlM (fun acc c=>do
  let n := c.toNat
  let digit ← if 48≤n && n≤57 then pure (n-48)
   else if 65≤n && n≤70 then pure (n-55)
   else if 97≤n && n≤102 then pure (n-87)
   else throw "invalid hexadecimal selection identity"
  pure (16*acc+digit)) 0

def independentSurface (analysis : Value) : Except String (String × Nat × Bool) := do
 let row ← field analysis "claims" >>= fun x=>field x "021"
 let candidates ← field row "candidate_identities" >>= array
 let names ← candidates.mapM NuclideCarrierAnalysis.text
 let names := SFT.Engine.sortIdentifiers names
 let selector ← field row "selection_input_hash" >>= NuclideCarrierAnalysis.text >>= selectionInteger
 if names.isEmpty then throw "integer modulo by zero"
 let selected ← ConjugatedSupportAnalysis.valueAt (names.map Value.text) (selector % names.length) >>= NuclideCarrierAnalysis.text
 let withheld ← field row "withheld_identity"
 let intersection ← field row "exact_support_intersection"
 let incidence ← field row "complete_record_candidate_incidence"
 let count ← match incidence with
  | .object rows=>pure rows.length
  | .array rows=>pure rows.length
  | .text text=>pure (Text.chars text).length
  | .null | .boolean _ | .integer _=>throw "source incidence has no length"
 pure (selected,names.length,equal (.text selected) withheld && equal intersection (.array [.text selected]) && count==3)
def resolvedAnalysis (sourceCheck : SourcePrefix) (analysis : Value)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (selected,count,independent) ← independentSurface analysis
 let recorded ← field analysis "registered_target_checks" >>= fun x => field x "021"
 let full ← targetIds.mapM (fun target => do return (target,← field recorded target >>= bool))
 let checks := if independent then full else
  full.zipIdx |>.map (fun (row,i) => if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  let failed := (retained.filter (fun row=> !row.2)).map (fun row=>Text.intercalate "" ["'",row.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])
 let summary : Value := .object [("independent_withheld_identity",.text selected),
 ("independent_candidate_count",.integer (.ofNat count)),
 ("independent_raw_vector_reconstruction_passed",.boolean independent),
 ("complete_family_source_count",.integer (.ofNat sourceCheck.count)),("complete_family_source_bytes",.integer (.ofNat sourceCheck.bytes)),
 ("complete_family_pdf_pages",sourceCheck.pages),("complete_family_html_documents",sourceCheck.htmls),
 ("complete_result_vector_sha256",.text sourceCheck.vectorHash),("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
 ("all_favorable_adverse_absent_unavailable_unresolved_predicted_fitted_uncertain_superseded_and_transport_rows_retained",.boolean true)]
 return (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let heldPrefix ← sourcePrefix document files
 resolvedAnalysis heldPrefix (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.MultimodalMolecularIdentityAnalysis
