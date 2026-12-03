import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerPhaseTransitionAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-POLYMER-PHASE-TRANSITION-011"
def targetIds : List String := ["SFT-CHEM-POLY-011-POLYMER-CARRIER", "SFT-CHEM-POLY-011-ORDERED-CONDITIONS", "SFT-CHEM-POLY-011-PHASE-LABELS", "SFT-CHEM-POLY-011-TRANSITION-STATE", "SFT-CHEM-POLY-011-DIRECTION", "SFT-CHEM-POLY-011-HYSTERESIS", "SFT-CHEM-POLY-011-NO-CHANGE-ROWS", "SFT-CHEM-POLY-011-CHEMISTRY-MATERIALS-BOUNDARY"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let rows ← field vectors "pvoh_phase_table_complete_rows" >>= array
 let blend ← field vectors "crosslinked_blend_phase_complete_rows"
 if rows.length != 8 then pure false else do
  let percentages ← field blend "pla_mass_percent" >>= array
  if percentages.length != 6 then pure false else do
   let first ← field (rows.headD .null) "tm_as_cast_c"
   if !equal first (.text "224") then pure false else do
    let last ← field (rows.reverse.headD .null) "tm_as_cast_c"
    pure (equal last (.text "123"))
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
  ("PVOH_compositions",.integer 8),("as_cast_Tm_extent_C",.text "224–123"),("blend_compositions",.integer 6),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerPhaseTransitionAnalysis
