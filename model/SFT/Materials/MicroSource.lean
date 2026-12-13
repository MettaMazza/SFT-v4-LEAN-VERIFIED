import SFT.Chemistry.HandoffSource
namespace SFT.Materials.MicroSource
open SFT.Host SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def snapshotMatches (files : List File) (row : Value) (key : String) : Except String Bool := do
 let path ← str row (Text.append key "_path")
 let expected ← str row (Text.append key "_hash")
 pure (Text.equal (fileHash (← fileBytes files path)) expected)

def registryPath := "census/materials_micro_001_009_target_registry_v1.json"
def addendumPath := "census/materials_micro_coarsening_source_addendum_v1.json"
def manifestPath := "experiments/external_sources/materials/micro_001_009_v2/source_custody_manifest.json"
def vectorPath := "experiments/external_sources/materials/micro_001_009_v2/complete_evidence_vector_v1.json"
def requireIdentity (v : Value) (key path : String) : Except String Value := do
 unless ← bound v key do throw (Text.append path " identity changed")
 field v key
def loadVector (r a m v : Value) (files : List File) : Except String Value := do
 let ri ← requireIdentity r "registry_identity" registryPath
 let ai ← requireIdentity a "addendum_identity" addendumPath
 let mi ← requireIdentity m "manifest_identity" manifestPath
 unless sameValue (← field r "target_content_present") (.boolean false) &&
     sameValue (← field a "detailed_target_content_present") (.boolean false) do
  throw "MICRO target registry contains target content"
 unless sameValue (← field m "target_registry_identity") ri && sameValue (← field m "source_addendum_identity") ai do
  throw "MICRO custody identities changed"
 let _ ← (← rows m "documents").mapM fun doc => do
  unless ← snapshotMatches files doc "snapshot" do throw (Text.append "MICRO source changed: " (← str doc "source_id"))
  pure ()
 let _ ← requireIdentity v "complete_vector_identity" vectorPath
 unless sameValue (← field v "source_custody_manifest_identity") mi &&
     sameValue (← field v "target_registry_identity") ri && sameValue (← field v "source_addendum_identity") ai do
  throw "MICRO vector custody changed"
 let _ ← (← rows v "pdf_text_reconstructions").mapM fun doc => do
  unless ← snapshotMatches files doc "text" do throw "MICRO PDF reconstruction changed"
  pure ()
 pure v

def sourcePaths (wrapper : String) (m v : Value) (dependencies : List String) : Except String (List String) := do
 let fixed := ["sft/materials/micro_001_009_laws_v1.py","sft/materials/micro_001_009_external_v1.py",
  "sft/materials/micro_001_009_execution_v1.py","sft/physics/structural_constants.py",
  registryPath,addendumPath,manifestPath,vectorPath,wrapper]
 let docs ← (← rows m "documents").mapM fun x => str x "snapshot_path"
 let texts ← (← rows v "pdf_text_reconstructions").mapM fun x => str x "text_path"
 pure (fixed ++ docs ++ texts ++ dependencies).eraseDups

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
  | none => throw "MICRO family row missing"
  | some pair => pure pair.2
 unless ← countEq v "claim_count" 9 do throw "MICRO family row missing"
 unless truthy (← field row "all_comparisons_preserved") && truthy (← field row "all_available_fragments_present") do
  throw "MICRO evidence row incomplete"
 let comparisons ← rows row "comparisons"
 let ids ← comparisons.mapM (fun x => str x "source_id")
 pure ⟨row,comparisons,ids.foldl retainSource [],← comparisons.mapM measurement⟩
end SFT.Materials.MicroSource
