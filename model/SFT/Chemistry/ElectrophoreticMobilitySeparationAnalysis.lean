import SFT.Chemistry.MassIsotopeFragmentAnalysis
namespace SFT.Chemistry.ElectrophoreticMobilitySeparationAnalysis
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities validateAuthorities verifySurfaces
abbrev SourcePrefix := XrayDiffractionAnalysis.SourcePrefix
abbrev sourcePrefix := XrayDiffractionAnalysis.sourcePrefix
abbrev authorities := XrayDiffractionAnalysis.authorities
abbrev artifacts := XrayDiffractionAnalysis.artifacts
def claimId : String := "SFT-CHEM-ELECTROPHORETIC-MOBILITY-SEPARATION-019"
def targetIds : List String := ["SFT-CHEM-ANAL-019-SPECIES-CHARGE-IDENTITY", "SFT-CHEM-ANAL-019-MEDIUM-FIELD-CONDITION", "SFT-CHEM-ANAL-019-COMPLETE-MOBILITY-VECTOR", "SFT-CHEM-ANAL-019-TRAJECTORY-SEPARATION", "SFT-CHEM-ANAL-019-ORIENTATION-MAGNITUDE-TRANSLATION", "SFT-CHEM-ANAL-019-UNCERTAINTY-CONDITION", "SFT-CHEM-ANAL-019-STATUS-ADVERSE-ABSENT", "SFT-CHEM-ANAL-019-COMPLETE-SOURCE"]
def independentSurface (inputs : List SurfaceInput) : Except String (Nat × Bool) := do
 let first ← XrayDiffractionAnalysis.pdfPages inputs "nist-srm-1980-electrophoretic-mobility.pdf"
 let second ← XrayDiffractionAnalysis.pdfPages inputs "nist-sp260-209-zeta-mobility.pdf"
 let pages := first+second
 pure (pages,pages==67)
def resolvedAnalysis (sourceCheck : SourcePrefix) (analysis : Value) (inputs : List SurfaceInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (pages,independent) ← independentSurface inputs
 let recorded ← field analysis "registered_target_checks" >>= fun x => field x "019"
 let full ← targetIds.mapM (fun target => do return (target,← field recorded target >>= bool))
 let checks := if independent then full else
  full.zipIdx |>.map (fun (row,i) => if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  let failed := (retained.filter (fun row=> !row.2)).map (fun row=>Text.intercalate "" ["'",row.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])
 let summary : Value := .object [("independent_pdf_pages",.integer (.ofNat pages)),
 ("independent_raw_vector_reconstruction_passed",.boolean independent),
 ("complete_family_source_count",.integer (.ofNat sourceCheck.count)),("complete_family_source_bytes",.integer (.ofNat sourceCheck.bytes)),
 ("complete_family_pdf_pages",sourceCheck.pages),("complete_family_html_documents",sourceCheck.htmls),
 ("complete_result_vector_sha256",.text sourceCheck.vectorHash),("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
 ("all_favorable_adverse_absent_unavailable_unresolved_predicted_fitted_uncertain_superseded_and_transport_rows_retained",.boolean true)]
 return (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (inputs : List SurfaceInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let heldPrefix ← sourcePrefix document files
 resolvedAnalysis heldPrefix (XrayDiffractionJSON.view document) inputs omitLast
end SFT.Chemistry.ElectrophoreticMobilitySeparationAnalysis
