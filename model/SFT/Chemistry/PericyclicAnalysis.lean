import SFT.Chemistry.PericyclicSource
import SFT.Chemistry.RearrangementAnalysis
namespace SFT.Chemistry.PericyclicAnalysis
open SFT.Host
open JointCorrelationTargets (field text)
open ConformerPrediction (get equal)
open ConformerAnalysis (array)
abbrev J := Canonical.Value
set_option genInjectivity false in
/-- Text is the original ElementTree itertext content after its whitespace normalization;
    image records the original inline-graphic xlink attribute, including absence. -/
structure Cell where
 cleanText : String
 image : Option String
theorem Cell.mk.inj {a0 b0 : String} {a1 b1 : Option String} (h : Cell.mk a0 a1 = Cell.mk b0 b1) : a0 = b0 ∧ a1 = b1 := by cases h; exact ⟨rfl,rfl⟩
theorem Cell.mk.inj_iff {a0 b0 : String} {a1 b1 : Option String} : Cell.mk a0 a1 = Cell.mk b0 b1 ↔ a0 = b0 ∧ a1 = b1 := by
  refine ⟨Cell.mk.inj,?_⟩
  rintro ⟨h0,h1⟩
  cases h0
  cases h1
  rfl
set_option genInjectivity false in
structure Input where
 source : PericyclicSource.Input
 inventory : J
 tableRows : Option (List (List Cell))
 articlePages : List String
 supplementPages : List String
 pericyclicDefinition : J
 cycloadditionDefinition : J
 analysisHash : String
 inventoryHash : String

theorem Input.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Input.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Input.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Input.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Input.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Input.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Input.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl

abbrev analysisPath := "experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/complete-postseal-analysis-v1.json"
def analysisHash : String := "sha256:93c98ac499a34a654e87e1e81fa3ae40d06a5ae8e0efc68ff5550951355b22a4"
def inventoryHash : String := "sha256:66d0b968d32a47fa48a58e6ce797e1a285b873f4c4011e50db49acf34f9a6f50"
def cifPath : String := "experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/members/PMC8162770/SC-011-D0SC04553E-s002.cif"
def cifHash : String := "sha256:cd2a848715bd1d513de5d93de0d313c457a940028d1fc3b88cb78094b286abb2"
def fileMatches (input : Input) (path expected : String) : Bool :=
 match input.source.files.find? (fun r => Text.equal r.path path) with
 | none => false
 | some row => row.present && Text.equal row.hash expected
def pageVector (pages : List String) : List J :=
 pages.zipIdx |>.map fun (raw,n) =>
  let normalized := RearrangementAnalysis.normalizedPage raw
  .object [("page",.integer (.ofNat (n+1))),("text_character_count",.integer (.ofNat (Text.chars normalized).length)),
   ("text_sha256",.text (RearrangementAnalysis.textHash normalized)),("has_extracted_text",.boolean (!normalized.isEmpty))]
def primaryKey (ordinal : Nat) : String :=
 let number := Canonical.render (.integer (.ofNat ordinal))
 Text.append "SFT-CHEM-ORG-012-PRIMARY-ROW-" (if ordinal < 10 then Text.append "0" number else number)
def reconstruct (rows : List (List Cell)) : Except String (List J) := do
 let result ← rows.zipIdx.foldlM (fun (state : Option String × List J) entry => do
  let original := entry.1
  let ordinal := entry.2+1
  let image := if original.length == 10 then
   (MolecularGraphEnumeration.atIndex original 0).bind (fun c => c.image) else state.1
  let cells := if original.length == 10 then original.drop 1 else original
  if cells.length != 9 then throw (Text.append (Text.append "ORG-012 row " (Canonical.render (.integer (.ofNat ordinal)))) " structure changed")
  let imageValue ← match image with
   | none => throw (Text.append (Text.append "ORG-012 row " (Canonical.render (.integer (.ofNat ordinal)))) " structure changed")
   | some value => pure value
  return (image,state.2 ++ [.array ([.integer (.ofNat ordinal),.text imageValue] ++ cells.map (fun c => .text c.cleanText))])) (none,[])
 return result.2
def recordedRow (row : J) : Except String J := do
 let keys := ["ordinal","dienophile_image","diene","adducts","temperature_conventional","time_conventional",
  "isolated_yield_conventional","endo_exo_experimental_conventional","endo_exo_calculated_conventional",
  "calculated_conformer_distribution_conventional","homo_lumo_gap_conventional"]
 return .array (← keys.mapM (field row))
def rowPassed (row : J) : Except String Bool := do
 let imageHash ← field row "dienophile_image_sha256" >>= text
 if !Text.equal (String.ofList ((Text.chars imageHash).take 7)) "sha256:" then return false
 let status ← field row "experimental_ratio_status"
 if !(["reported","unresolved_absent_in_primary_table"].any fun s => equal status (.text s)) then return false
 let preference ← field row "preference_class"
 return ["first_reported_class_preferred","second_reported_class_preferred","equal_reported_classes",
  "one_reported_class_at_conventional_zero","unresolved"].any fun s => equal preference (.text s)
