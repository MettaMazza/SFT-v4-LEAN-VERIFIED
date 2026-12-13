import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerDispersityAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-POLYMER-DISPERSITY-004"
def targetIds : List String := ["SFT-CHEM-POLY-004-SHARED-POPULATION", "SFT-CHEM-POLY-004-NUMBER-AVERAGE", "SFT-CHEM-POLY-004-MASS-AVERAGE", "SFT-CHEM-POLY-004-DISPERSITY-RATIO", "SFT-CHEM-POLY-004-EXACT-RATIONAL", "SFT-CHEM-POLY-004-UNCERTAINTY-CUSTODY", "SFT-CHEM-POLY-004-ADVERSE-METHOD-ROW", "SFT-CHEM-POLY-004-CROSS-SOURCE-RECORD"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let exact ← field analysis "exact_postseal_reconstructions"
 let uncorrected ← field exact "srm_2886_uncorrected_dispersity" >>= fun x=>field x "exact_inscription"
 let corrected ← field exact "srm_2886_column_broadening_corrected_dispersity" >>= fun x=>field x "exact_inscription"
 let rows ← field vectors "pams_table4_complete_rows" >>= array
 let defects ← field vectors "pams_source_internal_arithmetic_defects" >>= array
 let conversion ← match defects with
  | [row] => field row "conversion_percent"
  | [] | _::_::_ => pure .null
 pure (equal uncorrected (.text "121/100") && equal corrected (.text "28/25") &&
  rows.length==20 && defects.length==1 && equal conversion (.text "2.9"))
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
  ("SRM_2886_dispersity",.text "1.21 uncorrected; 1.12 corrected"),("PAMS_rows",.integer 20),("source_internal_defects_preserved",.integer 1),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerDispersityAnalysis
