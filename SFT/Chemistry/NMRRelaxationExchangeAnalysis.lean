import SFT.Chemistry.NMRSpinCouplingAnalysis
namespace SFT.Chemistry.NMRRelaxationExchangeAnalysis
open SFT.Host NuclideCarrierAnalysis
open NMRExactTranslations NMRSourceSurface
abbrev V := Canonical.Value
abbrev authorities := NMRChemicalShiftAnalysis.authorities
abbrev sourcePrefix := NMRChemicalShiftAnalysis.sourcePrefix
abbrev fieldPath := NMRChemicalShiftAnalysis.fieldPath
abbrev decimalLE := NMRChemicalShiftAnalysis.decimalLE
abbrev counter := NMRSpinCouplingAnalysis.counter
abbrev unique := NMRSpinCouplingAnalysis.unique
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-NMR-RELAXATION-EXCHANGE-008"
def targetIds : List String := ["SFT-CHEM-ANAL-008-IDENTITY","SFT-CHEM-ANAL-008-RELAXATION-PROCESSES","SFT-CHEM-ANAL-008-COMPLETE-RELAXATION-VECTOR","SFT-CHEM-ANAL-008-EXCHANGE-STATES","SFT-CHEM-ANAL-008-COMPLETE-EXCHANGE-VECTOR","SFT-CHEM-ANAL-008-TIME-RATE-UNITS-ERRORS","SFT-CHEM-ANAL-008-STATUS-ADVERSE-ABSENT","SFT-CHEM-ANAL-008-COMPLETE-SOURCE"]

