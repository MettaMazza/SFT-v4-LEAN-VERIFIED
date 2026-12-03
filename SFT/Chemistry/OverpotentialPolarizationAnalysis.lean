import SFT.Chemistry.ElectrodeReactionRateAnalysis
namespace SFT.Chemistry.OverpotentialPolarizationAnalysis
open SFT.Host SFT.Host.Canonical SFT.Physics
open NuclideCarrierAnalysis hiding claimId targetIds
abbrev sourcePrefix := ElectrodeReactionRateAnalysis.sourcePrefix
abbrev pageRecord := ElectrodeReactionRateAnalysis.pageRecord
abbrev eqField := EchemPotentialAnalysis.eqField
abbrev lengthField := EchemPotentialAnalysis.lengthField
abbrev boolField := EchemPotentialAnalysis.boolField
def claimId : String := "SFT-CHEM-OVERPOTENTIAL-POLARIZATION-010"
def targetIds : List String := ["SFT-CHEM-ECHEM-010-EQUILIBRIUM-REFERENCE", "SFT-CHEM-ECHEM-010-POLARIZATION-DIRECTION", "SFT-CHEM-ECHEM-010-POTENTIAL-DISTANCE", "SFT-CHEM-ECHEM-010-CURRENT-RESPONSE", "SFT-CHEM-ECHEM-010-CURVE-VECTOR", "SFT-CHEM-ECHEM-010-REVERSAL-BREAKS", "SFT-CHEM-ECHEM-010-IR-DROP-UNCERTAINTY", "SFT-CHEM-ECHEM-010-COMPLETE-SOURCES"]
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let row ← field analysis "echem_010"
 let range ← field row "applied_potential_range_volt_source_inscriptions"
 let scan ← field row "scan_rate_volt_per_second_source_inscription" >>= text
 let pages ← eqField row "complete_claim_source_pages" 49
 let equilibrium ← boolField row "equilibrium_no_net_current_is_structural_correspondence_not_native_numerical_zero"
 let tests := [← boolField row "open_circuit_and_corrosion_equilibrium_references_retained",
  ← boolField row "anodic_cathodic_and_reversal_scan_directions_retained",
  Text.equal (Canonical.render range) (Canonical.render (.array [.text "-1.8",.text "+1.8"])),
  ← lengthField row "current_response_vector" 10,
  ← boolField row "complete_ordered_polarization_curves_retained_by_page_reconstruction",
  ← boolField row "break_reversal_discontinuity_hysteresis_and_ir_drop_records_retained",
  Text.equal scan "0.1", pages && equilibrium]
 let checks := targetIds.zip tests
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw (Text.append claimId " comparison changed")
 pure (.object [("applied_potential_range_volt",.array [.text "-1.8",.text "+1.8"]),("scan_rate_volt_per_second",.text "0.1"),("complete_numeric_current_rows",.integer 10),("complete_claim_source_pages",.integer 49),("complete_family_pdf_pages",.integer 73),("complete_family_pdf_characters",.integer 156376),("complete_result_vector_sha256",.text recorded),("all_favorable_adverse_absent_unresolved_uncertainty_correction_signed_zero_decimal_continuum_fitted_and_historical_inscriptions_retained_as_external_provenance_only",.boolean true)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files documents
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.OverpotentialPolarizationAnalysis
