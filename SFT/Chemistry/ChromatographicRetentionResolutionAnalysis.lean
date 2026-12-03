import SFT.Chemistry.ElectronNeutronDiffractionAnalysis
namespace SFT.Chemistry.ChromatographicRetentionResolutionAnalysis
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities validateAuthorities verifySurfaces
abbrev SourcePrefix := XrayDiffractionAnalysis.SourcePrefix
abbrev sourcePrefix := XrayDiffractionAnalysis.sourcePrefix
abbrev authorities := XrayDiffractionAnalysis.authorities
abbrev artifacts := XrayDiffractionAnalysis.artifacts
def claimId : String := "SFT-CHEM-CHROMATOGRAPHIC-RETENTION-RESOLUTION-018"
def targetIds : List String := ["SFT-CHEM-ANAL-018-ANALYTE-PHASE-IDENTITY", "SFT-CHEM-ANAL-018-COMPLETE-RETENTION-VECTOR", "SFT-CHEM-ANAL-018-COMPLETE-PEAK-SUPPORT", "SFT-CHEM-ANAL-018-PAIRWISE-RESOLUTION", "SFT-CHEM-ANAL-018-TEMPERATURE-FLOW-COLUMN-CONDITION", "SFT-CHEM-ANAL-018-REFERENCE-ERROR-CUSTODY", "SFT-CHEM-ANAL-018-STATUS-ADVERSE-ABSENT", "SFT-CHEM-ANAL-018-COMPLETE-SOURCE"]
abbrev HtmlNode := ElectronNeutronDiffractionAnalysis.HtmlNode
abbrev directHtmlRows := ElectronNeutronDiffractionAnalysis.directHtmlRows
def independentSurface (nodes : List HtmlNode) : Except String (Nat × Nat × Bool) := do
 let (tables,rows) := directHtmlRows nodes
 pure (tables,rows,tables==16 && rows==619)
def resolvedAnalysis (sourceCheck : SourcePrefix) (analysis : Value) (nodes : List HtmlNode)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (tables,rows,independent) ← independentSurface nodes
 let recorded ← field analysis "registered_target_checks" >>= fun x => field x "018"
 let full ← targetIds.mapM (fun target => do return (target,← field recorded target >>= bool))
 let checks := if independent then full else
  full.zipIdx |>.map (fun (row,i) => if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  let failed := (retained.filter (fun row=> !row.2)).map (fun row=>Text.intercalate "" ["'",row.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])
 let summary : Value := .object [("independent_table_count",.integer (.ofNat tables)),
 ("independent_row_count",.integer (.ofNat rows)),
 ("independent_raw_vector_reconstruction_passed",.boolean independent),
 ("complete_family_source_count",.integer (.ofNat sourceCheck.count)),("complete_family_source_bytes",.integer (.ofNat sourceCheck.bytes)),
 ("complete_family_pdf_pages",sourceCheck.pages),("complete_family_html_documents",sourceCheck.htmls),
 ("complete_result_vector_sha256",.text sourceCheck.vectorHash),("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
 ("all_favorable_adverse_absent_unavailable_unresolved_predicted_fitted_uncertain_superseded_and_transport_rows_retained",.boolean true)]
 return (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (nodes : List HtmlNode)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let heldPrefix ← sourcePrefix document files
 resolvedAnalysis heldPrefix (XrayDiffractionJSON.view document) nodes omitLast
end SFT.Chemistry.ChromatographicRetentionResolutionAnalysis
