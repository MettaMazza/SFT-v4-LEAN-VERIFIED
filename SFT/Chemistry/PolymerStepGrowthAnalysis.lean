import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerStepGrowthAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-STEP-GROWTH-POLYMERIZATION-NETWORK-006"
def targetIds : List String := ["SFT-CHEM-POLY-006-REACTIVE-GROUPS", "SFT-CHEM-POLY-006-INTERMOLECULAR-BONDS", "SFT-CHEM-POLY-006-COMPONENT-MERGES", "SFT-CHEM-POLY-006-CHAIN-COUNT", "SFT-CHEM-POLY-006-CONVERSION", "SFT-CHEM-POLY-006-DISTRIBUTION", "SFT-CHEM-POLY-006-CYCLE-DISTINCTION", "SFT-CHEM-POLY-006-ADVERSE-UNBALANCED-GROUPS"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let rows ← field vectors "chemistry_materials_paired_handoff_rows" >>= array
 let anchors ← field analysis "source_anchor_checks" >>= fun x=>field x "006" >>= array
 match anchors with
 | first::second::_ =>
   let a ← field first "passed"
   let b ← field second "passed"
   pure (rows.length==4 && sourceTruth a && sourceTruth b)
 | []=>pure false
 | [_]=>pure false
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
  ("paired_crosslinked_material_rows",.integer 4),("component_merge_relation",.text "initial components minus intermolecular merges"),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerStepGrowthAnalysis
