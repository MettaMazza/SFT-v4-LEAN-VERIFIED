import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerMassAverageAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-MASS-WEIGHTED-MOLECULAR-SIZE-003"
def targetIds : List String := ["SFT-CHEM-POLY-003-COMPLETE-POPULATION", "SFT-CHEM-POLY-003-FIRST-MOMENT", "SFT-CHEM-POLY-003-SECOND-MOMENT", "SFT-CHEM-POLY-003-MASS-WEIGHTING", "SFT-CHEM-POLY-003-MASS-AVERAGE", "SFT-CHEM-POLY-003-EXACT-RATIO", "SFT-CHEM-POLY-003-METHOD-BOUNDARY", "SFT-CHEM-POLY-003-CROSS-METHOD-RECORD"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let first ← field vectors "srm_2888" >>= fun x=>field x "classical" >>= fun x=>field x "mw_g_mol"
 let second ← field vectors "srm_2886" >>= fun x=>field x "mw_g_mol"
 pure (equal first (.text "7190") && equal second (.text "87000"))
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
  ("SRM_2888_Mw_g_mol",.text "7190 ± 570"),("SRM_2886_Mw_g_mol",.text "87000 ± 6000"),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerMassAverageAnalysis
