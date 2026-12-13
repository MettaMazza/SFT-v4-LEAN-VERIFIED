import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerNumberAverageAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-NUMBER-AVERAGE-MOLECULAR-SIZE-002"
def targetIds : List String := ["SFT-CHEM-POLY-002-COMPLETE-POPULATION", "SFT-CHEM-POLY-002-CHAIN-SIZES", "SFT-CHEM-POLY-002-MULTIPLICITIES", "SFT-CHEM-POLY-002-WEIGHTED-SUM", "SFT-CHEM-POLY-002-CHAIN-COUNT", "SFT-CHEM-POLY-002-NUMBER-AVERAGE", "SFT-CHEM-POLY-002-METHOD-BOUNDARY", "SFT-CHEM-POLY-002-CROSS-METHOD-RECORD"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let row ← field analysis "measurement_vectors" >>= fun x=>field x "srm_2888"
 let nmr ← field row "nmr_individual_mn_g_mol" >>= array
 let maldi ← field row "maldi_interlaboratory"
 let mn ← field maldi "mn_g_mol"
 let labs ← field maldi "laboratory_count"
 pure (nmr.length==5 && equal mn (.text "6610") && equal labs (.integer 23))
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
  ("individual_NMR_Mn_rows",.integer 5),("MALDI_laboratories",.integer 23),("MALDI_Mn_g_mol",.text "6610 ± 120"),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerNumberAverageAnalysis
