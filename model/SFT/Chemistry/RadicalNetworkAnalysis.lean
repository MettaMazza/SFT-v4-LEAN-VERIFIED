import SFT.Chemistry.RadicalNetworkSource
import SFT.Chemistry.RearrangementAnalysis
namespace SFT.Chemistry.RadicalNetworkAnalysis
open SFT.Host
open JointCorrelationTargets (field text)
open ConformerPrediction (get equal)
open ConformerAnalysis (array)
abbrev J := Canonical.Value
set_option genInjectivity false in
/-- Complete table-wrap sequence; text fields contain ElementTree itertext content. -/
structure Table where
 caption : String
 headers : List String
 rows : List (List String)
theorem Table.mk.inj {a0 b0 : String} {a1 b1 : List String} {a2 b2 : List (List String)} (h : Table.mk a0 a1 a2 = Table.mk b0 b1 b2) : a0 = b0 ∧ a1 = b1 ∧ a2 = b2 := by cases h; exact ⟨rfl,rfl,rfl⟩
theorem Table.mk.inj_iff {a0 b0 : String} {a1 b1 : List String} {a2 b2 : List (List String)} : Table.mk a0 a1 a2 = Table.mk b0 b1 b2 ↔ a0 = b0 ∧ a1 = b1 ∧ a2 = b2 := by
  refine ⟨Table.mk.inj,?_⟩
  rintro ⟨h0,h1,h2⟩
  cases h0
  cases h1
  cases h2
  rfl
set_option genInjectivity false in
structure Input where
 source : RadicalNetworkSource.Input
 inventory : J
 tables : List Table
 articlePages : List String
 supplementPages : List String
 supplementMembers : List String
 supplementPayloadHash : String
 chainDefinition : J
 initiationDefinition : J
 terminationDefinition : J
 analysisHash : String
 inventoryHash : String

theorem Input.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11} (h : Input.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = Input.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Input.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11} : Input.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = Input.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 := by
  constructor
  · exact Input.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    cases h10
    cases h11
    rfl

def analysisHash : String := "sha256:c73c9c4365a75d0a62cf6ab55e316a44516af2d38de6dcbea924c8523f39f562"
def inventoryHash : String := "sha256:b85c4bc4fefea490bf8270043971f60cede2d2aa5261292e2d61684b860f38b0"
def fileMatches (input : Input) (path expected : String) : Bool :=
 match input.source.files.find? (fun r => Text.equal r.path path) with
 | none => false
 | some row => row.present && Text.equal row.hash expected
def pageVector (pages : List String) : List J :=
 pages.zipIdx |>.map fun (raw,n) =>
  let normalized := RearrangementAnalysis.normalizedPage raw
  .object [("page",.integer (.ofNat (n+1))),("text_character_count",.integer (.ofNat (Text.chars normalized).length)),
   ("text_sha256",.text (RearrangementAnalysis.textHash normalized)),("has_extracted_text",.boolean (!normalized.isEmpty))]
def clean (s : String) : String := HtmlUnescapeLinear.normalizeSpace s
def reconstruct (tables : List Table) : List J :=
 tables.zipIdx |>.map fun (t,n) => .object [
  ("table",.integer (.ofNat (n+1))),("caption",.text (clean t.caption)),
  ("headers",.array (t.headers.map fun h => .text (clean h))),
  ("rows_in_source_order",.array (t.rows.map fun row => .array (row.map fun c => .text (clean c)))),
  ("row_count",.integer (.ofNat t.rows.length))]
def normalizedTable (row : J) : Except String J := do
 let fields ← ["table","caption","headers","rows_in_source_order","row_count"].mapM fun k => do return (k,← field row k)
 return .object fields
def tableKey (table : J) (ordinal : Nat) : String :=
 let n := Canonical.render (.integer (.ofNat ordinal))
 Text.append (Text.append "SFT-CHEM-ORG-013-TABLE-" (Canonical.render table))
  (Text.append "-ROW-" (if ordinal < 10 then Text.append "0" n else n))
def stringValue : J → Bool
 | .text _ => true
 | .null | .boolean _ | .integer _ | .array _ | .object _ => false
