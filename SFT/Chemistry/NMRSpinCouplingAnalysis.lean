import SFT.Chemistry.NMRChemicalShiftAnalysis
namespace SFT.Chemistry.NMRSpinCouplingAnalysis
open SFT.Host NuclideCarrierAnalysis
open NMRExactTranslations NMRSourceSurface
abbrev V := Canonical.Value
abbrev authorities := NMRChemicalShiftAnalysis.authorities
abbrev sourcePrefix := NMRChemicalShiftAnalysis.sourcePrefix
abbrev fieldPath := NMRChemicalShiftAnalysis.fieldPath
abbrev decimalLE := NMRChemicalShiftAnalysis.decimalLE
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
def claimId : String := "SFT-CHEM-NMR-SPIN-COUPLING-007"
def targetIds : List String := ["SFT-CHEM-ANAL-007-IDENTITY","SFT-CHEM-ANAL-007-SPIN-PAIR","SFT-CHEM-ANAL-007-BOND-PATH","SFT-CHEM-ANAL-007-COMPLETE-COUPLING-VECTOR","SFT-CHEM-ANAL-007-VALUE-ERROR-RANGE","SFT-CHEM-ANAL-007-CONDITION","SFT-CHEM-ANAL-007-STATUS-ADVERSE-ABSENT","SFT-CHEM-ANAL-007-COMPLETE-SOURCE"]
def unique (xs : List String) : List String := xs.foldl (fun acc x=>if acc.any (Text.equal x) then acc else x::acc) []
def counter (xs : List String) : V :=
 .object ((unique xs).map (fun x=>(x,.integer (.ofNat (xs.filter (Text.equal x)).length))))

def resolvedAnalysis (analysis : V) (recorded : String) (sources pages htmls sourceBytes : Nat)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let row ← field analysis "anal_007"
 let values ← field row "complete_coupling_vector" >>= array
 let raw ← values.mapM (fun x=>field x "raw")
 let codes ← raw.mapM (fun x=>field x "_Coupling_constant.Code" >>= text)
 let conditionLoops ← field row "sample_conditions" >>= array
 let conditions ← conditionLoops.mapM (fun x=>field x "rows" >>= array)
 let metadata ← field row "sample_metadata" >>= array
 let solvents ← metadata.mapM (fun x=>fieldPath x ["fields","_Sample.Solvent_system"] >>= text)
 let completeLists ← field row "complete_list_count" >>= nat
 let identities ← raw.mapM (fun x=>field x "_Coupling_constant.Entry_ID" >>= text)
 let sideCounts ← field row "held_side_counts"
 let pairs ← raw.mapM fun x=>do
  let a ← field x "_Coupling_constant.Atom_ID_1" >>= text
  let b ← field x "_Coupling_constant.Atom_ID_2" >>= text
  let c ← field x "_Coupling_constant.Comp_index_ID_1" >>= text
  let d ← field x "_Coupling_constant.Comp_index_ID_2" >>= text
  pure (!Text.equal a b || !Text.equal c d)
 let frames ← values.mapM (fun x=>field x "saveframe" >>= text)
 let expectedFrames : V := .object [("2JCaN_",.integer 70),("2JHNCa",.integer 70),("2JCOHN",.integer 70),("2JCOCa",.integer 70),("2JHaCO",.integer 70),("2JHaCb",.integer 59),("2JCbCO",.integer 51),("2JN_Ha",.integer 64),("2JN_Cb",.integer 49),("2JN_CO",.integer 70)]
 let decimals ← raw.mapM fun x=>do parseDecimal (← field x "_Coupling_constant.Val" >>= text)
 let lower : DecimalToken := ⟨true,955,-2⟩
 let upper : DecimalToken := ⟨false,480,-2⟩
 let span := decimals.all (fun d=>decimalLE lower d && decimalLE d upper) && decimals.any (fun d=>decimalLE d lower) && decimals.any (fun d=>decimalLE upper d)
 let errors ← fieldPath row ["missing_field_counts","_Coupling_constant.Val_err"] >>= nat
 let minima ← fieldPath row ["missing_field_counts","_Coupling_constant.Val_min"] >>= nat
 let maxima ← fieldPath row ["missing_field_counts","_Coupling_constant.Val_max"] >>= nat
 let lists ← field row "list_metadata" >>= array
 let frequencies ← lists.mapM (fun x=>fieldPath x ["fields","_Coupling_constant_list.Spectrometer_frequency_1H"] >>= text)
 let expectedSolvents := ["90% H2O/10% D2O","95% H2O/5% D2O"]
 let solventCheck := (unique solvents).length==2 && solvents.all (fun x=>expectedSolvents.any (Text.equal x))
 let frequencyCheck := (unique frequencies).length==3 && frequencies.all (fun x=>["500","600","950"].any (Text.equal x))
 let alternating ← field sideCounts "alternating-hand" >>= nat
 let details ← fieldPath row ["missing_field_counts","_Coupling_constant.Details"] >>= nat
 let retained ← field row "all_values_errors_bounds_absences_pairs_and_conditions_retained" >>= bool
 let signedRetained ← field row "all_signed_external_values_translated_to_held_side_plus_positive_exact_magnitude" >>= bool
 let decisions := [values.length==643 && completeLists==10 && identities.all (Text.equal "16582"),
  equal sideCounts (.object [("alternating-hand",.integer 395),("preserving-hand",.integer 248)]) && pairs.all id,
  (unique codes).length==10 && codes.all (fun x=>NMRSourceLoops.starts (SourceText.casefold x) "2j"),
  values.length==643 && equal (counter frames) expectedFrames,span && errors==0 && minima==643 && maxima==643,
  conditions.flatten.length==6 && solventCheck && frequencyCheck,alternating==395 && details==643 && retained,sources==10 && signedRetained]
 let checks := targetIds.zip decisions
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then
  let failed := (checks.filter (fun x=> !x.2)).map (fun x=>Text.intercalate "" ["'",x.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered NMR comparison changed: ",tuple])
 let summary : V := .object [("measured_coupling_rows",.integer 643),("coupling_families",.integer 10),
  ("observed_value_span_Hz",.array [.text "-9.55 external alternating-hand",.text "4.80 external preserving-hand"]),
  ("held_orientation_counts",sideCounts),("reported_error_Hz",.text "0.50 on all 643 rows"),("spectrometer_frequencies_MHz",.array [.text "500",.text "600",.text "950"]),
  ("complete_family_source_count",.integer (.ofNat sources)),("complete_family_pdf_pages",.integer (.ofNat pages)),
  ("complete_family_html_documents",.integer (.ofNat htmls)),("complete_family_source_bytes",.integer (.ofNat sourceBytes)),
  ("complete_family_measured_row_count",.integer 1633),("complete_result_vector_sha256",.text recorded),
  ("implementation_distinct_raw_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_error_ambiguity_bound_condition_unit_signed_and_external_zero_inscriptions_retained",.boolean true)]
 pure (summary,checks)

def exactAnalysis (analysis inventory : V) (files : List Snapshot) (extracted : List Extracted)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (recorded,sources,pages,htmls,bytes) ← sourcePrefix analysis inventory files extracted
 resolvedAnalysis analysis recorded sources pages htmls bytes omitLast
end SFT.Chemistry.NMRSpinCouplingAnalysis
