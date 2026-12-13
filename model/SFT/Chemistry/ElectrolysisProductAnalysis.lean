import SFT.Chemistry.ElectrochemicalWorkAnalysis
namespace SFT.Chemistry.ElectrolysisProductAnalysis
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
def claimId : String := "SFT-CHEM-ELECTROLYSIS-PRODUCT-AMOUNT-006"
def targetIds : List String := ["SFT-CHEM-ECHEM-006-PROCESS-CUSTODY","SFT-CHEM-ECHEM-006-CHARGE-TIME-VECTOR","SFT-CHEM-ECHEM-006-PRODUCT-MASS-VECTOR","SFT-CHEM-ECHEM-006-EQUIVALENT-VECTOR","SFT-CHEM-ECHEM-006-FARADAY-CROSSCHECK","SFT-CHEM-ECHEM-006-CORRECTIONS","SFT-CHEM-ECHEM-006-UNCERTAINTY-ADVERSE","SFT-CHEM-ECHEM-006-COMPLETE-SOURCES"]
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let row ← field analysis "echem_006"
 let runs ← field row "complete_silver_run_vector" >>= array
 let runFields ← runs.mapM fields
 let retains := fun (keys : List String)=>runFields.all fun fs=>keys.all fun key=>fs.any fun (k,_)=>Text.equal key k
 let count ← lengthField row "complete_silver_run_vector" 8
 let equivalent ← field row "corrected_pure_silver_equivalent_milligram_per_coulomb" >>= text
 let faraday ← field row "current_codata_faraday_coulomb_per_mole" >>= text
 let adverse ← boolField row "historical_current_disagreement_retained_as_source_comparison_not_native_law_failure"
 let uncertainty ← field row "reported_historical_faraday_uncertainty" >>= text
 let tests := [← eqField row "complete_silver_run_count" 8,
  retains ["current_ampere_source_inscription","elapsed_seconds_source_inscription","q_prime_millicoulomb_source_inscription","q_double_prime_millicoulomb_source_inscription"],
  retains ["sample_mass_gram_source_inscription","residue_microgram_source_inscription"],
  count && Text.equal equivalent "1.1179648",Text.equal faraday "96485.33212... exact",
  ← boolField row "all_current_time_mass_residue_blank_charge_impurity_overvoltage_and_uncertainty_fields_retained",
  adverse && Text.equal uncertainty "0.24",← eqField row "complete_registered_source_page_count" 221]
 let checks := targetIds.zip tests
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw (Text.append claimId " comparison changed")
 pure (.object [("complete_silver_runs",.integer 8),("measured_equivalent_milligram_per_coulomb",.text "1.1179648"),
  ("historical_faraday",.text "96486.33(24)"),("current_codata_faraday",.text "96485.33212... exact"),
  ("complete_claim_source_pages",.integer 221),("complete_family_pdf_pages",.integer 519),
  ("complete_family_pdf_characters",.integer 1754402),("complete_result_vector_sha256",.text recorded),
  ("all_favorable_adverse_absent_unresolved_uncertainty_correction_signed_zero_decimal_continuum_fitted_and_historical_inscriptions_retained_as_external_provenance_only",.boolean true)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files documents
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.ElectrolysisProductAnalysis
