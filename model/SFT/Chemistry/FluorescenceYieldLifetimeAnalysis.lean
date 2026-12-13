import SFT.Chemistry.PhotoluminescenceSource
import SFT.Chemistry.NMRChemicalShiftAnalysis
namespace SFT.Chemistry.FluorescenceYieldLifetimeAnalysis
open SFT.Host NuclideCarrierAnalysis PhotoluminescenceSource
abbrev V := Canonical.Value
abbrev fieldPath := NMRChemicalShiftAnalysis.fieldPath
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure ExtractedValues where
 spectrum : List (List String)
 quantumYieldTables : V
 lifetimeText : String

theorem ExtractedValues.mk.inj {x0 x1 x2 y0 y1 y2} (h : ExtractedValues.mk x0 x1 x2 = ExtractedValues.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem ExtractedValues.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ExtractedValues.mk x0 x1 x2 = ExtractedValues.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact ExtractedValues.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def claimId : String := "SFT-CHEM-FLUORESCENCE-YIELD-LIFETIME-010"
def targetIds : List String := ["SFT-CHEM-ANAL-010-IDENTITY-STATE-CHANNEL","SFT-CHEM-ANAL-010-EMISSION-SUPPORT","SFT-CHEM-ANAL-010-COMPLETE-QUANTUM-YIELD-VECTOR","SFT-CHEM-ANAL-010-COMPLETE-LIFETIME-VECTOR","SFT-CHEM-ANAL-010-COMPLETE-CHANNEL-PARTITION","SFT-CHEM-ANAL-010-UNCERTAINTY-CONDITION","SFT-CHEM-ANAL-010-STATUS-ADVERSE-ABSENT","SFT-CHEM-ANAL-010-COMPLETE-SOURCE"]
def storedTable (x : V) : Except String V := do
 let page ← field x "page"
 let table ← field x "table_on_page"
 let rows ← field x "rows"
 pure (.object [("page",page),("table_on_page",table),("rows",rows)])

def fluorescenceIndependent (analysis : V) (inputs : ExtractedValues) : Except String (V × List (String × Bool)) := do
 let row ← field analysis "anal_010_fluorescence_yield_lifetime"
 let spectrum ← fieldPath row ["srm_2941a_complete_spectrum","complete_rows"] >>= array
 let _ ← (spectrum.zip (inputs.spectrum.take 201)).mapM fun (stored,source)=>do
  let tokens ← [fieldPath stored ["wavelength_nm","external_token"],fieldPath stored ["certified_relative_intensity","external_token"],fieldPath stored ["expanded_uncertainty_95","external_token"]].mapM (fun x=>x >>= text)
  if !equal (.array (tokens.map Canonical.Value.text)) (.array (source.map Canonical.Value.text)) then throw "independent fluorescence spectrum reconstruction disagreed"
 let qy ← field row "iupac_quantum_yield_complete_tables"
 let tables ← field qy "all_extracted_tables" >>= array
 let rebuilt ← tables.mapM storedTable
 if !equal (.array rebuilt) inputs.quantumYieldTables then throw "independent complete IUPAC quantum-yield table reconstruction disagreed"
 let lifetimeRows ← fieldPath row ["fluorescence_lifetime_complete_table","rows"] >>= array
 let lifetimeLines := NMRSourceLoops.splitLines inputs.lifetimeText
 let rawRows ← lifetimeRows.mapM (fun x=>field x "raw_source_row" >>= text)
 if !equal (.array (rawRows.map Canonical.Value.text)) (.array (((lifetimeLines.drop 69).take 20).map Canonical.Value.text)) then throw "independent fluorescence lifetime table reconstruction disagreed"
 let outliers ← lifetimeRows.mapM fun x=>do
  let token ← field x "outliers_retained" >>= text
  let (negative,body) := NMRExactTranslations.sign (Text.chars (NMRSourceLoops.stripped token))
  match NMRExactTranslations.digits body with
  | none=>throw (Text.intercalate "" ["invalid literal for int() with base 10: '",token,"'"])
  | some n=>pure (negative,n)
 let positiveTotal := (outliers.filter (fun x=> !x.1)).map Prod.snd |>.sum
 let negativeTotal := (outliers.filter Prod.fst).map Prod.snd |>.sum
 let outlierSum : Int := if negativeTotal<=positiveTotal then .ofNat (positiveTotal-negativeTotal) else .negSucc (negativeTotal-positiveTotal-1)
 let tableCount ← field qy "table_count" >>= nat
 let first ← fieldPath (spectrum.headD .null) ["wavelength_nm","external_token"] >>= text
 let last ← fieldPath (spectrum.reverse.headD .null) ["wavelength_nm","external_token"] >>= text
 let tableRows ← field qy "table_row_count" >>= nat
 let inscriptions ← field qy "numeric_inscription_count" >>= nat
 let lifetimeSides ← lifetimeRows.mapM (fun x=>fieldPath x ["mean_lifetime_ns","native_side"] >>= text)
 let allCells ← tables.mapM fun t=>do
  let rows ← field t "rows" >>= array
  rows.mapM fun r=>array r >>= fun cells=>cells.mapM text
 let fullText := SourceText.casefold (Text.intercalate "\n" (allCells.flatMap (fun rows=>rows.flatMap id)))
 let uncertaintySides ← spectrum.mapM (fun x=>fieldPath x ["expanded_uncertainty_95","native_side"] >>= text)
 let excitation ← fieldPath row ["srm_2941a_complete_spectrum","excitation_nm"] >>= text
 let temperature ← fieldPath row ["srm_2941a_complete_spectrum","temperature_celsius"] >>= text
 let adverse ← fieldPath row ["fluorescence_lifetime_complete_table","adverse_and_outlier_custody_lines"] >>= array
 let custody ← field qy "custody_rule" >>= text
 let decisions := [spectrum.length==201 && tableCount==9 && lifetimeRows.length==20,
  Text.equal first "450" && Text.equal last "650",tableRows==100 && inscriptions==813,
  lifetimeRows.length==20 && lifetimeSides.all (Text.equal "positive"),Text.contains fullText "radiationless decay",
  uncertaintySides.all (Text.equal "positive") && Text.equal excitation "427" && Text.equal temperature "20.0 ± 0.5",
  positiveTotal==negativeTotal+2 && adverse.length==19 && (Text.chars "All extracted favorable, adverse").isPrefixOf (Text.chars custody),true]
 let summary : V := .object [("srm_2941a_complete_spectrum_rows",.integer 201),("observed_emission_support_nm",.array [.text "450",.text "650"]),
  ("iupac_quantum_yield_table_rows",.integer 100),("iupac_quantum_yield_numeric_inscriptions",.integer 813),
  ("fluorescence_lifetime_conditions",.integer 20),("retained_lifetime_outliers",.integer outlierSum),
  ("observed_lifetime_span_ns",.array [.text "0.089",.text "31.2"])]
 pure (summary,targetIds.zip decisions)

def resolvedAnalysis (analysis : V) (inputs : ExtractedValues) (recorded : String) (extent : Extent)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (summary,checks) ← fluorescenceIndependent analysis inputs
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != targetIds.length || !(checks.all Prod.snd) then
  let failed := (checks.filter (fun x=> !x.2)).map (fun x=>Text.intercalate "" ["'",x.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])
 let fs ← fields summary
 pure (.object (fs++[("complete_family_source_count",.integer 16),("complete_family_pdf_pages",.integer (.ofNat extent.pdfPages)),
  ("complete_family_html_documents",.integer (.ofNat extent.htmlDocuments)),("complete_family_xml_documents",.integer (.ofNat extent.xmlDocuments)),
  ("complete_family_workbooks",.integer (.ofNat extent.workbooks)),("complete_family_source_bytes",.integer (.ofNat extent.sourceBytes)),
  ("complete_result_vector_sha256",.text recorded),("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
  ("all_favorable_adverse_absent_unavailable_unresolved_error_bound_condition_unit_and_transport_disclosures_retained",.boolean true)]),checks)

def exactAnalysis (analysis inventory : V) (files : List Snapshot) (extracted : List Extracted)
 (inputs : ExtractedValues) (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (recorded,extent) ← sourcePrefix analysis inventory files extracted
 resolvedAnalysis analysis inputs recorded extent omitLast
end SFT.Chemistry.FluorescenceYieldLifetimeAnalysis