def truthy := ConjugatedSupportControls.truthy
def exactAnalysis (input : Input) (tableRows : Option (List J) := none) : Except String (J × List (String × Bool)) := do
 if !Text.equal input.analysisHash analysisHash || !Text.equal input.inventoryHash inventoryHash then
  throw "ORG-013 analysis or inventory changed"
 let analysis := input.source.analysisDocument
 let fs ← match analysis with
  | .object fs => pure fs
  | .null | .boolean _ | .integer _ | .text _ | .array _ => throw "ORG-013 complete result vector changed"
 let recordedHash := get analysis "complete_result_vector_sha256"
 let vector : J := .object (fs.filter fun p => !Text.equal p.1 "complete_result_vector_sha256")
 if !equal recordedHash (.text (Canonical.identity vector)) then throw "ORG-013 complete result vector changed"
 let inventory := input.inventory
 let members ← field inventory "archive_members_in_source_order" >>= array
 if !equal (get inventory "capture_status") (.text "captured_once_after_claim_specific_value_free_seal") ||
  !equal (get inventory "source_recapture_count") (.integer 0) ||
  !equal (get inventory "package_sha256") (.text "sha256:136da4bfe80ce8ac9d9875c156ed97ebf819594d975bcca4b4ea3cade90a7f0d") ||
  members.length != 24 || !equal (get inventory "archive_regular_file_count") (.integer 23) ||
  !equal (get inventory "all_archive_members_preserved") (.boolean true) then
  throw "ORG-013 archive custody changed"
 let _ ← members.mapM fun row => do
  if equal (← field row "member_type") (.text "file") then
   let name ← field row "name" >>= text
   let path := Text.append "experiments/external_sources/chemistry/snapshots/org-013-radical-network-blind-v1/members/" name
   if !fileMatches input path (← field row "content_sha256" >>= text) then
    throw (Text.append "ORG-013 archive member changed: " name)
  pure ()
 let rows ← match tableRows with
  | none => field analysis "tables_in_source_order" >>= array
  | some rows => pure rows
 let normalized ← rows.mapM normalizedTable
 let counts ← rows.mapM fun row => field row "row_count"
 if !equal (.array (reconstruct input.tables)) (.array normalized) ||
  !equal (.array counts) (.array [.integer 47,.integer 12,.integer 4,.integer 4]) then
  throw "ORG-013 table reconstruction or completeness changed"
 let article := pageVector input.articlePages
 let supplement := pageVector input.supplementPages
 let archiveMember ← field analysis "supplement_archive_member"
 if input.supplementMembers.length != 1 ||
  !equal (.array (input.supplementMembers.map Canonical.Value.text)) (.array [← field archiveMember "filename"]) then
  throw "ORG-013 supplement archive changed"
 if !equal (.array article) (← field analysis "article_page_text_vector") ||
  !equal (.array supplement) (← field analysis "supplement_page_text_vector") ||
  article.length != 24 || supplement.length != 5 ||
  !equal (.text input.supplementPayloadHash) (← field archiveMember "sha256") then
  throw "ORG-013 complete article or supplement changed"
 let chain ← RearrangementAnalysis.definition input.chainDefinition
 let initiation ← RearrangementAnalysis.definition input.initiationDefinition
 let termination ← RearrangementAnalysis.definition input.terminationDefinition
 let initial : List (String × Bool) := [
  ("SFT-CHEM-ORG-013-IUPAC-CHAIN",["reactive reaction intermediates","continuously regenerated","propagation step"].all (Text.contains chain)),
  ("SFT-CHEM-ORG-013-IUPAC-INITIATION",["generating free radicals","induce a chain reaction"].all (Text.contains initiation)),
  ("SFT-CHEM-ORG-013-IUPAC-TERMINATION",["reactive intermediates are destroyed or rendered inactive","ending the chain"].all (Text.contains termination))]
 let checks ← rows.foldlM (fun checks table => do
  let number ← field table "table"
  let cells ← field table "rows_in_source_order" >>= array
  let extra ← cells.zipIdx.mapM fun (row,n) => do
   let values ← array row
   return (tableKey number (n+1),!values.isEmpty && values.all stringValue)
  return checks ++ extra) initial
 let checks := checks ++ [
  ("SFT-CHEM-ORG-013-COMPLETE-ARTICLE",article.length == 24),
  ("SFT-CHEM-ORG-013-COMPLETE-SUPPLEMENT",supplement.length == 5),
  ("SFT-CHEM-ORG-013-COMPLETE-PACKAGE",members.length == 24)]
 let expectedRows ← field analysis "tables_in_source_order" >>= array
 let expected ← expectedRows.foldlM (fun keys table => do
  let number ← field table "table"
  let rows ← field table "rows_in_source_order" >>= array
  return keys ++ (rows.zipIdx.map fun (_,n) => tableKey number (n+1))) (initial.map Prod.fst)
 let expected := expected ++ ["SFT-CHEM-ORG-013-COMPLETE-ARTICLE","SFT-CHEM-ORG-013-COMPLETE-SUPPLEMENT","SFT-CHEM-ORG-013-COMPLETE-PACKAGE"]
 let structural ← match (← field analysis "structural_relation_checks") with
  | .object fs => pure (fs.map Prod.snd)
  | .null | .boolean _ | .integer _ | .text _ | .array _ => throw "ORG-013 complete target comparison changed"
 if !equal (.array (checks.map fun r => .text r.1)) (.array (expected.map Canonical.Value.text)) ||
  !checks.all Prod.snd || !structural.all truthy then throw "ORG-013 complete target comparison changed"
 if !equal (← field analysis "complete_table_row_count") (.integer 67) ||
  !equal (← field analysis "table_row_counts") (.array [.integer 47,.integer 12,.integer 4,.integer 4]) then
  throw "ORG-013 measured row summary changed"
 return (.object [
  ("archive_member_count",.integer 24),("archive_regular_file_count",.integer 23),
  ("article_page_count",.integer 24),("supplement_page_count",.integer 5),
  ("table_count",.integer 4),("complete_table_row_count",.integer 67),
  ("small_chain_termination_activation_energy_rows",← field analysis "small_chain_termination_activation_energy_rows"),
  ("negative_signed_degree_of_polymerization_energy_rows_preserved",← field analysis "negative_signed_degree_of_polymerization_energy_rows_preserved"),
  ("complete_result_vector_sha256",recordedHash)], checks)
end SFT.Chemistry.RadicalNetworkAnalysis
