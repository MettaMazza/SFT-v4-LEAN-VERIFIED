import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.DegrLedgerSource
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def snapshotMatches (files : List File) (row : Value) (key : String) : Except String Bool := do
 let path ← str row (Text.append key "_path")
 let expected ← str row (Text.append key "_hash")
 pure (Text.equal (fileHash (← fileBytes files path)) expected)

def registryPath := "census/materials_degr_001_010_target_registry_v1.json"
def manifestPath := "experiments/external_sources/materials/degr_001_010_v1/source_custody_manifest.json"
def vectorPath := "experiments/external_sources/materials/degr_001_010_v1/complete_evidence_vector_v1.json"
def requireIdentity (v : Value) (key path : String) : Except String Value := do
 unless ← bound v key do throw (Text.append path " identity changed")
 field v key
def hasText (r : Value) : Except String Bool := do
 pure ((← object r).any (fun x => x.1 == "text_reconstruction_path"))
def comparisonsOf (v : Value) : Except String (List Value) := do
 pure (← (← rows v "claims").mapM (fun x => rows x "comparisons")).flatten
def loadVector (r m v : Value) (files : List File) : Except String Value := do
 let ri ← requireIdentity r "registry_identity" registryPath
 let mi ← requireIdentity m "manifest_identity" manifestPath
 unless sameValue (← field r "target_content_present") (.boolean false) &&
     (← countEq r "target_count" 10) do
  throw "DEGR target custody changed"
 unless sameValue (← field m "target_registry_identity") ri do
  throw "DEGR target custody changed"
 let _ ← (← rows m "documents").mapM fun doc => do
  unless ← snapshotMatches files doc "snapshot" do throw "DEGR source changed"
  pure ()
 let _ ← requireIdentity v "complete_vector_identity" vectorPath
 unless sameValue (← field v "source_custody_manifest_identity") mi &&
     sameValue (← field v "target_registry_identity") ri do
  throw "DEGR evidence custody changed"
 for row in ← comparisonsOf v do
  unless ← snapshotMatches files row "snapshot" do throw "DEGR comparison source changed"
  if ← hasText row then
   unless ← snapshotMatches files row "text_reconstruction" do throw "DEGR text reconstruction changed"
 pure v

def sourcePaths (wrapper : String) (m v : Value) (dependencies : List String) : Except String (List String) := do
 let fixed := ["sft/materials/degr_001_010_laws_v1.py","sft/materials/degr_001_010_external_v1.py",
  "sft/materials/degr_001_010_execution_v1.py","sft/physics/structural_constants.py",
  registryPath,manifestPath,vectorPath,wrapper]
 let docs ← (← rows v "source_status_rows").mapM fun x => str x "snapshot_path"
 let texts ← (← comparisonsOf v).filterMapM fun row => do
  if ← hasText row then return some (← str row "text_reconstruction_path")
  pure none
 pure (fixed ++ docs ++ texts ++ dependencies).eraseDups

def index (v : Value) : Except String (List (String × Value)) := do
 (← rows v "claims").foldlM (fun acc row => do
  let id ← str row "claim_id"
  pure ((id,row)::acc.filter (fun p => p.1 != id))) []

def measurement (x : Value) : Except String String := do
 let fragments ← rows x "registered_fragments"
 pure (Text.intercalate "" [← str x "source_id",": ",Text.intercalate "; " (fragments.map scalarText)])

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
  | none => throw "DEGR evidence incomplete"
  | some pair => pure pair.2
 unless ← countEq v "claim_count" 10 do throw "DEGR evidence incomplete"
 unless truthy (← field row "all_comparisons_preserved") && truthy (← field row "all_registered_fragments_present") do
  throw "DEGR evidence incomplete"
 let comparisons ← rows row "comparisons"
 let ids ← comparisons.mapM (fun x => str x "source_id")
 pure ⟨row,comparisons,ids.foldl retainSource [],← comparisons.mapM measurement⟩
end SFT.Materials.DegrLedgerSource
