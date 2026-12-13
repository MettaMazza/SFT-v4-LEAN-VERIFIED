import SFT.Chemistry.AdditionAnalysis
namespace SFT.Chemistry.PericyclicSource
open SFT.Host
open ConformerPrediction (get equal)
open JointCorrelationTargets (field)
open ConformerAnalysis (array)
set_option genInjectivity false in
structure Input where
 files : List AdditionAnalysis.FileReceipt
 preseal : Canonical.Value
 analysisDocument : Canonical.Value

theorem Input.mk.inj {x0 x1 x2 y0 y1 y2} (h : Input.mk x0 x1 x2 = Input.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Input.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Input.mk x0 x1 x2 = Input.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Input.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def authorities : List (String × String) := [("audits/CHEMISTRY_ORG_001_016_FAMILY_BOUNDARY_2026-07-27.json","sha256:ccbc91e9873a84f31b50670c9a8f063ee6a6096d3dd216b5e7c3bf86521681b2"),("experiments/external_sources/chemistry/org_001_016_family_source_identity_registry_v1.json","sha256:12c6822a695eb7135081ef8d044a3136c2fee2b0d486c9164b1f1166ef087381"),("sft/chemistry/pericyclic_reaction_law_v1.py","sha256:62c3a99545ce9be8c19c1d9eab69b16dad23357818850ab60d4e90f8ad0dd004"),("experiments/external_sources/chemistry/org_012_target_identities_v1.json","sha256:28bb4368b39d7249ad5a561bb97e9f96674036fcc433194f4b07d1bdba1d1afa"),("experiments/sealed_predictions/chemistry_org_012_pericyclic_reaction_pre_source_v1.json","sha256:fdde5db01fad8cedbfea089099924d710d9a1a8d7e6d9954867d0e4f169aff6b"),("experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/source-inventory-v1.json","sha256:66d0b968d32a47fa48a58e6ce797e1a285b873f4c4011e50db49acf34f9a6f50"),("experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/complete-postseal-analysis-v1.json","sha256:93c98ac499a34a654e87e1e81fa3ae40d06a5ae8e0efc68ff5550951355b22a4"),("experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/members/PMC8162770/SC-011-D0SC04553E.nxml","sha256:7bd269a764fdd5ab7b9b83787c70b4c84313289bacb0153e8163d2024cb94312"),("experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/members/PMC8162770/SC-011-D0SC04553E.pdf","sha256:4cf2aa95787ab44d9dca1b806e0c7318a13d746d1e5a0da01f39a5f4748b48bf"),("experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/members/PMC8162770/SC-011-D0SC04553E-s001.pdf","sha256:26c5c09b6920c437538d0473b0acdd93da4050edf5e4becb1f8175cd87124fe6"),("experiments/external_sources/chemistry/snapshots/org-012-diels-alder-blind-v1/members/PMC8162770/SC-011-D0SC04553E-s002.cif","sha256:cd2a848715bd1d513de5d93de0d313c457a940028d1fc3b88cb78094b286abb2"),("tools/capture_chemistry_org_012_oa_package_v1.py","sha256:5091a214e5db02f47f8a90545efcc5b406a376582dbc69c3c7a412621da7dfec"),("tools/build_chemistry_org_012_external_v1.py","sha256:b5e24d91a72bec56e109ba78e18aa9df712683c081d8570a6b79a2ddd8b853bf"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-p04491.json","sha256:cb5be92166e5a42b37710bccdc101f56e15c96e9925b02b9dec71af43892c968"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-c01496.json","sha256:d74d74ee41c355e2d1776788094a7d4ad725229fb56e1d76a787a8bdeaa19535")]
def authority (input : Input) : Except String Unit := do
 let _ ← authorities.mapM fun (path,expected) => do
  let authorityMatches := match input.files.find? (fun r => Text.equal r.path path) with
   | none => false
   | some row => row.present && Text.equal row.hash expected
  if !authorityMatches then throw (Text.append "ORG-012 authority changed: " path)
  pure ()
 let fields ← match input.preseal with
  | .object fs => pure fs
  | .null | .boolean _ | .integer _ | .text _ | .array _ => throw "ORG-012 prediction seal changed"
 let unsealed : Canonical.Value := .object (fields.filter fun p => !Text.equal p.1 "sealed_payload_hash")
 let claimed := get input.preseal "sealed_payload_hash"
 if !equal claimed (.text "sha256:8c0734c27d86bf7dad75a3fa4399742dbb09566c6d6e828faa59abeea636c8d2") ||
  !equal (.text (Canonical.identity unsealed)) claimed ||
  !equal (get input.preseal "official_oa_archive_downloaded_or_opened_before_this_seal") (.boolean false) ||
  !equal (get input.preseal "exact_article_table_or_supplementary_rows_opened_before_this_seal") (.boolean false) ||
  !equal (get input.preseal "external_target_content_used_by_candidate_generator_or_eliminator") (.boolean false) then
  throw "ORG-012 prediction seal changed"
 let rows ← field input.analysisDocument "primary_table_rows_in_source_order" >>= array
 if rows.length != 32 then throw "ORG-012 complete primary-row boundary changed"
 let ordinals ← rows.mapM fun row => field row "ordinal"
 if !equal (.array ordinals) (.array ((List.range 32).map fun n => .integer (Int.ofNat (n+1)))) then
  throw "ORG-012 complete primary-row boundary changed"
 pure ()
end SFT.Chemistry.PericyclicSource
