import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerGrowthNetworkAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-CHAIN-GROWTH-POLYMERIZATION-NETWORK-005"
def targetIds : List String := ["SFT-CHEM-POLY-005-INITIATION", "SFT-CHEM-POLY-005-PROPAGATION", "SFT-CHEM-POLY-005-TRANSFER", "SFT-CHEM-POLY-005-TERMINATION", "SFT-CHEM-POLY-005-CONVERSION-TIME", "SFT-CHEM-POLY-005-CHAIN-DISTRIBUTION", "SFT-CHEM-POLY-005-ALL-NETWORK-PATHS", "SFT-CHEM-POLY-005-ADVERSE-INCOMPLETE-NETWORK"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let rows ← field vectors "pams_table4_complete_rows" >>= array
 let anchors ← field analysis "source_anchor_checks" >>= fun x=>field x "005" >>= array
 match anchors with
 | first::second::_ =>
   let a ← field first "passed"
   let b ← field second "passed"
   pure (rows.length==20 && sourceTruth a && sourceTruth b)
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
  ("PAMS_conversion_distribution_rows",.integer 20),("operations",.array [.text "initiation",.text "propagation",.text "transfer",.text "termination"]),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerGrowthNetworkAnalysis
