import SFT.Chemistry.ElectrochemicalWorkAnalysis
namespace SFT.Chemistry.IonicMobilityTransferenceAnalysis
open SFT.Host SFT.Host.Canonical SFT.Physics
open NuclideCarrierAnalysis hiding claimId targetIds authorities validateAuthorities verifySurfaces
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
abbrev authorities := ElectrochemicalWorkAnalysis.authorities
abbrev pageRecord := ElectrochemicalWorkAnalysis.pageRecord
abbrev sourcePrefix := ElectrochemicalWorkAnalysis.sourcePrefix
abbrev eqField := EchemPotentialAnalysis.eqField
abbrev lengthField := EchemPotentialAnalysis.lengthField
abbrev boolField := EchemPotentialAnalysis.boolField
def claimId : String := "SFT-CHEM-IONIC-MOBILITY-TRANSFERENCE-008"
def targetIds : List String := ["SFT-CHEM-ECHEM-008-SPECIES","SFT-CHEM-ECHEM-008-METHOD","SFT-CHEM-ECHEM-008-CONCENTRATION-VECTOR","SFT-CHEM-ECHEM-008-TRANSFERENCE-VECTOR","SFT-CHEM-ECHEM-008-MOBILITY-RELATION","SFT-CHEM-ECHEM-008-PARTITION","SFT-CHEM-ECHEM-008-ADVERSE-RESULTS","SFT-CHEM-ECHEM-008-COMPLETE-SOURCES"]
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let row ← field analysis "echem_008"
 let pages ← lengthField row "complete_transference_page_vector" 10
 let temperature ← field row "temperature_celsius_source_inscription" >>= text
 let runs ← eqField row "complete_experimental_run_count" 14
 let tables ← eqField row "complete_table_count" 4
 let sodium ← lengthField row "sodium_difference_pairs_source_inscriptions" 3
 let observed ← field row "lithium_observed_transference_source_inscription" >>= text
 let reference ← field row "lithium_reference_transference_source_inscription" >>= text
 let potassium ← boolField row "potassium_little_change_result_retained"
 let adverse ← boolField row "stationary_and_nonreversing_adverse_rows_retained"
 let unresolved ← boolField row "hard_to_explain_and_preliminary_status_retained"
 let tests := [← lengthField row "complete_species_vector" 3,pages && Text.equal temperature "25 ± 0.05",
  ← lengthField row "potassium_dilute_to_saturated_concentration_support_molal_source_inscriptions" 10,
  runs && tables && sodium,
  ← boolField row "cation_mobility_anion_mobility_transference_current_direction_and_concentration_custody_retained",
  Text.equal observed "0.314" && Text.equal reference "0.304",potassium && adverse && unresolved,
  ← eqField row "complete_registered_source_page_count" 213]
 let checks := targetIds.zip tests
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw (Text.append claimId " comparison changed")
 pure (.object [("complete_species",.integer 3),("complete_experimental_runs",.integer 14),("complete_tables",.integer 4),
  ("lithium_observed_transference",.text "0.314"),("adverse_stationary_and_nonreversing_rows_retained",.boolean true),
  ("complete_claim_source_pages",.integer 213),("complete_family_pdf_pages",.integer 519),
  ("complete_family_pdf_characters",.integer 1754402),("complete_result_vector_sha256",.text recorded),
  ("all_favorable_adverse_absent_unresolved_uncertainty_correction_signed_zero_decimal_continuum_fitted_and_historical_inscriptions_retained_as_external_provenance_only",.boolean true)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files documents
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.IonicMobilityTransferenceAnalysis
