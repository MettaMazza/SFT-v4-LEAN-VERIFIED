import SFT.Chemistry.EchemPotentialAnalysis
namespace SFT.Chemistry.ElectrochemicalWorkAnalysis
open SFT.Host SFT.Host.Canonical SFT.Physics
open NuclideCarrierAnalysis hiding claimId targetIds authorities validateAuthorities verifySurfaces
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
abbrev normalizedPage := HalfReactionOrientationAnalysis.normalizedPage
abbrev textHash := HalfReactionOrientationAnalysis.textHash
abbrev documentHash := HalfReactionOrientationAnalysis.documentHash
abbrev eqField := EchemPotentialAnalysis.eqField
abbrev lengthField := EchemPotentialAnalysis.lengthField
abbrev boolField := EchemPotentialAnalysis.boolField
def claimId : String := "SFT-CHEM-ELECTROCHEMICAL-WORK-REACTION-DIRECTION-005"
def authorities : List (String×String) := [("audits/CHEMISTRY_ECHEM_001_013_FAMILY_BOUNDARY_2026-07-28.json","sha256:66f3152d791eafc5f677467ef7affd72f6559150be4adf586873a79c6ad473df"),("experiments/external_sources/chemistry/echem_001_013_family_source_identity_registry_v1.json","sha256:64ec429f537c2b0274cba689a32a65a6f36aebb3ecdc96678efcc49272c63106"),("audits/CHEMISTRY_ECHEM_007_008_DEPENDENCY_IDENTITY_CORRECTION_2026-07-28.json","sha256:adc848fe891d7ae121c09463ccd6c3ce3d6054f063fce4cbed70ad212962d95b"),("sft/chemistry/electrochemical_work_law_v1.py","sha256:2f2b1901ca92f2f5e518fc3ee018440aa6df0e9d3dd4464e1975987cfff5b97f"),("sft/chemistry/electrolysis_product_law_v1.py","sha256:e3b1644f6f8d7abfa40308359e63932d318057aad2a65b96f5b184eb2ebb4e97"),("sft/chemistry/ionic_conductivity_law_v1.py","sha256:7d74fb8bfe427f607aa8491b0652f7c01077939eaaa30e9d6aab5405b3843dff"),("sft/chemistry/ionic_mobility_transference_law_v1.py","sha256:f3be3f92e53b2a1ac6e4f641b4a40f5b2c5940aed212c60f2057ea88e04c2b21"),("experiments/external_sources/chemistry/echem_005_target_identities_v1.json","sha256:a428b42998d2287c1432f7ccead2a41f10d17b6cf9426b2b0e5a59a6368981a7"),("experiments/external_sources/chemistry/echem_006_target_identities_v1.json","sha256:0db005f92628714b58eb8d40156fc0aeff18dd0163ecad14ca900d8cfc51157c"),("experiments/external_sources/chemistry/echem_007_target_identities_v1.json","sha256:a519269266aa9b5f136253657c3fc6f5409eaa884e2812b10b858b6597843574"),("experiments/external_sources/chemistry/echem_008_target_identities_v1.json","sha256:6f7a84294612efa2d3d9e4a7992310e4d8b4eb9e1d4c0c73dbe9927ea5eac35b"),("experiments/sealed_predictions/chemistry_echem_005_electrochemical_work_pre_source_v1.json","sha256:935005aec0ea440426905e6b286330ec5244b66a1048d752d3976b9b6c443eac"),("experiments/sealed_predictions/chemistry_echem_006_electrolysis_product_pre_source_v1.json","sha256:f9552fd4768f68867e1519d9b6649e6c3cd028baa37f3cd1d64bcb2c357176e4"),("experiments/sealed_predictions/chemistry_echem_007_ionic_conductivity_pre_source_v1.json","sha256:c950da3b805ff510084ec0c3d1b3f31ed79303e2a60d649e869130b34886154d"),("experiments/sealed_predictions/chemistry_echem_008_ionic_mobility_transference_pre_source_v1.json","sha256:59413d705ce5f3e962fd0723d46bf83ef0aba338cf9da62b5c598836da98b856"),("experiments/external_sources/chemistry/snapshots/echem-005-008-transport-v1/source-inventory-v1.json","sha256:ec6801d6551b7e1a371289b06c12bda56a11524595b26fc92c24a50cc8472335"),("experiments/external_sources/chemistry/snapshots/echem-005-008-transport-v1/complete-postseal-analysis-v1.json","sha256:b78d59830d3b776017d8d39c6adfe11373d772af57ec6145a823f0568cc4c242"),("experiments/external_sources/chemistry/snapshots/echem-005-008-transport-v1/complete-postseal-analysis-v2.json","sha256:1448531ff280e386330dce0dd15caa2031d5b520f0f76d1f0f460cd63d302a3e"),("tools/seal_chemistry_echem_005_008_predictions_v1.py","sha256:6166374a93b404e1b417f5c361378735b80842ee1a77b34a22271b04f99602ad"),("tools/capture_chemistry_echem_005_008_sources_v1.py","sha256:4271bb9182c98dd88df32db480c21eaebe7091866d6e8187ed2a14e879b680cb"),("tools/build_chemistry_echem_005_008_external_v1.py","sha256:ca83acb81052705cff2332a16a933bac388e90713465cbe731062fe209efe868")]
def targetIds : List String := ["SFT-CHEM-ECHEM-005-FARADAY-CUSTODY","SFT-CHEM-ECHEM-005-POTENTIAL-VECTOR","SFT-CHEM-ECHEM-005-WORK-VECTOR","SFT-CHEM-ECHEM-005-DIRECTION","SFT-CHEM-ECHEM-005-EQUILIBRIUM","SFT-CHEM-ECHEM-005-UNCERTAINTIES","SFT-CHEM-ECHEM-005-ADVERSE-CONTROLS","SFT-CHEM-ECHEM-005-COMPLETE-SOURCES"]
-- Each source PDF retains its own one-based page numbering.
def pageRecord (ordinal : Nat) (raw : String) : Value :=
 let t := normalizedPage raw
 .object [("page",.integer ordinal),("character_count",.integer (Text.chars t).length),("text_sha256",.text (textHash t))]
