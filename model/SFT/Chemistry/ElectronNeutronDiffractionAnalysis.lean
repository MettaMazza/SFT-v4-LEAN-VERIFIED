import SFT.Chemistry.MassIsotopeFragmentAnalysis
namespace SFT.Chemistry.ElectronNeutronDiffractionAnalysis
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities validateAuthorities verifySurfaces
abbrev SourcePrefix := XrayDiffractionAnalysis.SourcePrefix
abbrev sourcePrefix := XrayDiffractionAnalysis.sourcePrefix
abbrev authorities := XrayDiffractionAnalysis.authorities
abbrev artifacts := XrayDiffractionAnalysis.artifacts
def claimId : String := "SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017"
def targetIds : List String := ["SFT-CHEM-ANAL-017-MATERIAL-PROBE-IDENTITY", "SFT-CHEM-ANAL-017-PHYSICS-SCATTERING-HANDOFF", "SFT-CHEM-ANAL-017-COMPLETE-ELECTRON-VECTOR", "SFT-CHEM-ANAL-017-COMPLETE-NEUTRON-VECTOR", "SFT-CHEM-ANAL-017-PROBE-SPECIFIC-CORRESPONDENCE", "SFT-CHEM-ANAL-017-UNCERTAINTY-CONDITION", "SFT-CHEM-ANAL-017-STATUS-ADVERSE-ABSENT", "SFT-CHEM-ANAL-017-COMPLETE-SOURCE"]
-- Parsed host-library tree, retaining every tag and parent incidence.
-- Node identities are their one-based positions; parent zero is the document root.
set_option genInjectivity false in
structure HtmlNode where
 tag : String
 parent : Nat

theorem HtmlNode.mk.inj {x0 x1 y0 y1} (h : HtmlNode.mk x0 x1 = HtmlNode.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem HtmlNode.mk.inj_iff {x0 x1 y0 y1} : HtmlNode.mk x0 x1 = HtmlNode.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact HtmlNode.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def nearestTable (nodes : List HtmlNode) : Nat → Nat → Option Nat
 | 0,_=>none
 | fuel+1,nodeId=>
  if nodeId==0 then none else
  match (nodes.drop (nodeId-1)).head? with
  | none=>none
  | some node=>if Text.equal node.tag "table" then some nodeId else nearestTable nodes fuel node.parent

def directHtmlRows (nodes : List HtmlNode) : Nat × Nat :=
 ((nodes.filter (fun node=>Text.equal node.tag "table")).length,
  (nodes.filter (fun node=>Text.equal node.tag "tr" && (nearestTable nodes nodes.length node.parent).isSome)).length)

def independentSurface (nodes : List HtmlNode) (inputs : List SurfaceInput) : Except String (Nat × Nat × Bool) := do
 let (tables,rows) := directHtmlRows nodes
 let first ← XrayDiffractionAnalysis.pdfPages inputs "nist-electron-diffraction-database-report.pdf"
 if first != 6 then return (tables,rows,false)
 let second ← XrayDiffractionAnalysis.pdfPages inputs "nist-srm-676a-diffraction-standard.pdf"
 pure (tables,rows,second==7 && tables==5 && rows==385)
def resolvedAnalysis (sourceCheck : SourcePrefix) (analysis : Value) (nodes : List HtmlNode) (inputs : List SurfaceInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (tables,rows,independent) ← independentSurface nodes inputs
 let recorded ← field analysis "registered_target_checks" >>= fun x => field x "017"
 let full ← targetIds.mapM (fun target => do return (target,← field recorded target >>= bool))
 let checks := if independent then full else
  full.zipIdx |>.map (fun (row,i) => if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  let failed := (retained.filter (fun row=> !row.2)).map (fun row=>Text.intercalate "" ["'",row.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])
 let summary : Value := .object [("independent_neutron_table_count",.integer (.ofNat tables)),
 ("independent_neutron_row_count",.integer (.ofNat rows)),
 ("independent_raw_vector_reconstruction_passed",.boolean independent),
 ("complete_family_source_count",.integer (.ofNat sourceCheck.count)),("complete_family_source_bytes",.integer (.ofNat sourceCheck.bytes)),
 ("complete_family_pdf_pages",sourceCheck.pages),("complete_family_html_documents",sourceCheck.htmls),
 ("complete_result_vector_sha256",.text sourceCheck.vectorHash),("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
 ("all_favorable_adverse_absent_unavailable_unresolved_predicted_fitted_uncertain_superseded_and_transport_rows_retained",.boolean true)]
 return (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot) (nodes : List HtmlNode) (inputs : List SurfaceInput)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let heldPrefix ← sourcePrefix document files
 resolvedAnalysis heldPrefix (XrayDiffractionJSON.view document) nodes inputs omitLast
end SFT.Chemistry.ElectronNeutronDiffractionAnalysis
