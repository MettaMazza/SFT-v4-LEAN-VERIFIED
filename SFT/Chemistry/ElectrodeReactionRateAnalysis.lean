import SFT.Chemistry.EchemPotentialAnalysis
namespace SFT.Chemistry.ElectrodeReactionRateAnalysis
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
def claimId : String := "SFT-CHEM-ELECTRODE-REACTION-RATE-009"
def authorities : List (String×String) := [("audits/CHEMISTRY_ECHEM_001_013_FAMILY_BOUNDARY_2026-07-28.json","sha256:66f3152d791eafc5f677467ef7affd72f6559150be4adf586873a79c6ad473df"),("experiments/external_sources/chemistry/echem_001_013_family_source_identity_registry_v1.json","sha256:64ec429f537c2b0274cba689a32a65a6f36aebb3ecdc96678efcc49272c63106"),("sft/chemistry/electrode_reaction_rate_law_v1.py","sha256:7fe03dd7c7b34cb3ca319c363fb41686984e8acfbe51eddf7be4d45d2b7d280b"),("sft/chemistry/overpotential_polarization_law_v1.py","sha256:8804cd260c74a7b6567e524ac515f340570b0a2f61613ace52c17d375781d4a2"),("sft/chemistry/double_layer_organization_law_v1.py","sha256:b6f52028558d72b9e995fddd345cf9474c6ae730e7d397c1f268e6562bd61445"),("sft/chemistry/corrosion_network_law_v1.py","sha256:9584315bafe74ebc5682652994f5a3e289d7967b18812b899e7de2c71dd74ece"),("experiments/external_sources/chemistry/echem_009_target_identities_v1.json","sha256:007115bfb999c850abb2abd4834f17d5563395bd86c9042f057670a7f3bcc757"),("experiments/external_sources/chemistry/echem_010_target_identities_v1.json","sha256:5993024e8032cb81604e27e28a5199c1759a500715ddf3da36807db2217e1347"),("experiments/external_sources/chemistry/echem_011_target_identities_v1.json","sha256:cf2922cbf77d0b70da7813cc2f51d6dbff82550d199dc210bab9de2523e3a863"),("experiments/external_sources/chemistry/echem_012_target_identities_v1.json","sha256:3227489dc905b226ce8c4e0be9263308c5ad72bc80e4811e242ef97a2553845d"),("experiments/sealed_predictions/chemistry_echem_009_pre_source_v1.json","sha256:d5d4bfd5988f0fd8d6b81edcc0d81cfa74d77c98f82590b24d4eb11fd6f71b60"),("experiments/sealed_predictions/chemistry_echem_010_pre_source_v1.json","sha256:f24bcb12e48aac155380ff426a6b64e32b4a4274ca92d78770f4303e2287b2db"),("experiments/sealed_predictions/chemistry_echem_011_pre_source_v1.json","sha256:dd809a7f1cadc7f14e83b4dfdf54cc15ef7d66792783121acacd98a9896801f5"),("experiments/sealed_predictions/chemistry_echem_012_pre_source_v1.json","sha256:4a483b5d23af4f193dc1aeaf9442ed6dde16f8c116103e134682e2837da30f99"),("experiments/external_sources/chemistry/snapshots/echem-009-012-polarization-v1/source-inventory-v1.json","sha256:6c26b1511e253b9a909306dad4c2a516c976c4a7f080aff7427574d0466c09a6"),("experiments/external_sources/chemistry/snapshots/echem-009-012-polarization-v1/complete-postseal-analysis-v1.json","sha256:9ef756e0ad20505cd5af19f924480b3b39d03826c4737f2850890416fbffdf4c"),("tools/seal_chemistry_echem_009_012_predictions_v1.py","sha256:da775dfc907bc34062bd8f7312eefcf711092aa0645d6ebf51c22a798073675b"),("tools/capture_chemistry_echem_009_012_sources_v1.py","sha256:40297fb8fa45ed8b371f05f178f9754f481a9492fb7d2a206e6d0b4c15c25bc0"),("tools/build_chemistry_echem_009_012_external_v1.py","sha256:2982c2c9a142768c91664a09cd05646d35f39a2b1fa2878d0cdf5871d06e9b29")]
def targetIds : List String := ["SFT-CHEM-ECHEM-009-REACTION-INTERFACE", "SFT-CHEM-ECHEM-009-CURRENT-POTENTIAL", "SFT-CHEM-ECHEM-009-ANODIC-CATHODIC", "SFT-CHEM-ECHEM-009-RATE-CORRESPONDENCE", "SFT-CHEM-ECHEM-009-CONDITIONS", "SFT-CHEM-ECHEM-009-RAW-VECTOR", "SFT-CHEM-ECHEM-009-ADVERSE-MODELS", "SFT-CHEM-ECHEM-009-COMPLETE-SOURCES"]
-- Each source PDF retains its own one-based page numbering.
def pageRecord (ordinal : Nat) (raw : String) : Value :=
 let t := normalizedPage raw
 .object [("page",.integer ordinal),("character_count",.integer (Text.chars t).length),("text_sha256",.text (textHash t))]
