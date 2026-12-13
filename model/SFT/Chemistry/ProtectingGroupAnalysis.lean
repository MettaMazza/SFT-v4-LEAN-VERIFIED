import SFT.Chemistry.ProtectingGroupExperiment
import SFT.Chemistry.RearrangementAnalysis
namespace SFT.Chemistry.ProtectingGroupAnalysis
open SFT.Host SFT.Host.Canonical
open JointCorrelationTargets (field)
open ConformerAnalysis (array)
set_option genInjectivity false in
structure Input where
 files : List AdditionAnalysis.FileReceipt
 protection : Value
 deprotection : Value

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

def authorities : List (String × String) := [("audits/CHEMISTRY_ORG_001_016_FAMILY_BOUNDARY_2026-07-27.json","sha256:ccbc91e9873a84f31b50670c9a8f063ee6a6096d3dd216b5e7c3bf86521681b2"),("experiments/external_sources/chemistry/org_001_016_family_source_identity_registry_v1.json","sha256:12c6822a695eb7135081ef8d044a3136c2fee2b0d486c9164b1f1166ef087381"),("sft/chemistry/protecting_group_reversible_law_v1.py","sha256:b1564ea6a5f54845c6a9808ffc778995dee439c535926bdf10057a676b15be01"),("experiments/external_sources/chemistry/org_015_target_identities_v1.json","sha256:adc812bdfd62b3cefb907e8f027fbfc97e10f38be1f77d0685a9c4d9e6b90111"),("experiments/sealed_predictions/chemistry_org_015_protecting_group_pre_source_v1.json","sha256:de84f2eb598466aebf3690b182551bd49b86256d8ddfb41a1bb512b406e70fcd"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-09560.json","sha256:b2fad3b9d173988485096e13f5385b4f19e0b1be2bae0ed8c4b89e6e922f2712"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-09466.json","sha256:943eafca8aae28d1169771bb9db93bf1c2182b8a05130fadfb0d4bf079158c55")]
def authority (input : Input) : Except String Unit := do
 let _ ← authorities.mapM fun (path,expected) => do
  let agrees := match input.files.find? (fun r => Text.equal r.path path) with
   | none => false
   | some row => row.present && Text.equal row.hash expected
  if !agrees then throw (Text.append "ORG-015 authority changed: " path)
  pure ()
 pure ()
def exactAnalysis (input : Input) (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 authority input
 let protect ← RearrangementAnalysis.definition input.protection
 let deprotect ← RearrangementAnalysis.definition input.deprotection
 let checks := [
 ("SFT-CHEM-ORG-015-PROTECT-TEMPORARY",Text.contains protect "temporarily used"),
 ("SFT-CHEM-ORG-015-PROTECT-TRANSFORM",Text.contains protect "transform a reactive group"),
 ("SFT-CHEM-ORG-015-PROTECT-CHALLENGE",Text.contains protect "does not react under conditions"),
 ("SFT-CHEM-ORG-015-DEPROTECT-REMOVAL",Text.contains deprotect "removal of a protecting group"),
 ("SFT-CHEM-ORG-015-DEPROTECT-SCOPE",Text.contains deprotect "polymeric resist")]
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != ProtectingGroupExperiment.targetIds.length ||
  !((checks.zip ProtectingGroupExperiment.targetIds).all (fun (a,b) => Text.equal a.1 b)) || !checks.all Prod.snd then
  throw "ORG-015 complete source comparison changed"
 let protectionRows ← field (← field input.protection "term") "definitions" >>= array
 let deprotectionRows ← field (← field input.deprotection "term") "definitions" >>= array
 return (.object [
 ("complete_iupac_record_count",.integer 2),
 ("complete_definition_count",.integer (Int.ofNat (protectionRows.length+deprotectionRows.length))),
 ("narrow_deprotection_scope_preserved",.boolean true),
 ("exact_restoration_formally_generated_not_source_inflated",.boolean true)],checks)
end SFT.Chemistry.ProtectingGroupAnalysis
