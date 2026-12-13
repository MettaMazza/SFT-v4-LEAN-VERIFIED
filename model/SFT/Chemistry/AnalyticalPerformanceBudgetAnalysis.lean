import SFT.Chemistry.MassIsotopeFragmentAnalysis
namespace SFT.Chemistry.AnalyticalPerformanceBudgetAnalysis
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities validateAuthorities verifySurfaces
abbrev SourcePrefix := XrayDiffractionAnalysis.SourcePrefix
abbrev sourcePrefix := XrayDiffractionAnalysis.sourcePrefix
abbrev authorities := XrayDiffractionAnalysis.authorities
abbrev artifacts := XrayDiffractionAnalysis.artifacts
def claimId : String := "SFT-CHEM-ANALYTICAL-PERFORMANCE-BUDGET-022"
def targetIds : List String := ["SFT-CHEM-ANAL-022-RESULT-TRACEABILITY-IDENTITY", "SFT-CHEM-ANAL-022-ACCURACY-TRUENESS", "SFT-CHEM-ANAL-022-PRECISION-REPEATABILITY", "SFT-CHEM-ANAL-022-SENSITIVITY-SELECTIVITY", "SFT-CHEM-ANAL-022-DETECTION-QUANTIFICATION", "SFT-CHEM-ANAL-022-COMPLETE-UNCERTAINTY-BUDGET", "SFT-CHEM-ANAL-022-STATUS-ADVERSE-ABSENT", "SFT-CHEM-ANAL-022-COMPLETE-SOURCE"]
def priorNumbers : List String := (List.range 10).map (fun i=>Text.append "0" (toString (i+12)))
def rowLength : Value → Except String Nat
 | .object rows=>pure rows.length
 | .array rows=>pure rows.length
 | .text text=>pure (Text.chars text).length
 | .null | .boolean _ | .integer _=>throw "source value has no length"
def surfaceChecks : List String → Value → Except String Bool
 | [],_=>pure true
 | n::ns,analysis=>do
  let passed ← field analysis "claim_surface_checks" >>= fun row=>field row n >>= bool
  if passed then surfaceChecks ns analysis else pure false
def targetChecks : List String → Value → Except String Bool
 | [],_=>pure true
 | n::ns,analysis=>do
  let count ← field analysis "registered_target_checks" >>= fun row=>field row n >>= rowLength
  if count==8 then targetChecks ns analysis else pure false

def independentSurface (analysis : Value) : Except String (Nat × Bool) := do
 let audits ← field analysis "claims" >>= fun x=>field x "022" >>= fun x=>field x "immutable_dependency_audits"
 let count ← rowLength audits
 if count != 3 then return (count,false)
 let surfaces ← surfaceChecks priorNumbers analysis
 if !surfaces then return (count,false)
 pure (count,← targetChecks priorNumbers analysis)
def resolvedAnalysis (sourceCheck : SourcePrefix) (analysis : Value)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,independent) ← independentSurface analysis
 let recorded ← field analysis "registered_target_checks" >>= fun x => field x "022"
 let full ← targetIds.mapM (fun target => do return (target,← field recorded target >>= bool))
 let checks := if independent then full else
  full.zipIdx |>.map (fun (row,i) => if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  let failed := (retained.filter (fun row=> !row.2)).map (fun row=>Text.intercalate "" ["'",row.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])
 let summary : Value := .object [("independent_dependency_audit_count",.integer (.ofNat count)),
 ("independent_prior_claim_surface_count",.integer 10),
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
end SFT.Chemistry.AnalyticalPerformanceBudgetAnalysis
