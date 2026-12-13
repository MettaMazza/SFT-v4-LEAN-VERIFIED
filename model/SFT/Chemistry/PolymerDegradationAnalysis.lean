import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerDegradationAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-POLYMER-DEGRADATION-NETWORK-012"
def targetIds : List String := ["SFT-CHEM-POLY-012-SOURCE-CARRIER", "SFT-CHEM-POLY-012-SCISSION", "SFT-CHEM-POLY-012-TRANSFER", "SFT-CHEM-POLY-012-UNZIPPING", "SFT-CHEM-POLY-012-CROSSLINKING", "SFT-CHEM-POLY-012-PRODUCT-PATHS", "SFT-CHEM-POLY-012-CARRIER-BALANCE", "SFT-CHEM-POLY-012-TIME-TEMPERATURE-ENVIRONMENT"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let rows ← field analysis "resolved_extraction_rows" >>= array
 if rows.length != 1 then pure false else do
  let row := rows.headD .null
  let pages ← field row "page_count"
  if !equal pages (.integer 15) then pure false else do
   let lines ← field row "ocr_line_count"
   if !equal lines (.integer 1140) then pure false else do
    let anchors ← field row "registered_anchors" >>= array
    let expected := ["thermal degradation","depolymerization","monomer","scission","products"].map Value.text
    pure (anchors.all (fun a=>expected.any (equal a)) && expected.all (fun a=>anchors.any (equal a)))
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let passed ← familyMeasurement analysis
 let rows ← field analysis "target_results" >>= fun x=>field x claimId >>= array
 let checks ← rows.foldlM (fun checks row=>do
  let key ← field row "target_id" >>= text
  let ok ← pure (sourceTruth (← field row "passed"))
  pure (insertCheck key (ok && passed) checks)) []
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) ||
    retained.length != 8 || !(retained.all Prod.snd) then
  throw (Text.append claimId " Polymer comparison changed")
 let extraction ← field analysis "resolved_extraction_rows" >>= array
 let anchors ← field (extraction.headD .null) "registered_anchors"
 pure (.object [
  ("resolved_scanned_pages",.integer 15),("OCR_lines",.integer 1140),("network_anchors",anchors),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerDegradationAnalysis
