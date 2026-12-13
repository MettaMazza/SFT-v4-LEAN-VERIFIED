import SFT.Chemistry.AdditionAnalysis
namespace SFT.Chemistry.SelectivityDistributionSource
open SFT.Host
open ConformerPrediction (get equal)
open JointCorrelationTargets (field)
open ConformerAnalysis (array)
set_option genInjectivity false in
structure Input where
 files : List AdditionAnalysis.FileReceipt
 analysisDocument : Canonical.Value

theorem Input.mk.inj {x0 x1 y0 y1} (h : Input.mk x0 x1 = Input.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Input.mk.inj_iff {x0 x1 y0 y1} : Input.mk x0 x1 = Input.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Input.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def authorities : List (String × String) := [("audits/CHEMISTRY_ORG_001_016_FAMILY_BOUNDARY_2026-07-27.json","sha256:ccbc91e9873a84f31b50670c9a8f063ee6a6096d3dd216b5e7c3bf86521681b2"),("experiments/external_sources/chemistry/org_001_016_family_source_identity_registry_v1.json","sha256:12c6822a695eb7135081ef8d044a3136c2fee2b0d486c9164b1f1166ef087381"),("sft/chemistry/selectivity_distribution_law_v1.py","sha256:e5e28a1f43e21871463da32615c0818947eec7988c8a242dde3684ea410117b8"),("experiments/external_sources/chemistry/org_014_target_identities_v1.json","sha256:40e157871d179786dd786c8427019541997c90ba3d3566755ce062abdbbf650a"),("experiments/sealed_predictions/chemistry_org_014_selectivity_distribution_pre_source_v1.json","sha256:e7d8309f8908cac4f9ab2d7588295a80877749f3a808662b7240fbd5aecef7b1"),("experiments/external_sources/chemistry/snapshots/org-014-selectivity-distribution-v1/complete-postseal-product-distribution-v1.json","sha256:3d3f2a4ea2a8eb3403ef65693a065c2886abbc888b2be4b65923e1947435d933"),("experiments/external_sources/chemistry/snapshots/org-009-ord-holdout-v9/ord_dataset-feaf1b793c6d408aaec1cac7cc3ceadc.parquet","sha256:ebefbe9aba687f182d4f068e94be0f7fd71d1189bdb2eff2aca6fedf4d522bf3"),("tools/build_chemistry_org_014_external_v1.py","sha256:83db565e96fd95d288d74cae7626a4fcf5b232a0f082e9428b9f4b40f95d588f"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-c01051.json","sha256:a77907eddbf3fd523a249c275a4cd90844185c45617a230fe47ea30663033088"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-r05243.json","sha256:9b50f87f8aa6e76effcfeeb5110baf0b31991b8b8059f8520ee7960358221aab"),("experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-s05991.json","sha256:a54e5bace79d2add9152125a40d9e563196db36c3f8a8aaab7be46e9cdad713c")]
def authority (input : Input) : Except String Unit := do
 let _ ← authorities.mapM fun (path,expected) => do
  let authorityMatches := match input.files.find? (fun r => Text.equal r.path path) with
   | none => false
   | some row => row.present && Text.equal row.hash expected
  if !authorityMatches then throw (Text.append "ORG-014 authority changed: " path)
  pure ()
 pure ()
def batchBoundary (input : Input) : Except String Unit := do
 authority input
 if !equal (get input.analysisDocument "complete_registered_reaction_row_count") (.integer 130) then
  throw "ORG-014 complete reaction-row surface changed"
 let rows := get input.analysisDocument "reaction_rows_in_preregistered_order"
 let size := match rows with
  | .array xs => xs.length
  | .object xs => xs.length
  | .text s => (Text.chars s).length
  | .null | .integer _ | .boolean _ => 0
 if size != 130 then throw "ORG-014 complete reaction-row surface changed"
 pure ()
def paddedOrdinal (n : Nat) : String :=
 let digits := String.ofList (Nat.toDigits 10 n)
 Text.append (String.ofList (List.replicate (3 - (Text.chars digits).length) '0')) digits
set_option genInjectivity false in
structure TargetReference where
 targetId : String
 sourceId : String
 description : String
 path : String
 hash : String
 deriving Repr

theorem TargetReference.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : TargetReference.mk x0 x1 x2 x3 x4 = TargetReference.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem TargetReference.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : TargetReference.mk x0 x1 x2 x3 x4 = TargetReference.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact TargetReference.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def targetReferences : List TargetReference := [⟨"SFT-CHEM-ORG-014-IUPAC-CHEMO","IUPAC-C01051","complete current chemoselectivity definition","experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-c01051.json","sha256:a77907eddbf3fd523a249c275a4cd90844185c45617a230fe47ea30663033088"⟩,⟨"SFT-CHEM-ORG-014-IUPAC-REGIO","IUPAC-R05243","complete current regioselectivity definition","experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-r05243.json","sha256:9b50f87f8aa6e76effcfeeb5110baf0b31991b8b8059f8520ee7960358221aab"⟩,⟨"SFT-CHEM-ORG-014-IUPAC-STEREO","IUPAC-S05991","complete current stereoselectivity definition","experiments/external_sources/chemistry/snapshots/org-001-016-family-v1/iupac-s05991.json","sha256:a54e5bace79d2add9152125a40d9e563196db36c3f8a8aaab7be46e9cdad713c"⟩] ++
 (List.range 130).map (fun index =>
  let ordinal := index + 1
  ⟨Text.append "SFT-CHEM-ORG-014-ORD-ROW-" (paddedOrdinal ordinal),
   "ORD-FEAF1B793C6D408AAEC1CAC7CC3CEADC",
   Text.append "preregistered complete row " (Text.append (String.ofList (Nat.toDigits 10 ordinal)) " of 130, including every outcome, product, identifier and measurement"),
"experiments/external_sources/chemistry/snapshots/org-014-selectivity-distribution-v1/complete-postseal-product-distribution-v1.json","sha256:3d3f2a4ea2a8eb3403ef65693a065c2886abbc888b2be4b65923e1947435d933"⟩)
def completenessCertificate (analysis : Canonical.Value) : String :=
 Canonical.identity (.array [
.text "SFT-CHEM-SELECTIVITY-COMPLETE-DISTRIBUTION-014",
  .array (targetReferences.map (fun r => .text r.targetId)),
  .integer 130,.integer 152,.integer 302,.integer 195,
  get analysis "complete_result_vector_sha256",.text "complete-positive-finite-product-support__exact-chemo-site-partition__exact-regio-site-partition__exact-stereo-site-partition__postseal-held-amount-record-per-reported-product__complete-registered-product-distribution__exact-partition-and-EmptyOne-absence__fresh-product-successor-preserves-all-prior-classes"])
theorem targetCount : targetReferences.length = 133 := by rfl
theorem authorityCount : authorities.length = 11 := by rfl
theorem firstOrdinal : paddedOrdinal 1 = "001" := by rfl
theorem lastOrdinal : paddedOrdinal 130 = "130" := by rfl
end SFT.Chemistry.SelectivityDistributionSource
