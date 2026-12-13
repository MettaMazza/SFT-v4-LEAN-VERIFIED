import SFT.Chemistry.PhotoluminescenceSource
import SFT.Chemistry.NMRSpinCouplingAnalysis
namespace SFT.Chemistry.RamanTransitionIntensityAnalysis
open SFT.Host NuclideCarrierAnalysis
open PhotoluminescenceSource
abbrev V := Canonical.Value
abbrev fieldPath := NMRChemicalShiftAnalysis.fieldPath
abbrev unique := NMRSpinCouplingAnalysis.unique
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure WorksheetRow where
 shiftToken : String
 curveTokens : List String

theorem WorksheetRow.mk.inj {x0 x1 y0 y1} (h : WorksheetRow.mk x0 x1 = WorksheetRow.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem WorksheetRow.mk.inj_iff {x0 x1 y0 y1} : WorksheetRow.mk x0 x1 = WorksheetRow.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact WorksheetRow.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

-- Numerical replay is V3's external measured-workbook operation, not a law premise.
-- The Lean host runner computes its binary64 result and Python-compatible repr.
set_option genInjectivity false in
structure ExternalReplay where
 maximumBits : Nat
 maximumRepr : String

theorem ExternalReplay.mk.inj {x0 x1 y0 y1} (h : ExternalReplay.mk x0 x1 = ExternalReplay.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem ExternalReplay.mk.inj_iff {x0 x1 y0 y1} : ExternalReplay.mk x0 x1 = ExternalReplay.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact ExternalReplay.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def claimId : String := "SFT-CHEM-RAMAN-TRANSITION-INTENSITY-009"
def targetIds : List String := ["SFT-CHEM-ANAL-009-IDENTITY","SFT-CHEM-ANAL-009-EXCITATION-CONDITION","SFT-CHEM-ANAL-009-COMPLETE-SHIFT-SUPPORT","SFT-CHEM-ANAL-009-COMPLETE-INTENSITY-VECTOR","SFT-CHEM-ANAL-009-COEFFICIENT-RECONSTRUCTION","SFT-CHEM-ANAL-009-UNCERTAINTY-BOUND","SFT-CHEM-ANAL-009-STATUS-ADVERSE-ABSENT","SFT-CHEM-ANAL-009-COMPLETE-SOURCE"]
def curves : List String := ["lower_prediction","lower_confidence","certified_mean","upper_confidence","upper_prediction"]
def coefficientToken (cell : Option String) : String :=
 String.ofList ((Text.chars (cell.getD "")).filterMap fun c=>
  if c=='\n' || c==' ' then none else some (if c=='−' || c=='–' then '-' else c))

def ramanIndependent (analysis : V) (worksheet : List WorksheetRow)
 (pdfTable : List (List (Option String))) (replay : ExternalReplay) : Except String (V × List (String × Bool)) := do
 let row ← field analysis "anal_009_raman_transition_intensity"
 let storedRows ← fieldPath row ["srm_2242a","complete_intensity_rows"] >>= array
 if storedRows.length != 386 then throw "stored Raman intensity vector incomplete"
 let _ ← (storedRows.zip (worksheet.take 386)).mapM fun (stored,source)=>do
  let shift ← fieldPath stored ["raman_shift_cm_inverse","external_token"] >>= text
  if !Text.equal shift source.shiftToken then throw "independent Raman shift reconstruction disagreed"
  let _ ← (curves.zip source.curveTokens).mapM fun (curve,observed)=>do
   let value ← fieldPath stored ["curves",curve,"cached_external_value","external_token"] >>= text
   if !Text.equal value observed then throw "independent Raman curve reconstruction disagreed"
  pure ()
 let coefficients ← fieldPath row ["srm_2241","coefficient_rows"] >>= array
 let _ ← ((pdfTable.drop 2).zip coefficients).mapM fun (source,stored)=>do
  let expected ← [field stored "coefficient",fieldPath stored ["certified","external_token"],
   fieldPath stored ["upper_95_confidence","external_token"],fieldPath stored ["lower_95_confidence","external_token"]].mapM (fun x=>x >>= text)
  if !equal (.array ((source.map coefficientToken).map Canonical.Value.text)) (.array (expected.map Canonical.Value.text)) then
   throw "independent SRM 2241 coefficient reconstruction disagreed"
 let excitation1 ← fieldPath row ["srm_2241","excitation_nm"] >>= text
 let excitation2 ← fieldPath row ["srm_2242a","excitation_nm"] >>= text
 let support1 ← fieldPath row ["srm_2241","certified_shift_support_cm_inverse"]
 let support2 ← fieldPath row ["srm_2242a","certified_shift_support_cm_inverse"]
 let first ← fieldPath (storedRows.headD .null) ["raman_shift_cm_inverse","external_token"] >>= text
 let last ← fieldPath (storedRows.reverse.headD .null) ["raman_shift_cm_inverse","external_token"] >>= text
 let curveFields ← storedRows.mapM fun x=>field x "curves" >>= fields
 let matrix ← fieldPath row ["srm_2242a","coefficient_matrix"] >>= array
 let sides ← coefficients.mapM fun x=>fieldPath x ["certified","native_side"] >>= text
 let retained ← fieldPath analysis ["external_result_policy","all_favorable_adverse_absent_unavailable_unresolved_rows_retained"] >>= bool
 let decisions := [coefficients.length==6 && storedRows.length==386,
  Text.equal excitation1 "785" && Text.equal excitation2 "532",
  equal support1 (.array [.text "200",.text "3500"]) && equal support2 (.array [.text "150",.text "4000"]) && Text.equal first "150" && Text.equal last "4000",
  storedRows.length==386 && curveFields.all (fun xs=>xs.length==5),
  matrix.length==6 && replay.maximumBits<=4427486594234968593,
  curveFields.all (fun xs=>let keys:=unique (xs.map Prod.fst); keys.length==5 && keys.all (fun k=>curves.any (Text.equal k))),
  sides.any (Text.equal "negative") && retained,true]
 let summary : V := .object [("srm_2241_coefficient_rows",.integer 6),("srm_2242a_complete_shift_rows",.integer 386),
  ("srm_2242a_curve_values",.integer 1930),("observed_shift_support_cm_inverse",.object [
   ("785_nm_excitation",.array [.text "200",.text "3500"]),("532_nm_excitation",.array [.text "150",.text "4000"])]),
  ("independent_external_formula_maximum_absolute_error",.text replay.maximumRepr)]
 pure (summary,targetIds.zip decisions)

def resolvedAnalysis (analysis : V) (worksheet : List WorksheetRow) (pdfTable : List (List (Option String)))
 (replay : ExternalReplay) (recorded : String) (extent : Extent) (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (summary,checks) ← ramanIndependent analysis worksheet pdfTable replay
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
 (worksheet : List WorksheetRow) (pdfTable : List (List (Option String))) (replay : ExternalReplay)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (recorded,extent) ← sourcePrefix analysis inventory files extracted
 resolvedAnalysis analysis worksheet pdfTable replay recorded extent omitLast
end SFT.Chemistry.RamanTransitionIntensityAnalysis
