import SFT.Chemistry.ElectrochemicalWorkAnalysis
namespace SFT.Chemistry.IonicConductivityAnalysis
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
def claimId : String := "SFT-CHEM-IONIC-CONDUCTIVITY-RELATION-007"
def targetIds : List String := ["SFT-CHEM-ECHEM-007-SRM-IDENTITY","SFT-CHEM-ECHEM-007-COMPOSITION","SFT-CHEM-ECHEM-007-CONDITION","SFT-CHEM-ECHEM-007-CERTIFIED-VALUE","SFT-CHEM-ECHEM-007-UNCERTAINTY","SFT-CHEM-ECHEM-007-METHOD","SFT-CHEM-ECHEM-007-CATALOG-VECTOR","SFT-CHEM-ECHEM-007-COMPLETE-SOURCES"]
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let row ← field analysis "echem_007"
 let reference ← field row "reference_material" >>= text
 let temperature ← field row "certified_temperature_celsius_source_inscription" >>= text
 let temperatureUncertainty ← field row "temperature_uncertainty_celsius_source_inscription" >>= text
 let value ← field row "certified_conductivity_microSiemens_per_centimeter_source_inscription" >>= text
 let uncertainty ← field row "expanded_uncertainty_microSiemens_per_centimeter_source_inscription" >>= text
 let factor ← field row "coverage_factor_source_inscription" >>= text
 let ions ← boolField row "all_ions_contribute_species_resolution_statement_retained"
 let methods ← boolField row "ac_and_dc_primary_methods_retained"
 let methodPages ← lengthField row "complete_primary_method_page_vector" 52
 let pages ← eqField row "complete_registered_source_page_count" 280
 let controls ← boolField row "composition_temperature_cell_calibration_traceability_uncertainty_carbon_dioxide_evaporation_and_storage_controls_retained"
 let tests := [Text.isPrefix "SRM 3190".toUTF8.data.toList reference.toUTF8.data.toList,
  Text.contains reference "aqueous HCl",Text.equal temperature "25.000" && Text.equal temperatureUncertainty "0.005",
  Text.equal value "25.11",Text.equal uncertainty "0.26" && Text.equal factor "1.96",
  ions && methods && methodPages,← lengthField row "complete_catalog_nominal_family" 6,pages && controls]
 let checks := targetIds.zip tests
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw (Text.append claimId " comparison changed")
 pure (.object [("certified_conductivity_microSiemens_per_centimeter",.text "25.11"),
  ("expanded_uncertainty_microSiemens_per_centimeter",.text "0.26"),("certified_temperature_celsius",.text "25.000"),
  ("catalog_reference_materials",.integer 6),("complete_claim_source_pages",.integer 280),
  ("complete_family_pdf_pages",.integer 519),("complete_family_pdf_characters",.integer 1754402),
  ("complete_result_vector_sha256",.text recorded),
  ("all_favorable_adverse_absent_unresolved_uncertainty_correction_signed_zero_decimal_continuum_fitted_and_historical_inscriptions_retained_as_external_provenance_only",.boolean true)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files documents
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.IonicConductivityAnalysis
