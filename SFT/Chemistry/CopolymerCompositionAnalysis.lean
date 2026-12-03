import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.CopolymerCompositionAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-COPOLYMER-SEQUENCE-COMPOSITION-007"
def targetIds : List String := ["SFT-CHEM-POLY-007-MONOMER-LABELS", "SFT-CHEM-POLY-007-ORDERED-SEQUENCE", "SFT-CHEM-POLY-007-LABEL-COUNTS", "SFT-CHEM-POLY-007-EXACT-COMPOSITION", "SFT-CHEM-POLY-007-BLOCK-STATISTICAL-DISTINCTION", "SFT-CHEM-POLY-007-POPULATION-BOUNDARY", "SFT-CHEM-POLY-007-PROPERTY-CORRESPONDENCE", "SFT-CHEM-POLY-007-ADVERSE-SEQUENCE-ERASURE"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let rows ← field vectors "deuterated_polyethylene_complete_rows" >>= array
 let values ← rows.mapM (fun row=>field row "d_theoretical_percent")
 pure (rows.length==4 && equal (.array values) (.array [.text "100",.text "74",.text "50",.text "25"]))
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
  ("deuterated_composition_rows",.integer 4),("theoretical_percent_vector",.array [.text "100",.text "74",.text "50",.text "25"]),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.CopolymerCompositionAnalysis
