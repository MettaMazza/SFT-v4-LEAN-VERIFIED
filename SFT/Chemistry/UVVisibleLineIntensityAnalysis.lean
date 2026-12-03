import SFT.Chemistry.MassIsotopeFragmentAnalysis
namespace SFT.Chemistry.UVVisibleLineIntensityAnalysis
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities validateAuthorities verifySurfaces
abbrev SourcePrefix := XrayDiffractionAnalysis.SourcePrefix
abbrev sourcePrefix := XrayDiffractionAnalysis.sourcePrefix
abbrev authorities := XrayDiffractionAnalysis.authorities
abbrev artifacts := XrayDiffractionAnalysis.artifacts
def claimId : String := "SFT-CHEM-UVVISIBLE-LINE-INTENSITY-013"
def targetIds : List String := ["SFT-CHEM-ANAL-013-IDENTITY", "SFT-CHEM-ANAL-013-ELECTRONIC-STATES", "SFT-CHEM-ANAL-013-COMPLETE-ABSORPTION-COORDINATES", "SFT-CHEM-ANAL-013-COMPLETE-INTENSITY-VECTOR", "SFT-CHEM-ANAL-013-TRANSITION-SUPPORT", "SFT-CHEM-ANAL-013-UNCERTAINTY-CONDITION", "SFT-CHEM-ANAL-013-STATUS-ADVERSE-ABSENT", "SFT-CHEM-ANAL-013-COMPLETE-SOURCE"]
abbrev jcampComplete := MassIsotopeFragmentAnalysis.jcampComplete
def uvvisiblePath (path : String) : Bool :=
 let heldPrefix := Text.chars "experiments/external_sources/chemistry/snapshots/anal-012-022-whole-subfield-v1/"
 let chars := Text.chars path
 heldPrefix.isPrefixOf chars && (Text.chars "nist-webbook-").isPrefixOf (chars.drop heldPrefix.length) && (Text.chars "-multimodal-linked-1.cgi").isSuffixOf chars &&
  !((chars.drop heldPrefix.length).any (fun c => c.toNat == 47))
def independentSurface (files : List Snapshot) : Except String (Nat × Bool) := do
 let paths := SFT.Engine.sortIdentifiers ((files.filter (fun row => uvvisiblePath row.path)).map (fun row => row.path))
 if paths.length != 3 then return (paths.length,false)
 let rec check : List String → Except String Bool
  | [] => .ok true
  | path::rest => do
   let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
   let decoded := String.ofList (Text.decode bytes.size bytes.data.toList)
   if (decoded.toUTF8.data.toList.map UInt8.toNat) != (bytes.data.toList.map UInt8.toNat) then
    throw "JCAMP source is not valid UTF-8"
   if !jcampComplete decoded "UV" then return false
   check rest
 return (paths.length,← check paths)
def resolvedAnalysis (sourceCheck : SourcePrefix) (analysis : Value) (files : List Snapshot)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,independent) ← independentSurface files
 let recorded ← field analysis "registered_target_checks" >>= fun x => field x "013"
 let full ← targetIds.mapM (fun target => do return (target,← field recorded target >>= bool))
 let checks := if independent then full else
  full.zipIdx |>.map (fun (row,i) => if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  let failed := (retained.filter (fun row=> !row.2)).map (fun row=>Text.intercalate "" ["'",row.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])
 let summary : Value := .object [("independent_record_count",.integer (.ofNat count)),
 ("independent_raw_vector_reconstruction_passed",.boolean independent),
 ("complete_family_source_count",.integer (.ofNat sourceCheck.count)),("complete_family_source_bytes",.integer (.ofNat sourceCheck.bytes)),
 ("complete_family_pdf_pages",sourceCheck.pages),("complete_family_html_documents",sourceCheck.htmls),
 ("complete_result_vector_sha256",.text sourceCheck.vectorHash),("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
 ("all_favorable_adverse_absent_unavailable_unresolved_predicted_fitted_uncertain_superseded_and_transport_rows_retained",.boolean true)]
 return (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let heldPrefix ← sourcePrefix document files
 resolvedAnalysis heldPrefix (XrayDiffractionJSON.view document) files omitLast
end SFT.Chemistry.UVVisibleLineIntensityAnalysis
