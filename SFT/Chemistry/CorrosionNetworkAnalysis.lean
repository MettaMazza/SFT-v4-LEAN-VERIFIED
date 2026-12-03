import SFT.Chemistry.ElectrodeReactionRateAnalysis
namespace SFT.Chemistry.CorrosionNetworkAnalysis
open SFT.Host SFT.Host.Canonical SFT.Physics
open NuclideCarrierAnalysis hiding claimId targetIds authorities
abbrev sourcePrefix := ElectrodeReactionRateAnalysis.sourcePrefix
abbrev pageRecord := ElectrodeReactionRateAnalysis.pageRecord
abbrev authorities := ElectrodeReactionRateAnalysis.authorities
abbrev eqField := EchemPotentialAnalysis.eqField
abbrev lengthField := EchemPotentialAnalysis.lengthField
abbrev boolField := EchemPotentialAnalysis.boolField
def claimId : String := "SFT-CHEM-CORROSION-REACTION-NETWORK-012"
def targetIds : List String := ["SFT-CHEM-ECHEM-012-MATERIAL-ENVIRONMENT", "SFT-CHEM-ECHEM-012-ANODIC-CATHODIC-NETWORK", "SFT-CHEM-ECHEM-012-CORROSION-POTENTIAL", "SFT-CHEM-ECHEM-012-CORROSION-CURRENT", "SFT-CHEM-ECHEM-012-MASS-LOSS-RATE", "SFT-CHEM-ECHEM-012-POLARIZATION-CONTROL", "SFT-CHEM-ECHEM-012-ADVERSE-UNCERTAINTY", "SFT-CHEM-ECHEM-012-COMPLETE-SOURCES"]
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let row ← field analysis "echem_012"
 let environment ← field row "material_environment" >>= text
 let rows1 ← lengthField row "complete_table_1_vector" 8
 let rows2 ← lengthField row "complete_table_2_vector" 13
 let loss1 ← field row "table_1_measured_weight_loss_mg" >>= text
 let loss2 ← field row "table_2_measured_total_weight_loss_mg" >>= text
 let discrepancy1 ← field row "table_1_discrepancy_percent_source_inscription" >>= text
 let discrepancy2 ← field row "table_2_discrepancy_percent_source_inscription" >>= text
 let limits ← boolField row "ir_drop_linear_interpolation_anodic_addition_cathodic_reduction_and_estimation_limits_retained"
 let tests := [(Text.chars "carbon steel").isPrefixOf (Text.chars environment),
  ← boolField row "coupled_anodic_cathodic_network_retained",
  ← boolField row "complete_published_potential_current_rate_mass_loss_vector_retained_by_page_reconstruction",rows1 && rows2,
  Text.equal loss1 "345" && Text.equal loss2 "2245",← lengthField row "complete_coating_control_vector" 10,
  Text.equal discrepancy1 "about 9" && Text.equal discrepancy2 "3.6" && limits,
  ← eqField row "complete_claim_source_pages" 49]
 let checks := targetIds.zip tests
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw (Text.append claimId " comparison changed")
 pure (.object [("complete_corrosion_table_rows",.integer 21),("complete_control_rows",.integer 10),("measured_weight_loss_mg",.array [.text "345",.text "2245"]),("reported_discrepancy_percent",.array [.text "about 9",.text "3.6"]),("complete_claim_source_pages",.integer 49),("complete_family_pdf_pages",.integer 73),("complete_family_pdf_characters",.integer 156376),("complete_result_vector_sha256",.text recorded),("all_favorable_adverse_absent_unresolved_uncertainty_correction_signed_zero_decimal_continuum_fitted_and_historical_inscriptions_retained_as_external_provenance_only",.boolean true)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files documents
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.CorrosionNetworkAnalysis
