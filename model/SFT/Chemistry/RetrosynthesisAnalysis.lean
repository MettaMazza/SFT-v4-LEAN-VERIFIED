import SFT.Chemistry.RetrosynthesisExperiment
import SFT.Chemistry.RearrangementAnalysis
namespace SFT.Chemistry.RetrosynthesisAnalysis
open SFT.Host SFT.Host.Canonical
open JointCorrelationTargets (field)
open ConformerAnalysis (array)
set_option genInjectivity false in
structure Input where
 files : List AdditionAnalysis.FileReceipt
 mechanism : Value
 pathRecord : Value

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

def authorities : List (String × String) := [("audits/CHEMISTRY_ORG_001_016_FAMILY_BOUNDARY_2026-07-27.json","sha256:ccbc91e9873a84f31b50670c9a8f063ee6a6096d3dd216b5e7c3bf86521681b2"),("experiments/external_sources/chemistry/org_001_016_family_source_identity_registry_v1.json","sha256:12c6822a695eb7135081ef8d044a3136c2fee2b0d486c9164b1f1166ef087381"),("sft/chemistry/retrosynthetic_reconstruction_law_v1.py","sha256:b2501e9db8446ca3075146a26adc0f6d3c989286c30d5eef07bd968f46539caf"),("experiments/external_sources/chemistry/org_016_target_identities_v1.json","sha256:96e4e13767fc5d890f9402be4352c8181f8af61ac0d9d5393aaff1a85f3fd1dd"),("experiments/sealed_predictions/chemistry_org_016_retrosynthesis_pre_source_v1.json","sha256:e066f0f8ce679b72e215979c0526774f067b4ebd8787976c1db9a24c415c452a"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-m03804.json","sha256:439cff9833c2412ab1801ac36b32c884adfdffbceeda73c370305eb0584cf201"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-r05174.json","sha256:3ea227936feb3b0940dbffb3b76e54f47d9f0bfe06cb8d111343a07737ab85a3")]
def authority (input : Input) : Except String Unit := do
 let _ ← authorities.mapM fun (path,expected) => do
  let agrees := match input.files.find? (fun r => Text.equal r.path path) with
   | none => false
   | some row => row.present && Text.equal row.hash expected
  if !agrees then throw (Text.append "ORG-016 authority changed: " path)
  pure ()
 pure ()
def exactAnalysis (input : Input) (omitLast : Bool := false) : Except String (Value × List (String × Bool)) := do
 authority input
 let mechanism ← RearrangementAnalysis.definition input.mechanism
 let pathRecord ← RearrangementAnalysis.definition input.pathRecord
 let checks := [
 ("SFT-CHEM-ORG-016-MECH-COMPLETE",Text.contains mechanism "detailed description of the process leading from the reactants to the products"),
 ("SFT-CHEM-ORG-016-MECH-INTERMEDIATES",["reaction intermediates","products","transition states"].all (Text.contains mechanism)),
 ("SFT-CHEM-ORG-016-MECH-ALTERNATIVES",Text.contains mechanism "alternative mechanisms not excluded by the evidence"),
 ("SFT-CHEM-ORG-016-MECH-INCOMPLETE",Text.contains mechanism "based on incomplete experimental data"),
 ("SFT-CHEM-ORG-016-PATH-MECHANISM",Text.contains pathRecord "synonym for mechanism"),
 ("SFT-CHEM-ORG-016-PATH-TRAJECTORY",Text.contains pathRecord "trajectory on the potential-energy surface"),
 ("SFT-CHEM-ORG-016-PATH-STEPS",Text.contains pathRecord "sequence of synthetic steps")]
 let checks := if omitLast then checks.take (checks.length-1) else checks
 if checks.length != RetrosynthesisExperiment.targetIds.length ||
  !((checks.zip RetrosynthesisExperiment.targetIds).all (fun (a,b) => Text.equal a.1 b)) || !checks.all Prod.snd then
  throw "ORG-016 complete source comparison changed"
 let mkCarrier (n : Nat) := (List.range n).mapM fun i =>
  SFT.Physics.CapabilityValues.heldLabel "synthesis-carrier-occurrence"
   (Text.join ["v",Canonical.render (.integer (.ofNat n)),"-",Canonical.render (.integer (.ofNat (i+1)))])
 let four ← Retrosynthesis.exhaustiveReconstruction (← mkCarrier 4)
 let five ← Retrosynthesis.exhaustiveReconstruction (← mkCarrier 5)
 if four.length != 5 || five.length != 14 ||
  (four++five).any (fun t => !ProtectingGroup.sameCarrier (Retrosynthesis.forwardReconstruction t) (Retrosynthesis.carrier t)) then
  throw "ORG-016 exhaustive tree census changed"
 return (.object [
 ("complete_iupac_record_count",.integer 2),("source_target_count",.integer 7),
 ("four_leaf_complete_tree_count",.integer 5),("five_leaf_successor_tree_count",.integer 14),
 ("all_19_trees_forward_reconstruct_exactly",.boolean true),
 ("alternative_and_incomplete_evidence_rows_preserved",.boolean true)],checks)
end SFT.Chemistry.RetrosynthesisAnalysis
