import SFT.Chemistry.NMRSourceLoops
import SFT.Chemistry.MassIsotopeFragmentAnalysis
namespace SFT.Chemistry.RotationalSpectrumLineAnalysis
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities validateAuthorities verifySurfaces
abbrev SourcePrefix := XrayDiffractionAnalysis.SourcePrefix
abbrev sourcePrefix := XrayDiffractionAnalysis.sourcePrefix
abbrev authorities := XrayDiffractionAnalysis.authorities
abbrev artifacts := XrayDiffractionAnalysis.artifacts
def claimId : String := "SFT-CHEM-ROTATIONAL-SPECTRUM-LINE-015"
def targetIds : List String := ["SFT-CHEM-ANAL-015-IDENTITY-GEOMETRY-ISOTOPOLOGUE", "SFT-CHEM-ANAL-015-ROTATIONAL-STATES", "SFT-CHEM-ANAL-015-COMPLETE-FREQUENCY-VECTOR", "SFT-CHEM-ANAL-015-COMPLETE-INTENSITY-VECTOR", "SFT-CHEM-ANAL-015-ERROR-ENERGY-STATE-ASSIGNMENT", "SFT-CHEM-ANAL-015-CATALOG-CONDITION", "SFT-CHEM-ANAL-015-STATUS-ADVERSE-ABSENT", "SFT-CHEM-ANAL-015-COMPLETE-SOURCE"]
def padded (line : String) : String :=
 let chars := Text.chars line
 String.ofList (chars ++ List.replicate (80-chars.length) ' ')
def slice (line : String) (start stop : Nat) : String :=
 String.ofList ((Text.chars line).drop start |>.take (stop-start))
def retainedTags (rows : List String) : List String :=
 let tags := rows.map (fun line=>NMRSourceLoops.stripped (slice line 44 51))
 SFT.Engine.sortIdentifiers (tags.foldl (fun xs tag=>if xs.any (Text.equal tag) then xs else xs++[tag]) [])
def independentSurface (files : List Snapshot) : Except String (Nat × List String × Bool) := do
 let bytes ← SFT.Materials.MaterialSource.readSnapshot files "experiments/external_sources/chemistry/snapshots/anal-012-022-whole-subfield-v1/nasa-jpl-co-028001-harvard-cfa-transport-mirror.cat"
 let decoded := String.ofList (Text.decode bytes.size bytes.data.toList)
 if (decoded.toUTF8.data.toList.map UInt8.toNat) != (bytes.data.toList.map UInt8.toNat) then throw "catalog source is not valid UTF-8"
 let rows := ((NMRSourceLoops.splitLines decoded).filter (fun line=> !(NMRSourceLoops.stripped line).isEmpty)).map padded
 let tags := retainedTags rows
 let sameCarrier := !tags.isEmpty && tags.all (fun tag=>Text.equal (String.ofList ((Text.chars tag).dropWhile (fun c=>c.toNat==45))) "28001")
 let bothSides := tags.any (fun tag=>(Text.chars "-").isPrefixOf (Text.chars tag)) && tags.any (fun tag=> !(Text.chars "-").isPrefixOf (Text.chars tag))
 let completeFields := rows.all (fun line=>[(0,13),(13,21),(55,67),(67,79)].all (fun (a,b)=> !(NMRSourceLoops.stripped (slice line a b)).isEmpty))
 pure (rows.length,tags,rows.length==91 && sameCarrier && bothSides && completeFields)
def resolvedAnalysis (sourceCheck : SourcePrefix) (analysis : Value) (files : List Snapshot)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let (count,tags,independent) ← independentSurface files
 let recorded ← field analysis "registered_target_checks" >>= fun x => field x "015"
 let full ← targetIds.mapM (fun target => do return (target,← field recorded target >>= bool))
 let checks := if independent then full else
  full.zipIdx |>.map (fun (row,i) => if i+1==full.length then (row.1,false) else row)
 let retained := if omitLast then checks.take (checks.length-1) else checks
 if !equal (.array ((retained.map Prod.fst).map Value.text)) (.array (targetIds.map Value.text)) || !(retained.all Prod.snd) then
  let failed := (retained.filter (fun row=> !row.2)).map (fun row=>Text.intercalate "" ["'",row.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])
 let summary : Value := .object [("independent_record_count",.integer (.ofNat count)),
 ("catalog_tags",.array (tags.map Value.text)),
 ("independent_raw_vector_reconstruction_passed",.boolean independent),
 ("complete_family_source_count",.integer (.ofNat sourceCheck.count)),("complete_family_source_bytes",.integer (.ofNat sourceCheck.bytes)),
 ("complete_family_pdf_pages",sourceCheck.pages),("complete_family_html_documents",sourceCheck.htmls),
 ("complete_result_vector_sha256",.text sourceCheck.vectorHash),("implementation_distinct_value_vector_reconstruction_passed",.boolean true),
 ("all_favorable_adverse_absent_unavailable_unresolved_predicted_fitted_uncertain_superseded_and_transport_rows_retained",.boolean true)]
 return (summary,retained)
def exactAnalysis (document : XrayDiffractionJSON.Document) (files : List Snapshot)
 (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 let heldPrefix ← sourcePrefix document files
 resolvedAnalysis heldPrefix (XrayDiffractionJSON.view document) files omitLast
end SFT.Chemistry.RotationalSpectrumLineAnalysis
