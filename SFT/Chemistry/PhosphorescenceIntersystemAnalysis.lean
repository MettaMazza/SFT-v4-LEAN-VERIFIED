import SFT.Chemistry.PhotoluminescenceSource
import SFT.Chemistry.NMRChemicalShiftAnalysis
namespace SFT.Chemistry.PhosphorescenceIntersystemAnalysis
open SFT.Host NuclideCarrierAnalysis PhotoluminescenceSource
abbrev V := Canonical.Value
abbrev fieldPath := NMRChemicalShiftAnalysis.fieldPath
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000

def claimId : String := "SFT-CHEM-PHOSPHORESCENCE-INTERSYSTEM-011"
def targetIds : List String := ["SFT-CHEM-ANAL-011-IDENTITY-SPIN-PATH","SFT-CHEM-ANAL-011-INTERSYSTEM-TRANSITION","SFT-CHEM-ANAL-011-COMPLETE-EMISSION-SUPPORT","SFT-CHEM-ANAL-011-COMPLETE-LIFETIME-VECTOR","SFT-CHEM-ANAL-011-TEMPERATURE-SOLVENT-CONDITION","SFT-CHEM-ANAL-011-OBSERVED-NONOBSERVED-PARTITION","SFT-CHEM-ANAL-011-STATUS-ADVERSE-ABSENT","SFT-CHEM-ANAL-011-COMPLETE-SOURCE"]

def phosphorescenceIndependent (analysis : V) (xmlPassageTexts : List String) : Except String (V × List (String × Bool)) := do
 let passages := xmlPassageTexts.filter (fun x=> !x.isEmpty)
 let row ← field analysis "anal_011_phosphorescence_intersystem"
 let tableMatches := passages.filter (fun x=>Text.contains x "746.8 ± 56.3" && Text.contains x "BbN23T")
 let sourceTable ← fieldPath row ["complete_table_4","raw_table_text"] >>= text
 if !equal (.array (tableMatches.map Canonical.Value.text)) (.array [.text sourceTable]) then throw "independent phosphorescence Table 4 reconstruction disagreed"
 let records ← fieldPath row ["complete_table_4","rows"] >>= array
 let tokens := ((Text.chars (tableMatches.headD "")).splitOn '\t').map String.ofList |>.filter (fun x=> !(NMRSourceLoops.stripped x).isEmpty)
 let _ ← records.mapM fun record=>do
  let required ← [field record "compound",field record "excitation_emission_nm",fieldPath record ["delay_ms","external_token"],
   fieldPath record ["gate_ms","external_token"],fieldPath record ["lifetime_77K_ms","external_token"],
   fieldPath record ["lifetime_4_2K_ms","external_token"],field record "statistical_equivalence_inscription"].mapM (fun x=>x >>= text)
  if !(required.all (fun item=>tokens.any (fun token=>Text.contains token item))) then throw "independent phosphorescence row reconstruction disagreed"
 let fullText := Text.intercalate "\n" passages
 let custody ← field row "favorable_adverse_absent_unavailable_custody" >>= array
 let terms ← custody.mapM (fun x=>field x "required_term" >>= text)
 let allTerms := terms.all (fun term=>Text.contains fullText term)
 if !allTerms then throw "phosphorescence adverse/absence custody changed"
 let compounds ← records.mapM (fun x=>field x "compound" >>= text)
 let supports ← records.mapM (fun x=>field x "excitation_emission_nm" >>= text)
 let sides ← records.mapM fun x=>do
  let a ← fieldPath x ["lifetime_77K_ms","native_side"] >>= text
  let b ← fieldPath x ["lifetime_4_2K_ms","native_side"] >>= text
  pure (Text.equal a b && Text.equal b "positive")
 let oaStatus ← field row "oa_package_status" >>= text
 let passageCount ← field row "passage_count" >>= nat
 let decisions := [records.length==3 && compounds.all (fun x=>(Text.chars "BbN").isPrefixOf (Text.chars x)),
  Text.contains fullText "efficient intersystem crossing conversion",supports.all (fun x=>Text.contains x "/"),
  records.length==3 && sides.all id,Text.contains fullText "n-octane" && Text.contains fullText "77 K" && Text.contains fullText "4.2 K",
  Text.contains fullText "None of the anthrathiophenes showed phosphorescence at 77 K and 4.2 K" && Text.contains fullText "contribution of phosphorescence",
  allTerms && Text.contains oaStatus "unavailable",passageCount==passages.length && passages.length==142]
 let low ← records.mapM (fun x=>fieldPath x ["lifetime_77K_ms","external_token"])
 let high ← records.mapM (fun x=>fieldPath x ["lifetime_4_2K_ms","external_token"])
 let summary : V := .object [("complete_phosphorescence_lifetime_rows",.integer 3),("temperature_points_K",.array [.text "77",.text "4.2"]),
  ("observed_lifetime_77K_ms",.array low),("observed_lifetime_4_2K_ms",.array high),
  ("favorable_adverse_absent_unavailable_custody_classes",.integer (.ofNat terms.length)),("complete_bioc_passages",.integer (.ofNat passages.length))]
 pure (summary,targetIds.zip decisions)

def resolvedAnalysis (analysis : V) (xmlPassageTexts : List String) (recorded : String) (extent : Extent)
 (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (summary,checks) ← phosphorescenceIndependent analysis xmlPassageTexts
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
 (xmlPassageTexts : List String) (omitLast : Bool := false) : Except String (V × List (String × Bool)) := do
 let (recorded,extent) ← sourcePrefix analysis inventory files extracted
 resolvedAnalysis analysis xmlPassageTexts recorded extent omitLast
end SFT.Chemistry.PhosphorescenceIntersystemAnalysis
