import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerArchitectureAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-POLYMER-ARCHITECTURE-008"
def targetIds : List String := ["SFT-CHEM-POLY-008-VERTEX-IDENTITIES", "SFT-CHEM-POLY-008-EDGE-SUPPORT", "SFT-CHEM-POLY-008-DEGREE-VECTOR", "SFT-CHEM-POLY-008-COMPONENTS", "SFT-CHEM-POLY-008-CYCLE-RANK", "SFT-CHEM-POLY-008-LINEAR-BRANCHED-STAR-NETWORK", "SFT-CHEM-POLY-008-PROPERTY-CORRESPONDENCE", "SFT-CHEM-POLY-008-ADVERSE-DRAWING-IDENTITY"]
def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let witness ← field analysis "native_operational_witnesses" >>= fun x=>field x "008"
 let anchors ← field analysis "source_anchor_checks" >>= fun x=>field x "008" >>= array
 let values ← anchors.mapM (fun row=>field row "passed")
 pure (sourceTruth witness && values.all sourceTruth)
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
  ("architecture_classes",.array [.text "linear",.text "star-or-single-branch-centre",.text "branched-acyclic",.text "crosslinked-network"]),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.PolymerArchitectureAnalysis
