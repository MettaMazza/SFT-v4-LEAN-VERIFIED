import SFT.Chemistry.ElectrodeReactionRateAnalysis
namespace SFT.Chemistry.DoubleLayerOrganizationAnalysis
open SFT.Host SFT.Host.Canonical SFT.Physics
open NuclideCarrierAnalysis hiding claimId targetIds authorities
abbrev sourcePrefix := ElectrodeReactionRateAnalysis.sourcePrefix
abbrev pageRecord := ElectrodeReactionRateAnalysis.pageRecord
abbrev authorities := ElectrodeReactionRateAnalysis.authorities
abbrev eqField := EchemPotentialAnalysis.eqField
abbrev lengthField := EchemPotentialAnalysis.lengthField
abbrev boolField := EchemPotentialAnalysis.boolField
def claimId : String := "SFT-CHEM-DOUBLE-LAYER-INTERFACIAL-CHARGE-011"
def targetIds : List String := ["SFT-CHEM-ECHEM-011-INTERFACE", "SFT-CHEM-ECHEM-011-COMPOSITIONS", "SFT-CHEM-ECHEM-011-SPATIAL-SUPPORT", "SFT-CHEM-ECHEM-011-APPLIED-POTENTIAL", "SFT-CHEM-ECHEM-011-SURFACE-POTENTIAL", "SFT-CHEM-ECHEM-011-POTENTIAL-DROP", "SFT-CHEM-ECHEM-011-MODEL-PROVENANCE", "SFT-CHEM-ECHEM-011-COMPLETE-SOURCE"]
def resolvedAnalysis (recorded : String) (analysis : Value) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let row ← field analysis "echem_011"
 let interface ← field row "interface" >>= text
 let spatial ← field row "spatial_resolution_nanometre_source_inscription" >>= text
 let sweep ← field row "applied_voltage_sweep_source_inscription" >>= text
 let fraction ← field row "electrolyte_potential_fraction_source_inscription" >>= text
 let drop ← field row "clean_membrane_potential_drop_millivolt_source_inscription" >>= text
 let model ← field row "fit_and_model_provenance"
 let variables ← boolField model "adjustable_variables_retained"
 let limits ← boolField row "screening_hysteresis_geometry_resolution_and_interpretive_limits_retained"
 let tests := [Text.equal interface "graphene-electrolyte electric double layer",
  ← lengthField row "complete_composition_vector" 3,Text.equal spatial "20 to 40",Text.contains sweep "0.2 V steps",
  ← lengthField row "surface_potential_offsets_millivolt_source_inscriptions" 4,
  Text.equal fraction "approximately 0.98 V_BE" && Text.equal drop "approaches -300",variables && limits,
  ← eqField row "complete_source_pages" 24]
 let checks := targetIds.zip tests
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then throw (Text.append claimId " comparison changed")
 pure (.object [("complete_compositions",.integer 3),("applied_voltage_step_volt",.text "0.2"),("spatial_resolution_nanometre",.text "20 to 40"),("clean_membrane_potential_drop_millivolt",.text "approaches -300"),("complete_claim_source_pages",.integer 24),("complete_family_pdf_pages",.integer 73),("complete_family_pdf_characters",.integer 156376),("complete_result_vector_sha256",.text recorded),("all_favorable_adverse_absent_unresolved_uncertainty_correction_signed_zero_decimal_continuum_fitted_and_historical_inscriptions_retained_as_external_provenance_only",.boolean true)],checks)
def exactAnalysis (analysis : Value) (files : List Snapshot) (documents : List (String×List String)) (omitLast : Bool := false) : Except String (Value×List (String×Bool)) := do
 let recorded ← sourcePrefix analysis files documents
 resolvedAnalysis recorded analysis omitLast
end SFT.Chemistry.DoubleLayerOrganizationAnalysis
