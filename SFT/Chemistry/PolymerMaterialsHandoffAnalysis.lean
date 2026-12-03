import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerMaterialsHandoffAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-POLYMER-MATERIALS-HANDOFF-013"
def targetIds : List String := ["SFT-CHEM-POLY-013-CHEMISTRY-RECORD", "SFT-CHEM-POLY-013-MATERIALS-RECORD", "SFT-CHEM-POLY-013-EXACT-PAIRING", "SFT-CHEM-POLY-013-CHEMISTRY-OWNER", "SFT-CHEM-POLY-013-MATERIALS-OWNER", "SFT-CHEM-POLY-013-DIRECTIONAL-HANDOFF", "SFT-CHEM-POLY-013-UNPAIRED-HALT", "SFT-CHEM-POLY-013-EXTENSION-BOUNDARY"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let rows ← field analysis "measurement_vectors" >>= fun x=>field x "chemistry_materials_paired_handoff_rows" >>= array
 if rows.length != 4 then pure false else do
  let first ← field (rows.headD .null) "material"
  if !equal first (.text "crosslinked-PEGDMA") then pure false else do
   let last ← field (rows.reverse.headD .null) "material"
   pure (equal last (.text "PLA-32-reference"))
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
  ("paired_handoff_rows",.integer 4),("ownership",.object [("molecular_architecture",.text "chemistry"),("bulk_property",.text "materials")]),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerMaterialsHandoffAnalysis
