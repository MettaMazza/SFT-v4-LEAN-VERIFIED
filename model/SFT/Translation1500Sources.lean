import SFT.Materials.CrysSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Translation1500Sources
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

set_option genInjectivity false in
structure Certificate where
 path : String
 body : Value

theorem Certificate.mk.inj {x0 x1 y0 y1} (h : Certificate.mk x0 x1 = Certificate.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 y0 y1} : Certificate.mk x0 x1 = Certificate.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def currentCertificate (cid : String) (census : Value) (candidates : List Certificate) :
    Except String String := do
 let entries ← rows census "claims"
 let ids ← entries.mapM fun row => do pure (← str row "claim_id",row)
 let some pair := ids.find? (fun p => p.1 == cid) | throw "StopIteration"
 let expected ← str pair.2 "receipt_hash"
 let folder := "claims/" ++ cid ++ "/"
 let matchesByName := candidates.filter fun c =>
  SFT.Host.Text.isPrefix (folder ++ "certificate").toUTF8.data.toList c.path.toUTF8.data.toList && SFT.Host.Text.isPrefix ".json".toUTF8.data.toList.reverse c.path.toUTF8.data.toList.reverse &&
  !((SFT.Host.Text.chars c.path).drop (SFT.Host.Text.chars folder).length).contains '/'
 let matchesByReceipt ← matchesByName.filterM fun c => do
  let fields ← object c.body
  pure (fields.any fun p => p.1 == "engine_receipt_hash" && sameValue p.2 (.text expected))
 match matchesByReceipt with
 | [c] => pure c.path
 | other => throw (cid ++ " current certificate count " ++ String.ofList (Nat.toDigits 10 other.length))

def dependencies (ids : List String) (census : Value) (certs : List Certificate) :
    Except String (List String) := do
 let groups ← ids.mapM fun id => do
  pure ["claims/" ++ id ++ "/registration.json",← currentCertificate id census certs]
 pure groups.flatten

def chemistry (number wrapper : String) (registry vector : Value) (deps : List String) :
    Except String (List String) := do
 let fixed := ["sft/chemistry/hand_001_006_laws_v2.py","sft/chemistry/hand_001_006_external_v2.py",
  "sft/chemistry/hand_001_006_execution_v2.py","sft/physics/structural_constants.py",
  "census/chemistry_hand_001_006_dependency_registry_v2.json",
  "experiments/external_sources/chemistry/hand_001_006_complete_handoff_vector_v2.json",wrapper]
 let members ← if number == "006" then
   (← rows registry "complete_owner_dependency_graph").mapM fun row => str row "registration_path"
  else do
   let pairs ← rows (← field vector "paired_records") number
   let groups ← pairs.mapM fun row =>
    ["registration","certificate","controls","empirical_validation","receipt"].mapM fun k => str row (k ++ "_path")
   pure groups.flatten
 pure (fixed ++ members ++ deps).eraseDups

def materials (wrapper : String) (manifest vector : Value) (deps : List String) :
    Except String (List String) := do
 let fixed := ["sft/materials/crys_001_008_laws_v1.py","sft/materials/crys_001_008_external_v1.py",
  "sft/materials/crys_001_008_execution_v1.py","sft/physics/structural_constants.py",
  "census/materials_crys_001_008_target_registry_v1.json",
  "experiments/external_sources/materials/crys_001_008_v3/source_custody_manifest.json",
  "experiments/external_sources/materials/crys_001_008_v3/complete_evidence_vector_v1.json",wrapper]
 let sources ← (← rows manifest "documents").mapM fun row => str row "snapshot_path"
 let texts ← (← rows vector "pdf_text_reconstructions").mapM fun row => str row "text_path"
 pure (fixed ++ sources ++ texts ++ deps).eraseDups
end SFT.Translation1500Sources
