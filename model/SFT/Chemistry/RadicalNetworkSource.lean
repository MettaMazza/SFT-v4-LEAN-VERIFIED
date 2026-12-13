import SFT.Chemistry.AdditionAnalysis
namespace SFT.Chemistry.RadicalNetworkSource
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

def authorities : List (String × String) := [("audits/CHEMISTRY_ORG_001_016_FAMILY_BOUNDARY_2026-07-27.json","sha256:ccbc91e9873a84f31b50670c9a8f063ee6a6096d3dd216b5e7c3bf86521681b2"),("experiments/external_sources/chemistry/org_001_016_family_source_identity_registry_v1.json","sha256:12c6822a695eb7135081ef8d044a3136c2fee2b0d486c9164b1f1166ef087381"),("sft/chemistry/radical_reaction_network_law_v1.py","sha256:9d8fdb2822078e1543af07684b425d4234dff669d3963104efd19145db4c446d"),("experiments/external_sources/chemistry/org_013_target_identities_v1.json","sha256:8f8793cad5c1cbf5cc51594197c8f43d75dc2a7e54fc1ac2006389a240fe4044"),("experiments/sealed_predictions/chemistry_org_013_radical_network_pre_source_v1.json","sha256:d7ad9509321d415f106e1e94e870afd112c4d65c73de35a8e7dc15310c8690c6"),("experiments/external_sources/chemistry/snapshots/org-013-radical-network-blind-v1/source-inventory-v1.json","sha256:b85c4bc4fefea490bf8270043971f60cede2d2aa5261292e2d61684b860f38b0"),("experiments/external_sources/chemistry/snapshots/org-013-radical-network-blind-v1/complete-postseal-analysis-v1.json","sha256:c73c9c4365a75d0a62cf6ab55e316a44516af2d38de6dcbea924c8523f39f562"),("experiments/external_sources/chemistry/snapshots/org-013-radical-network-blind-v1/members/PMC11598545/polymers-16-03225.nxml","sha256:ff27819a129bc340665ac31cf164046358d21a7cc874512e5c5b5a048f062211"),("experiments/external_sources/chemistry/snapshots/org-013-radical-network-blind-v1/members/PMC11598545/polymers-16-03225.pdf","sha256:82623c2e65d4809f19833d9a3fb20b857106d05f518bf3d54ac1235d30d4bffc"),("experiments/external_sources/chemistry/snapshots/org-013-radical-network-blind-v1/members/PMC11598545/polymers-16-03225-s001.zip","sha256:fbcdd10d7fc012e8d67e1a81f1efd4701867c0af2ee18c8df6a4e810da3baa86"),("tools/capture_chemistry_org_013_oa_package_v1.py","sha256:1a0a47be0bb4e92ee4afd2bf23419ac1388c0772ac7c808a12e53c2f72b6a076"),("tools/build_chemistry_org_013_external_v1.py","sha256:9888057b06eff7144bcf9b88923a3dc9308c64b1bb5b0f0aa83807d5cffe89b5"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-c00960.json","sha256:8c33e0c77b8fffca3a5a43e119dba22e4a610437311e3c5ecb7dfe66e4430659"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-i03042.json","sha256:f5f9768597b01a6f40697f83d39ce55dd3852224fbc739cc3cc8e9f61b4dbfbc"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-t06274.json","sha256:3186b083062fe1adac850b20060bb7bf1ab3e8dc49a314b55c3874408c9143cb")]
def authority (input : Input) : Except String Unit := do
 let _ ← authorities.mapM fun (path,expected) => do
  let authorityMatches := match input.files.find? (fun r => Text.equal r.path path) with
   | none => false
   | some row => row.present && Text.equal row.hash expected
  if !authorityMatches then throw (Text.append "ORG-013 authority changed: " path)
  pure ()
 let fields ← match input.preseal with
  | .object fs => pure fs
  | .null | .boolean _ | .integer _ | .text _ | .array _ => throw "ORG-013 prediction seal changed"
 let unsealed : Canonical.Value := .object (fields.filter fun p => !Text.equal p.1 "sealed_payload_hash")
 let claimed := get input.preseal "sealed_payload_hash"
 if !equal claimed (.text "sha256:7b0568465f6f9762dea5fb4638d89635a6411dd2eafb2b17d4a9dd5af38d2d4a") ||
  !equal (.text (Canonical.identity unsealed)) claimed ||
  !equal (get input.preseal "official_oa_record_archive_or_members_opened_before_this_seal") (.boolean false) ||
  !equal (get input.preseal "exact_article_table_or_supplementary_rows_opened_before_this_seal") (.boolean false) ||
  !equal (get input.preseal "external_target_content_used_by_candidate_generator_or_eliminator") (.boolean false) then
  throw "ORG-013 prediction seal changed"
 let tables ← field input.analysisDocument "tables_in_source_order" >>= array
 let counts ← tables.mapM fun row => field row "row_count"
 if !equal (.array counts) (.array [.integer 47,.integer 12,.integer 4,.integer 4]) then
  throw "ORG-013 complete table boundary changed"
 pure ()
end SFT.Chemistry.RadicalNetworkSource
