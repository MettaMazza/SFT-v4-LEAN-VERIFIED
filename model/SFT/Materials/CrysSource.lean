import SFT.Chemistry.HandoffSource
namespace SFT.Materials.CrysSource
open SFT.Host SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def snapshotMatches (files : List File) (row : Value) (key : String) : Except String Bool := do
 let path ← str row (Text.append key "_path")
 let expected ← str row (Text.append key "_hash")
 pure (Text.equal (fileHash (← fileBytes files path)) expected)

def loadVector (r m v : Value) (files : List File) : Except String Value := do
 unless (← bound r "registry_identity") && sameValue (← field r "target_content_present") (.boolean false) do
  throw "CRYS target registry changed"
 let ri ← field r "registry_identity"
 unless (← bound m "manifest_identity") && sameValue (← field m "target_registry_identity") ri do
  throw "CRYS source custody changed"
 let _ ← (← rows m "documents").mapM fun doc => do
  unless ← snapshotMatches files doc "snapshot" do
   throw (Text.append "CRYS source snapshot changed: " (← str doc "source_id"))
  pure ()
 unless (← bound v "complete_vector_identity") &&
     sameValue (← field v "source_custody_manifest_identity") (← field m "manifest_identity") do
  throw "CRYS complete evidence vector changed"
 let _ ← (← rows v "pdf_text_reconstructions").mapM fun doc => do
  unless ← snapshotMatches files doc "text" do throw "CRYS PDF text reconstruction changed"
  pure ()
 pure (.object (("target_registry_identity",ri)::(← object v).filter (fun p => p.1 != "target_registry_identity")))

def index (v : Value) : Except String (List (String × Value)) := do
 (← rows v "claims").foldlM (fun acc row => do
  let id ← str row "claim_id"
  pure ((id,row)::acc.filter (fun p => p.1 != id))) []

def measurement (x : Value) : Except String String := do
 pure (Text.intercalate "" [← str x "source_id",": ",scalarText (← field x "source_status"),"; ",
  scalarText (← field x "first_registered_fragment"),"; ",scalarText (← field x "second_registered_fragment"),
  "; favourable-use=",scalarText (← field x "used_for_favourable_comparison")])

set_option genInjectivity false in
structure Evidence where
 row : Value
 comparisons : List Value
 sources : List String
 measurements : List String

theorem Evidence.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Evidence.mk x0 x1 x2 x3 = Evidence.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Evidence.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Evidence.mk x0 x1 x2 x3 = Evidence.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Evidence.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def select (cid : String) (v : Value) : Except String Evidence := do
 let table ← index v
 let row ← match table.find? (fun p => p.1 == cid) with
  | none => throw "CRYS family row missing"
  | some pair => pure pair.2
 unless ← countEq v "claim_count" 8 do throw "CRYS family row missing"
 unless truthy (← field row "all_comparisons_preserved") && truthy (← field row "all_available_fragments_present") do
  throw "CRYS evidence row incomplete"
 let comparisons ← rows row "comparisons"
 let ids ← comparisons.mapM (fun x => str x "source_id")
 pure ⟨row,comparisons,ids.foldl retainSource [],← comparisons.mapM measurement⟩
end SFT.Materials.CrysSource
