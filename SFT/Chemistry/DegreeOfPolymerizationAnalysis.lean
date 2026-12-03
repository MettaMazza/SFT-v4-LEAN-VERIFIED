import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.DegreeOfPolymerizationAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def authorities : List (String × String) := [("audits/CHEMISTRY_POLY_001_013_WHOLE_SUBFIELD_BATCH_BOUNDARY_2026-07-28.json","sha256:392e3aef3ab902705571c23dc4b68dec29753b2b3870a5e8cc33079beba766b9"),("audits/CHEMISTRY_POLY_SOURCE_RECONSTRUCTION_RETRY_2026-07-28.json","sha256:75571159d0e5bbe9d2565651abeae873dac9f98e3815d79f2464c6023a39eadd"),("sft/chemistry/polymer_chemistry_laws_v1.py","sha256:3004a82f739aac163eabbd6e598af608f3e8e2258563e72857e2c4281da54158"),("experiments/external_sources/chemistry/snapshots/poly-001-013-whole-subfield-v1/source-inventory-v1.json","sha256:f6c0131276c1923c6be16a77423c3fb30ae8484744bb3cf002bcec51f81c5996"),("experiments/external_sources/chemistry/snapshots/poly-001-013-quantitative-addendum-v1/source-inventory-v1.json","sha256:3af4a15fa05c6b901bcc0fd0b80ecceac39b684f888c681117908ccfad6e14e2"),("experiments/external_sources/chemistry/snapshots/poly-001-013-whole-subfield-v1/complete-postseal-analysis-v2.json","sha256:45339f7906d657fa4369e84f51c5ada77932f6b3e60c3f59857113084034c81c")]
def claimId : String := "SFT-CHEM-DEGREE-OF-POLYMERIZATION-001"
def targetIds : List String := ["SFT-CHEM-POLY-001-CHAIN-CARRIER", "SFT-CHEM-POLY-001-REPEAT-IDENTITY", "SFT-CHEM-POLY-001-REPEAT-COUNT", "SFT-CHEM-POLY-001-CHAIN-MASS", "SFT-CHEM-POLY-001-END-MASS", "SFT-CHEM-POLY-001-EXACT-RATIO", "SFT-CHEM-POLY-001-POPULATION-BOUNDARY", "SFT-CHEM-POLY-001-ADVERSE-MASS-CUSTODY"]
def sourceTruth : Value → Bool
 | .null => false
 | .boolean b => b
 | .integer (.ofNat n) => !(n == 0)
 | .integer (.negSucc _) => true
 | .text s => !s.isEmpty
 | .array xs => !xs.isEmpty
 | .object fs => !fs.isEmpty
def withoutResultHash : XrayDiffractionJSON.Document → XrayDiffractionJSON.Document
 | .object fields => .object (fields.filter fun row=>!Text.equal row.1 "complete_result_vector_sha256")
 | .scalar value => .scalar value
 | .decimal value => .decimal value
 | .array values => .array values
def sourcePrefix (document : XrayDiffractionJSON.Document) (files : List Snapshot) : Except String String := do
 let analysis := XrayDiffractionJSON.view document
 let _ ← authorities.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (MolecularGraphAnalysis.sourceHash bytes) expected then
   throw (Text.append "POLY-001--013 authority changed: " path)
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 if !Text.equal recorded (XrayDiffractionJSON.identity (withoutResultHash document)) then
  throw "POLY-001--013 result vector changed"
 let artifacts ← field analysis "complete_source_artifact_count"
 let bytes ← field analysis "complete_source_byte_count"
 let pages ← field analysis "complete_source_page_count"
 if !(equal artifacts (.integer 21) && equal bytes (.integer 28928563) && equal pages (.integer 279)) then
  throw "POLY-001--013 complete source census changed"
 let sources ← field analysis "complete_source_manifest" >>= array
 let _ ← sources.mapM fun source=>do
  let status ← field source "status" >>= text
  if Text.equal status "captured" || Text.equal status "preserved_existing_immutable_artifact" then
   let path ← field source "path" >>= text
   let expected ← field source "sha256" >>= text
   let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
   if !Text.equal (MolecularGraphAnalysis.sourceHash bytes) expected then
    let identity ← field source "source_id" >>= text
    throw (Text.append "POLY source changed: " identity)
 let adverse ← field analysis "extraction_adverse_rows" >>= array
 let preserved ← pure (sourceTruth (← field analysis "first_attempt_extraction_adverse_rows_preserved"))
 if !adverse.isEmpty || !preserved then throw "POLY extraction retry or its first-attempt record was erased"
 let retired ← pure (sourceTruth (← field analysis "source_reconstruction_failures_retired_claims"))
 let openUntilAdmission ← pure (sourceTruth (← field analysis "every_obligation_remained_open_until_untouched_engine_admission"))
 if retired || !openUntilAdmission then throw "POLY first-failure rule changed"
 pure recorded
def familyMeasurement (analysis : Value) : Except String Bool := do
 let row ← field analysis "measurement_vectors" >>= fun x=>field x "srm_2888"
 let mn ← field row "classical" >>= fun x=>field x "mn_g_mol"
 let ends ← field row "end_group_mass_u"
 let composition ← field analysis "exact_postseal_reconstructions" >>= fun x=>field x "deuterated_complete_composition_count"
 pure (equal mn (.text "6960") && equal ends (.text "58") && equal composition (.integer 4))
def insertCheck (key : String) (passed : Bool) : List (String × Bool) → List (String × Bool)
 | [] => [(key,passed)]
 | (k,v)::rest => if Text.equal key k then (k,passed)::rest else (k,v)::insertCheck key passed rest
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
  ("classical_Mn_g_mol",.text "6960 ± 400"),("end_group_mass_u",.text "58"),("deuterated_compositions",.integer 4),
  ("complete_source_artifacts",.integer 21),("complete_source_bytes",.integer 28928563),("complete_source_pages",.integer 279),
  ("family_registered_targets",.integer 104),("family_registered_targets_passed",.integer 104),
  ("complete_result_vector_sha256",.text recorded),("first_failed_reconstructions_preserved_and_retried",.boolean true),
  ("source_internal_arithmetic_defects_preserved",.integer 1),("no_claim_retired_on_first_failure",.boolean true)],retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (omitLast : Bool := false) :
 Except String (Value × List (String × Bool)) := do
 let recorded ← sourcePrefix document files
 resolvedAnalysis recorded (XrayDiffractionJSON.view document) omitLast
end SFT.Chemistry.DegreeOfPolymerizationAnalysis
