import SFT.Chemistry.EchemPotentialAnalysis
namespace SFT.Chemistry.ElectrochemicalStorageHandoffAnalysis
open SFT.Host SFT.Host.Canonical SFT.Physics
open NuclideCarrierAnalysis hiding claimId targetIds authorities validateAuthorities verifySurfaces
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
abbrev documentHash := EchemPotentialAnalysis.documentHash
abbrev eqField := EchemPotentialAnalysis.eqField
abbrev lengthField := EchemPotentialAnalysis.lengthField
abbrev boolField := EchemPotentialAnalysis.boolField
def authorities : List (String×String) := [("audits/CHEMISTRY_ECHEM_001_013_FAMILY_BOUNDARY_2026-07-28.json","sha256:66f3152d791eafc5f677467ef7affd72f6559150be4adf586873a79c6ad473df"),("experiments/external_sources/chemistry/echem_001_013_family_source_identity_registry_v1.json","sha256:64ec429f537c2b0274cba689a32a65a6f36aebb3ecdc96678efcc49272c63106"),("sft/chemistry/electrochemical_storage_handoff_law_v1.py","sha256:2449e8773a71a2b256096fb603912a3b4ec73e839d6c891d2b496798f254ce74"),("experiments/external_sources/chemistry/echem_013_target_identities_v1.json","sha256:b5590b443b430b90104bed6bfff1012fbdef81145f19acc8d8734f0be565c221"),("experiments/sealed_predictions/chemistry_echem_013_storage_handoff_pre_source_v1.json","sha256:1336dd1a70224644ac587699a17ffb202e4be0dda24e0449033af217e906659d"),("experiments/external_sources/materials/snapshots/nist-metal-additive-corrosion.html","sha256:a1bb9a6bc22eb85fb7a1b3c7d0ac4bc0837d68832b7b7c6f357a68ea6cde0322"),("claims/SFT-CHEM-CELL-POTENTIAL-COMPOSITION-003/certificate.json","sha256:bad076c5b7573c9cc8fbb87b6a07602b31981e05a14372404cc8fe8a747d7653"),("claims/SFT-MAT-DEGR-CORROSION-001/certificate.json","sha256:bca77793595dd1e50dcb43c150acb5497b9bc9983c27313a3e3e6965198e5fec"),("claims/SFT-ENG-REQUIREMENT-001/certificate.json","sha256:66fbe158311817b4529b26ac38ff3be2e35d229e91d6281021873122c7ace1ae"),("experiments/external_sources/chemistry/echem_013_complete_postseal_analysis_v1.json","sha256:d8b99cd7258aaf4c9acc75e98edb457041eb065f378b0ea41a27f914f79060a6"),("tools/seal_chemistry_echem_013_prediction_v1.py","sha256:d3dc2d18bd32945c447bd665e0b708188a33d98c0df06b7a62fe97f9328bbe80"),("tools/build_chemistry_echem_013_external_v1.py","sha256:238f17b3433d021af47c382ecc1dad599ecbf02965c242060292e85fa9b7b9e5")]
def targetIds : List String := ["SFT-CHEM-ECHEM-013-CHEMISTRY-OWNER", "SFT-CHEM-ECHEM-013-MATERIALS-OWNER", "SFT-CHEM-ECHEM-013-ENGINEERING-BOUNDARY", "SFT-CHEM-ECHEM-013-UNIQUE-OWNERSHIP", "SFT-CHEM-ECHEM-013-DIRECTED-HANDOFF", "SFT-CHEM-ECHEM-013-PAIRED-RECORDS", "SFT-CHEM-ECHEM-013-EXTERNAL-MATERIAL-SURFACE", "SFT-CHEM-ECHEM-013-NO-DUPLICATE-OWNERSHIP"]
def sourcePrefix (analysis : Value) (files : List Snapshot) : Except String String := do
 let _ ← authorities.mapM fun (path,hash)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (SFT.Materials.MaterialSource.bytesHash bytes) hash then throw (Text.append "ECHEM-013 authority changed: " path)
  pure ()
 let fs ← fields analysis
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 let vector := .object (fs.filter fun (k,_)=> !Text.equal k "complete_result_vector_sha256")
 if !Text.equal recorded (documentHash vector) then throw "ECHEM-013 result vector changed"
 let source ← field analysis "complete_nist_source"
 let path ← field source "snapshot_path" >>= text
 let hash ← field source "snapshot_sha256" >>= text
 let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
 if !Text.equal (SFT.Materials.MaterialSource.bytesHash bytes) hash || !(← eqField source "byte_count" bytes.size) then
  throw "ECHEM-013 NIST source reconstruction changed"
 pure recorded
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let owners ← field analysis "complete_ownership_vector" >>= array
 let certificates ← field analysis "complete_admitted_certificate_vector"
 let source ← field analysis "complete_nist_source"
 let ownerCheck := fun (i : Nat) (name : String)=>do
  let row ← match (owners.drop i).head? with
   | .some row=>pure row
   | .none=>throw "list index out of range"
  let owner ← field row "owner" >>= text
  if !Text.equal owner name then return false
  let claim ← field row "claim_id" >>= text
  let certificate ← field certificates name
  let certificateClaim ← field certificate "claim_id" >>= text
  pure (Text.equal claim certificateClaim)
 let receipts ← (← fields certificates).foldlM (fun passed (_,row)=>do
  if !passed then return false
  let hash ← field row "engine_receipt_hash" >>= text
  pure ((Text.chars "sha256:").isPrefixOf (Text.chars hash))) true
 let correspondence ← field analysis "nist_material_performance_correspondence" >>= fields
 let oneOwner ← boolField analysis "one_owner_per_coordinate"
 let ownerCount ← eqField analysis "complete_owner_count" 3
 let bytes ← eqField source "byte_count" 97292
 let duplicate ← field analysis "duplicate_ownership_rows"
 let noDuplicates := match duplicate with | .array xs=>xs.isEmpty | .null | .boolean _ | .integer _ | .text _ | .object _=>false
 let boundary ← boolField analysis "cross_branch_handoff_adds_no_duplicate_natural_law_or_application_selected_rule"
 let checks := targetIds.zip [← ownerCheck 0 "chemistry",← ownerCheck 1 "materials",← ownerCheck 2 "engineering",
  oneOwner && ownerCount,← lengthField analysis "directed_handoff_vector" 2,receipts,
  bytes && correspondence.all (fun (_,value)=>EchemPotentialAnalysis.truthy value),noDuplicates && boundary]
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw "ECHEM-013 comparison changed"
 let disclosure ← field analysis "source_surface_development_observed_before_claim_specific_extraction"
 pure (.object [("complete_owner_count",.integer 3),("complete_directed_handoff_count",.integer 2),
  ("complete_nist_source_bytes",.integer 97292),("complete_admitted_certificate_count",.integer 3),
  ("complete_result_vector_sha256",.text recorded),("development_observed_source_surface_disclosed",disclosure)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.ElectrochemicalStorageHandoffAnalysis