def exactAnalysis (input : Input) (primaryRows : Option (List J) := none) : Except String (J × List (String × Bool)) := do
 if !Text.equal input.analysisHash analysisHash || !Text.equal input.inventoryHash inventoryHash then
  throw "ORG-012 analysis or custody inventory changed"
 let analysis := input.source.analysisDocument
 let fs ← match analysis with
  | .object fs => pure fs
  | .null | .boolean _ | .integer _ | .text _ | .array _ => throw "ORG-012 complete result vector changed"
 let recordedHash := get analysis "complete_result_vector_sha256"
 let vector : J := .object (fs.filter fun p => !Text.equal p.1 "complete_result_vector_sha256")
 if !equal recordedHash (.text (Canonical.identity vector)) then throw "ORG-012 complete result vector changed"
 let inventory := input.inventory
 let members ← field inventory "archive_members_in_source_order" >>= array
 if !equal (get inventory "capture_status") (.text "captured_once_after_claim_specific_value_free_seal") ||
  !equal (get inventory "source_recapture_count") (.integer 0) ||
  !equal (get inventory "package_sha256") (.text "sha256:370a5498c2d800022c41d3df0329a44a77863d555a0d4c7b5f6c24bfb7d3a4ea") ||
  !equal (get inventory "archive_member_count") (.integer 44) ||
  !equal (get inventory "archive_regular_file_count") (.integer 43) ||
  !equal (get inventory "all_archive_members_preserved") (.boolean true) then
  throw "ORG-012 archive custody changed"
 let _ ← members.mapM fun row => do
  if equal (← field row "member_type") (.text "file") then
   let name ← field row "name" >>= text
   let path := Text.append "experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/members/" name
   if !fileMatches input path (← field row "content_sha256" >>= text) then
    throw (Text.append "ORG-012 archive member changed: " name)
  pure ()
 let table ← match input.tableRows with
  | none => throw "ORG-012 primary table missing"
  | some rows => pure rows
 let reconstructed ← reconstruct table
 let rows ← match primaryRows with
  | none => field analysis "primary_table_rows_in_source_order" >>= array
  | some rows => pure rows
 if rows.length != 32 then throw "ORG-012 primary-row completeness changed"
 let ordinals ← rows.mapM fun row => field row "ordinal"
 if !equal (.array ordinals) (.array ((List.range 32).map fun n => .integer (.ofNat (n+1)))) then
  throw "ORG-012 primary-row completeness changed"
 let _ ← (reconstructed.zip rows).mapM fun pair => do
  if !equal pair.1 (← recordedRow pair.2) then
   throw (Text.append (Text.append "ORG-012 primary row " (Canonical.render (← field pair.2 "ordinal"))) " changed")
  pure ()
 let article := pageVector input.articlePages
 let supplement := pageVector input.supplementPages
 if !equal (.array article) (.array (← field analysis "article_page_text_vector" >>= array)) ||
  !equal (.array supplement) (.array (← field analysis "supplement_page_text_vector" >>= array)) ||
  article.length != 12 || supplement.length != 203 || !fileMatches input cifPath cifHash then
  throw "ORG-012 complete article, supplement or CIF changed"
 let pericyclic ← RearrangementAnalysis.definition input.pericyclicDefinition
 let cycloaddition ← RearrangementAnalysis.definition input.cycloadditionDefinition
 let initialChecks : List (String × Bool) := [
  ("SFT-CHEM-ORG-012-IUPAC-PERICYCLIC",["concerted reorganization of bonding","cyclic array","cyclic transition state"].all (Text.contains pericyclic)),
  ("SFT-CHEM-ORG-012-IUPAC-CYCLOADDITION",["two or more unsaturated","formation of a cyclic adduct","net reduction of the bond multiplicity"].all (Text.contains cycloaddition))]
 let rowChecks ← rows.zipIdx.mapM fun entry => do return (primaryKey (entry.2+1),← rowPassed entry.1)
 let checks := initialChecks ++ rowChecks ++ [
  ("SFT-CHEM-ORG-012-COMPLETE-ARTICLE",article.length == 12),
  ("SFT-CHEM-ORG-012-COMPLETE-SUPPLEMENT",supplement.length == 203),
  ("SFT-CHEM-ORG-012-COMPLETE-CIF",fileMatches input cifPath cifHash),
  ("SFT-CHEM-ORG-012-COMPLETE-PACKAGE",members.length == 44 && equal (← field inventory "all_archive_members_preserved") (.boolean true))]
 if !(checks.all Prod.snd) then
  let failed := checks.filter fun row => !row.2
  let repr := Text.intercalate ", " (failed.map fun row => Text.append (Text.append "'" row.1) "'")
  let repr := if failed.length == 1 then Text.append repr "," else repr
  throw (Text.append "ORG-012 complete target comparison changed: " (Text.append (Text.append "(" repr) ")"))
 let counts : List (String × Nat) := [("primary_table_row_count",32),("experimental_ratio_reported_count",28),
  ("experimental_ratio_unresolved_count",4),("first_reported_class_preferred_count",22),
  ("second_reported_class_preferred_count",5),("equal_reported_classes_count",1),("both_relative_classes_reported_count",28)]
 if !(← counts.allM fun (key,n) => do return equal (← field analysis key) (.integer (.ofNat n))) ||
  !equal (← field analysis "all_reported_experimental_rows_preserve_both_relative_classes") (.boolean true) ||
  !equal (← field analysis "one_target_independent_universal_preference_observed") (.boolean false) then
  throw "ORG-012 measured-value summary changed"
 let summary : J := .object [
  ("archive_member_count",.integer 44),("archive_regular_file_count",.integer 43),
  ("article_page_count",.integer 12),("supplement_page_count",.integer 203),
  ("primary_table_row_count",.integer 32),("reported_experimental_ratio_count",.integer 28),
  ("unresolved_experimental_ratio_count",.integer 4),("first_class_preference_count",.integer 22),
  ("second_class_preference_count",.integer 5),("equal_class_count",.integer 1),
  ("both_classes_reported_count",.integer 28),("complete_result_vector_sha256",recordedHash)]
 return (summary,checks)
end SFT.Chemistry.PericyclicAnalysis