def resolvedAnalysis (analysis : V) (files : List Snapshot) (recorded : String) (sources pages htmls sourceBytes : Nat)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let row ← field analysis "anal_008"
 let t1 ← field row "complete_t1_vector" >>= array
 let rho ← field row "complete_t1rho_vector" >>= array
 let exchange ← field row "complete_hydrogen_exchange_vector" >>= array
 let frames ← exchange.mapM (fun x=>field x "saveframe" >>= text)
 let bytes ← SFT.Materials.MaterialSource.readSnapshot files (Text.append NMRChemicalShiftAnalysis.snapshotPrefix "bmrb-27257-summary.html")
 let summaryHtml := SourceText.casefold (String.ofList (Text.decode bytes.size bytes.data.toList))
 let t1ids ← t1.mapM (fun x=>fieldPath x ["raw","_T1.Entry_ID"] >>= text)
 let exchangeIds ← exchange.mapM (fun x=>fieldPath x ["raw","_H_exch_rate.Entry_ID"] >>= text)
 let t1meta ← field row "t1_list_metadata" >>= array
 let rhometa ← field row "t1rho_list_metadata" >>= array
 let exchmeta ← field row "exchange_list_metadata" >>= array
 let frequencies ← t1meta.mapM (fun x=>fieldPath x ["fields","_Heteronucl_T1_list.Spectrometer_frequency_1H"] >>= text)
 let t1frames ← t1.mapM (fun x=>field x "saveframe" >>= text)
 let rhoframes ← rho.mapM (fun x=>field x "saveframe" >>= text)
 let decimals ← exchange.mapM fun x=>do parseDecimal (← fieldPath x ["raw","_H_exch_rate.Val"] >>= text)
 let lower : DecimalToken := ⟨false,0,0⟩
 let upper : DecimalToken := ⟨false,9789,-4⟩
 let span := decimals.all (fun d=>decimalLE lower d && decimalLE d upper) && decimals.any (fun d=>decimalLE d lower) && decimals.any (fun d=>decimalLE upper d)
 let t1units ← t1meta.mapM (fun x=>fieldPath x ["fields","_Heteronucl_T1_list.T1_val_units"] >>= text)
 let rhounits ← rhometa.mapM (fun x=>fieldPath x ["fields","_Heteronucl_T1rho_list.T1rho_val_units"] >>= text)
 let exchunits ← exchmeta.mapM (fun x=>fieldPath x ["fields","_H_exch_rate_list.Val_units"] >>= text)
 let t1errors ← fieldPath row ["t1_missing_field_counts","_T1.Val_err"] >>= nat
 let rhoerrors ← fieldPath row ["t1rho_missing_field_counts","_T1rho.T1rho_val_err"] >>= nat
 let zeros ← field row "exchange_external_zero_inscription_count" >>= nat
 let rex ← fieldPath row ["t1rho_missing_field_counts","_T1rho.Rex_val"] >>= nat
 let errors ← fieldPath row ["exchange_missing_field_counts","_H_exch_rate.Val_err"] >>= nat
 let absent ← exchange.mapM fun x=>do
  let value ← fieldPath x ["raw","_H_exch_rate.Val"] >>= text
  if !Text.equal value "0" then pure true else do
   let mag ← fieldPath x ["exact_translation","_H_exch_rate.Val","native_magnitude"] >>= text
   pure (Text.equal mag "EmptyOne")
 let retained ← field row "all_values_errors_rates_absences_sites_processes_units_and_conditions_retained" >>= bool
 let decisions := [t1.length==148 && rho.length==148 && exchange.length==138 && t1ids.all (Text.equal "52365") && exchangeIds.all (Text.equal "27257"),
  t1meta.length==2 && rhometa.length==2 && (unique frequencies).length==2 && frequencies.all (fun x=>Text.equal x "600" || Text.equal x "700"),
  equal (counter t1frames) (.object [("heteronucl_T1_relaxation_1",.integer 74),("heteronucl_T1_relaxation_2",.integer 74)]) &&
   equal (counter rhoframes) (.object [("heteronucl_T1rho_relaxation_1",.integer 74),("heteronucl_T1rho_relaxation_2",.integer 74)]),
  Text.contains summaryHtml "apo and lactose-bound form" && equal (counter frames) (.object [("H_exch_rate_list_1",.integer 69),("H_exch_rate_list_2",.integer 69)]),
  exchange.length==138 && span,
  (unique t1units).length==1 && t1units.all (Text.equal "s") && (unique rhounits).length==1 && rhounits.all (Text.equal "s") &&
   (unique exchunits).length==1 && exchunits.all (Text.equal "min-1") && t1errors==0 && rhoerrors==0,
  zeros==11 && rex==148 && errors==138 && absent.all id,sources==10 && retained]
 let checks := targetIds.zip decisions
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then
  let failed := (checks.filter (fun x=> !x.2)).map (fun x=>Text.intercalate "" ["'",x.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered NMR comparison changed: ",tuple])
 let summary : V := .object [("measured_T1_rows",.integer 148),("observed_T1_span_s",.array [.text "0.4634",.text "1.3003"]),
  ("measured_T1rho_rows",.integer 148),("observed_T1rho_span_s",.array [.text "0.1175",.text "1.2083"]),
  ("hydrogen_exchange_rows",.integer 138),("observed_exchange_span_min_inverse",.array [.text "0 external unresolved inscription",.text "0.9789"]),
  ("external_zero_rate_inscriptions_translated_to_structural_EmptyOne",.integer 11),("unreported_Rex_rows",.integer 148),
  ("complete_family_source_count",.integer (.ofNat sources)),("complete_family_pdf_pages",.integer (.ofNat pages)),
  ("complete_family_html_documents",.integer (.ofNat htmls)),("complete_family_source_bytes",.integer (.ofNat sourceBytes)),
  ("complete_family_measured_row_count",.integer 1633),("complete_result_vector_sha256",.text recorded),
  ("implementation_distinct_raw_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_error_ambiguity_bound_condition_unit_signed_and_external_zero_inscriptions_retained",.boolean true)]
 pure (summary,checks)

def exactAnalysis (analysis inventory : V) (files : List Snapshot) (extracted : List Extracted)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (recorded,sources,pages,htmls,bytes) ← sourcePrefix analysis inventory files extracted
 resolvedAnalysis analysis files recorded sources pages htmls bytes omitLast
end SFT.Chemistry.NMRRelaxationExchangeAnalysis
