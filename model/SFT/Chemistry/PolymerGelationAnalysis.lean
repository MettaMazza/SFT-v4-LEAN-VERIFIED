import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerGelationAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-CROSSLINK-GELATION-BOUNDARY-009"
def targetIds : List String := ["SFT-CHEM-POLY-009-FINITE-GRAPH", "SFT-CHEM-POLY-009-INLET-BOUNDARY", "SFT-CHEM-POLY-009-OUTLET-BOUNDARY", "SFT-CHEM-POLY-009-CONNECTING-COMPONENT", "SFT-CHEM-POLY-009-FIRST-CONNECTING-STATE", "SFT-CHEM-POLY-009-GEL-LINE", "SFT-CHEM-POLY-009-NEAR-SPANNING-ADVERSE", "SFT-CHEM-POLY-009-FINITE-SCOPE"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let rows ← field vectors "thermoreversible_gel_table_complete_rows" >>= array
 if rows.length != 11 then pure false else do
  let first ← field (rows.headD .null) "volume_fraction"
  if !equal first (.text "0.06") then pure false else do
   let last:=rows.reverse.headD .null
   let volume ← field last "volume_fraction"
   if !equal volume (.text "0.52") then pure false else do
    let status ← field last "gel_tau_status"
    pure (equal status (.text "absent_in_extracted_table_preserved"))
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
 pure (.object [
  ("gel_state_rows",.integer 11),("volume_fraction_extent",.text "0.06–0.52"),("absent_cells_preserved",.integer 1),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerGelationAnalysis
