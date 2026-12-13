import SFT.Chemistry.HandoffSource
namespace SFT.Materials.OptLedgerSource
open SFT.Host SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def snapshotMatches (files : List File) (row : Value) (key : String) : Except String Bool := do
 let path ← str row (Text.append key "_path")
 let expected ← str row (Text.append key "_hash")
 pure (Text.equal (fileHash (← fileBytes files path)) expected)

def registryPath := "census/materials_opt_001_010_target_registry_v1.json"
def manifestPath := "experiments/external_sources/materials/opt_001_010_v1/source_custody_manifest.json"
def vectorPath := "experiments/external_sources/materials/opt_001_010_v1/complete_evidence_vector_v1.json"
def requireIdentity (v : Value) (key path : String) : Except String Value := do
 unless ← bound v key do throw (Text.append path " identity changed")
 field v key
def extraRegistryPath := "census/materials_opt_003_quantum_yield_source_addendum_v1.json"
def extraManifestPath := "experiments/external_sources/materials/opt_001_010_v1/opt_003_quantum_yield_source_addendum_v1.json"
def loadVector (r m ar am v : Value) (files : List File) : Except String Value := do
 let ri ← requireIdentity r "registry_identity" registryPath
 let mi ← requireIdentity m "manifest_identity" manifestPath
 let ai ← requireIdentity ar "addendum_identity" extraRegistryPath
 let bi ← requireIdentity am "manifest_identity" extraManifestPath
 unless sameValue (← field r "target_content_present") (.boolean false) &&
     (← countEq r "target_count" 10) do
  throw "OPT target custody changed"
 unless sameValue (← field m "target_registry_identity") ri do
  throw "OPT target custody changed"
 let _ ← (← rows m "documents").mapM fun doc => do
  unless ← snapshotMatches files doc "snapshot" do throw "OPT source changed"
  pure ()
 unless sameValue (← field ar "base_target_registry_identity") ri &&
     sameValue (← field am "source_registry_identity") ai &&
     sameValue (← field am "base_target_registry_identity") ri &&
     (← snapshotMatches files am "snapshot") do throw "OPT source addendum changed"
 let _ ← requireIdentity v "complete_vector_identity" vectorPath
 unless sameValue (← field v "source_custody_manifest_identity") mi &&
     sameValue (← field v "target_registry_identity") ri &&
     sameValue (← field v "source_addendum_registry_identity") ai &&
     sameValue (← field v "source_addendum_manifest_identity") bi do
  throw "OPT evidence custody changed"
 let _ ← (← rows v "pdf_text_reconstructions").mapM fun doc => do
  unless ← snapshotMatches files doc "text" do throw "OPT text reconstruction changed"
  pure ()
 pure v

def sourcePaths (wrapper : String) (m v : Value) (dependencies : List String) : Except String (List String) := do
 let fixed := ["sft/materials/opt_001_010_laws_v1.py","sft/materials/opt_001_010_external_v1.py",
  "sft/materials/opt_001_010_execution_v1.py","sft/physics/structural_constants.py",
  registryPath,manifestPath,extraRegistryPath,extraManifestPath,vectorPath,wrapper]
 let docs ← (← rows v "source_status_rows").mapM fun x => str x "snapshot_path"
 let texts ← (← rows v "pdf_text_reconstructions").mapM fun x => str x "text_path"
 pure (fixed ++ docs ++ texts ++ dependencies).eraseDups

def index (v : Value) : Except String (List (String × Value)) := do
 (← rows v "claims").foldlM (fun acc row => do
  let id ← str row "claim_id"
  pure ((id,row)::acc.filter (fun p => p.1 != id))) []

def measurement (x : Value) : Except String String := do
 pure (Text.intercalate "" [← str x "source_id",": ",scalarText (← field x "first_registered_fragment"),"; ",scalarText (← field x "second_registered_fragment")])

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
  | none => throw "OPT evidence incomplete"
  | some pair => pure pair.2
 unless ← countEq v "claim_count" 10 do throw "OPT evidence incomplete"
 unless truthy (← field row "all_comparisons_preserved") && truthy (← field row "all_registered_fragments_present") do
  throw "OPT evidence incomplete"
 let comparisons ← rows row "comparisons"
 let ids ← comparisons.mapM (fun x => str x "source_id")
 pure ⟨row,comparisons,ids.foldl retainSource [],← comparisons.mapM measurement⟩
end SFT.Materials.OptLedgerSource