def sourcePrefix (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) : Except String String := do
 let _ ← authorities.mapM fun (path,hash)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (SFT.Materials.MaterialSource.bytesHash bytes) hash then throw (Text.append "ECHEM-009–012 authority changed: " path)
  pure ()
 let fs ← fields analysis
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 let vector := .object (fs.filter fun (k,_)=> !Text.equal k "complete_result_vector_sha256")
 if !Text.equal recorded (documentHash vector) then throw "ECHEM-009–012 result vector changed"
 let sources ← field analysis "complete_source_reconstruction" >>= fields
 let (pages,characters) ← sources.foldlM (fun (totals : Nat×Nat) (_,source)=>do
  let path ← field source "snapshot_path" >>= text
  let raw ← match documents.find? (fun row=>Text.equal row.1 path) with
   | .some (_,raw) => pure raw
   | .none => throw (Text.append "missing extracted source PDF: " path)
  let reconstructed := raw.zipIdx.map fun (p,i)=>pageRecord (i+1) p
  let retained ← field source "complete_page_vector"
  if !Text.equal (Canonical.render (.array reconstructed)) (Canonical.render retained) then throw "complete ECHEM-009–012 page reconstruction changed"
  pure (totals.1+raw.length,totals.2+raw.foldl (fun n p=>n+(Text.chars (normalizedPage p)).length) 0)) (0,0)
 if !(← eqField analysis "complete_pdf_page_count" pages) || !(← eqField analysis "complete_pdf_extracted_character_count" characters) || pages != 73 || characters != 156376 then
  throw "complete ECHEM-009–012 source surface changed"
 pure recorded
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let row ← field analysis "echem_009"
 let curve ← boolField row "complete_published_curve_vector_retained_by_page_reconstruction"
 let rows ← lengthField row "complete_coating_numeric_observation_vector" 10
 let tests := [← lengthField row "reaction_and_interface_custody" 3,
  ← boolField row "complete_current_potential_record_custody",
  ← boolField row "anodic_and_cathodic_directions_retained",
  ← boolField row "current_to_counted_electron_event_rate_correspondence_retained",
  ← boolField row "material_electrolyte_temperature_and_time_conditions_retained",
  curve && rows, ← boolField row "all_discontinuity_ir_drop_model_and_adverse_records_retained",
  ← eqField row "complete_claim_source_pages" 49]
 let checks := targetIds.zip tests
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw (Text.append claimId " comparison changed")
 pure (.object [("complete_numeric_rate_rows",.integer 10),("complete_claim_source_pages",.integer 49),("reaction_directions",.integer 2),("complete_family_pdf_pages",.integer 73),("complete_family_pdf_characters",.integer 156376),("complete_result_vector_sha256",.text recorded),("all_favorable_adverse_absent_unresolved_uncertainty_correction_signed_zero_decimal_continuum_fitted_and_historical_inscriptions_retained_as_external_provenance_only",.boolean true)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files documents
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.ElectrodeReactionRateAnalysis