def sourcePrefix (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) : Except String String := do
 let _ ← authorities.mapM fun (path,hash)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (SFT.Materials.MaterialSource.bytesHash bytes) hash then throw (Text.append "ECHEM-005–008 authority changed: " path)
  pure ()
 let fs ← fields analysis
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 let vector := .object (fs.filter fun (k,_)=> !Text.equal k "complete_result_vector_sha256")
 if !Text.equal recorded (documentHash vector) then throw "ECHEM-005–008 result vector changed"
 let sources ← field analysis "complete_source_reconstruction" >>= fields
 let (pages,characters) ← sources.foldlM (fun (totals : Nat×Nat) (_,source)=>do
  let path ← field source "snapshot_path" >>= text
  let raw ← match documents.find? (fun row=>Text.equal row.1 path) with
   | .some (_,raw) => pure raw
   | .none => throw (Text.append "missing extracted source PDF: " path)
  let reconstructed := raw.zipIdx.map fun (p,i)=>pageRecord (i+1) p
  let retained ← field source "complete_page_vector"
  if !Text.equal (Canonical.render (.array reconstructed)) (Canonical.render retained) then throw "complete ECHEM-005–008 page reconstruction changed"
  pure (totals.1+raw.length,totals.2+raw.foldl (fun n p=>n+(Text.chars (normalizedPage p)).length) 0)) (0,0)
 if !(← eqField analysis "complete_pdf_page_count" pages) || !(← eqField analysis "complete_pdf_extracted_character_count" characters) || pages != 519 || characters != 1754402 then
  throw "complete ECHEM-005–008 source surface changed"
 pure recorded
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let row ← field analysis "echem_005"
 let faraday ← field row "faraday_source_inscription" >>= text
 let count ← eqField row "complete_work_count" 17
 let rows ← lengthField row "complete_positive_work_vector" 17
 let product ← boolField row "all_work_values_exact_products_of_postseal_external_potential_and_inherited_molar_charge"
 let tests := [Text.equal faraday "96 485.332 12... (exact) C mol^-1",
  ← eqField row "complete_standard_potential_count" 17,count && rows && product,
  ← boolField row "chemical_and_electrical_path_reversal_retained_without_negative_native_magnitude",
  ← boolField row "equilibrium_condition_and_structural_coincidence_boundary_retained",
  ← boolField row "complete_source_uncertainty_vector_retained",
  ← boolField row "historical_and_current_faraday_values_retained_without_averaging",
  ← eqField row "complete_registered_source_page_count" 229]
 let checks := targetIds.zip tests
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw (Text.append claimId " comparison changed")
 pure (.object [("complete_work_rows",.integer 17),("faraday_coulomb_per_mole",.text "96485.33212... exact"),
  ("temperature_range_celsius",.array [.text "0",.text "95"]),("complete_claim_source_pages",.integer 229),
  ("historical_current_faraday_disagreement_retained",.boolean true),("complete_family_pdf_pages",.integer 519),
  ("complete_family_pdf_characters",.integer 1754402),("complete_result_vector_sha256",.text recorded),
  ("all_favorable_adverse_absent_unresolved_uncertainty_correction_signed_zero_decimal_continuum_fitted_and_historical_inscriptions_retained_as_external_provenance_only",.boolean true)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files documents
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.ElectrochemicalWorkAnalysis
